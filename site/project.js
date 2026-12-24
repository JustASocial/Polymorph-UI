// Luau window export. Keep the current page in view while all tabs retain their order.
const q = (v) =>
  JSON.stringify(String(v)).replace(/\\u00([0-9a-f]{2})/gi, "\\x$1");
const list = (v) => "{" + v.map(q).join(", ") + "}";
export function project(s, themes, pages, profile, loader, fold) {
  const key =
    {
      ShiftRight: "RightShift",
      ShiftLeft: "LeftShift",
      ControlLeft: "LeftControl",
      ControlRight: "RightControl",
      AltRight: "RightAlt",
      AltLeft: "LeftAlt",
    }[s.key] || s.key.replace(/^Key/, "");
  const base = s.accent
    ? '{Name = "Personal", Primary = ' + q(s.accent) + "}"
    : q(s.theme);
  let lines = [
    loader,
    "local window",
    "local profile = " + q(profile),
    "window = UI:CreateWindow({",
    "    QuickSave = function() window:Save(profile) end,",
    "    Title = " + q(s.title) + ",",
    "    Theme = " + base + ",",
    "    Layout = " + q(s.layout) + ",",
    "    Scale = " + (s.scale / 100).toFixed(2) + ",",
    "    ToggleKey = " + q(key) + ",",
    '    SidebarWidget = "Session",',
    "    Telemetry = " + s.widget + ",",
    "    configuration = {fileName = " + q(profile) + ",",
    '        customFolder = "Web", autoLoad = false,',
    "        autoFlags = false, autoSave = false},",
    "})",
    "local function note(text)",
    "    window:Notify({Title = text, Snackbar = true})",
    "end",
    "local speed = " + (s.speed / 100).toFixed(2),
    "local motion = " + s.motion,
    "local background = " + q(s.background),
    "local intensity = " + s.strength / 100,
    "local function paint()",
    "    window:SetBackground(background, {Intensity = intensity})",
    "end",
    "paint()",
    "UI:SetMotion(not motion, speed)",
    "window:SetNavigationVisible(" + s.nav + ")",
    "window:SetTooltips(" + s.tips + ")",
    "window:SetScrollStyle(" +
      q(s.scroll === "Visible" ? "Classic" : s.scroll) +
      ")",
    "window:SetPageEffect(" + q(s.transition) + ")",
    "window:SetClickEffect(" + q(s.effect) + ")",
    "window:SetHoverEffect(" + q(s.hover) + ")",
    "window:SetTitleEffect(" + q(s.titleEffect) + ")",
    "window:SetTelemetry(" + s.widget + ")",
    "local tab, card",
  ];
  const controls = {};
  let container = "tab",
    serial = 0;
  const heights = {
    Window: 251,
    Navigation: 166,
    Theme: 130,
    Shape: 175,
    "Personal palette": 150,
    Transitions: 228,
    "Button feedback": 150,
    "Local profiles": 242,
    "Session notes": 308,
  };
  const section = (title) => {
    container = "card";
    lines.push(
      "",
      "card = tab:Card({Title = " +
        q(title) +
        ", Height = " +
        heights[title] +
        "})",
    );
  };
  const field = (kind, title, spec, callback, local = "") => {
    const data = title ? ["Title = " + q(title), ...spec] : spec;
    if (callback) data.push("Callback = function(v) " + callback + " end");
    if (
      [
        "Toggle",
        "Dropdown",
        "Slider",
        "SegmentedControl",
        "Colorpicker",
      ].includes(kind)
    )
      data.push('Flag = "web.' + ++serial + '"');
    if (kind === "Toggle") {
      data.push("Compact = true", "Height = 52");
      const hint = {
        Tooltips: "Show descriptions below controls",
        Motion: "Animate controls and pages",
        "Show tabs": "Use the menu to bring tabs back",
      };
      if (s.tips && hint[title]) data.push("Desc = " + q(hint[title]));
    }
    lines.push(
      local + container + ":" + kind + "({",
      ...data.map((a) => "    " + a + ","),
      "})",
    );
  };
  const value = (v) => "Value = " + (typeof v === "string" ? q(v) : v);
  const toggle = (label, k, cb) => field("Toggle", label, [value(s[k])], cb);
  const slider = (label, k, min, max, cb) =>
    field(
      "Slider",
      label,
      ["Min = " + min + ", Max = " + max, value(s[k])],
      cb,
    );
  const choose = (label, items, k, cb) =>
    field("Dropdown", label, ["Values = " + list(items), value(s[k])], cb);
  const seg = (items, k, cb) =>
    field(
      "SegmentedControl",
      null,
      ["Items = " + list(items), value(s[k])],
      cb,
    );
  const button = (label, cb) => field("Button", label, [], cb);
  const motion = () =>
    toggle("Motion", "motion", "motion = v UI:SetMotion(not v, speed)");
  const palette = () => {
    section("Theme");
    choose("Palette", Object.keys(themes), "theme", "window:SetTheme(v)");
  };
  const scale = () =>
    slider("Text scale", "scale", 85, 120, "window:SetScale(v / 100)");
  const nav = () => {
    section("Navigation");
    seg(["Side", "Top", "Bottom"], "layout", "window:SetLayout(v)");
    toggle("Show tabs", "nav", "window:SetNavigationVisible(v)");
  };
  const effects = () =>
    seg(
      ["Ripple", "Ring", "Burst", "Off"],
      "effect",
      "window:SetClickEffect(v)",
    );
  for (const page of pages) {
    lines.push("");
    controls[page] = lines.length;
    container = "tab";
    const icons = {
      Interface: "layout-cells",
      Appearance: "palette",
      Colors: "brush",
      Motion: "sparkles",
      Profiles: "folder-open",
      Shortcuts: "keyboard",
      Backgrounds: "layers",
      Typography: "text",
      Inputs: "pencil",
      Interaction: "gear",
      Controls: "sliders",
    };
    lines.push(
      "tab = window:Tab({Title = " +
        q(page) +
        ', Icon = "gravity:' +
        icons[page] +
        '"})',
    );
    switch (page) {
      case "Interface":
        section("Window");
        toggle("Tooltips", "tips", "window:SetTooltips(v)");
        motion();
        scale();
        nav();
        palette();
        break;
      case "Appearance":
        palette();
        nav();
        section("Shape");
        slider(
          "Corner radius",
          "round",
          0,
          26,
          'UI:AddTheme({Name="Corners",Radius={Window=v,Field=v,Row=v}}) window:SetTheme("Corners")',
        );
        seg(
          ["Subtle", "Visible", "Hidden"],
          "scroll",
          'window:SetScrollStyle(if v == "Visible" then "Classic" else v)',
        );
        break;
      case "Colors":
        section("Personal palette");
        field(
          "Colorpicker",
          "Accent",
          [
            "Value = Color3.fromHex(" +
              q(s.accent || "#" + themes[s.theme][0]) +
              ")",
            "Inline = false",
          ],
          'window:SetTheme({Name="Personal",Primary=v})',
        );
        button("Restore palette", "window:SetTheme(" + q(s.theme) + ")");
        palette();
        break;
      case "Motion":
        section("Transitions");
        motion();
        slider(
          "Speed",
          "speed",
          50,
          175,
          "speed = v / 100 UI:SetMotion(not motion, speed)",
        );
        seg(["Slide", "Fade", "Zoom"], "transition", "window:SetPageEffect(v)");
        section("Button feedback");
        effects();
        button("Try feedback", "note(window.ClickEffect)");
        break;
      case "Profiles":
        section("Local profiles");
        field("Input", "Name", ["Value = profile"], "profile = v");
        for (const action of ["Save", "Load", "DeleteConfig"])
          button(
            action === "DeleteConfig" ? "Delete" : action + " profile",
            "local ok, err = window:" +
              action +
              '(profile) note(if ok then "Done" else tostring(err))',
          );
        break;
      case "Shortcuts":
        field("Keybind", "Hide or restore", ['Action = "Toggle"']);
        field("Keybind", "Focus tab search", ['Action = "Search"']);
        break;
      case "Backgrounds":
        choose(
          "Pattern",
          ["None", "Gradient", "Stars", "Hexagon", "Bubble", "Topography"],
          "background",
          "background = v paint()",
        );
        slider("Intensity", "strength", 0, 80, "intensity = v / 100 paint()");
        motion();
        break;
      case "Typography":
        choose(
          "Animation",
          ["Off", "Shimmering", "Gradient", "Sliding", "Rotating", "Typing"],
          "titleEffect",
          "window:SetTitleEffect(v)",
        );
        button("Replay title", "window:SetTitleEffect(window.TitleEffect)");
        scale();
        break;
      case "Inputs":
        field(
          "LuaTextarea",
          "Session notes",
          [value(s.notes)],
          null,
          "local notes = ",
        );
        button("Copy", "UI:Copy(notes:Get())");
        button("Clear", 'notes:Set("")');
        container = "tab";
        field("Input", "Title", [value(s.title)], "window:SetTitle(v)");
        break;
      case "Interaction":
        choose(
          "Hover",
          ["Off", "Shine", "Tilt"],
          "hover",
          "window:SetHoverEffect(v)",
        );
        choose(
          "Click",
          ["Off", "Ripple", "Ring", "Burst"],
          "effect",
          "window:SetClickEffect(v)",
        );
        button("Show current time", 'note(os.date("%X"))');
        nav();
        break;
      case "Controls":
        field("Input", "Window title", [value(s.title)], "window:SetTitle(v)");
        toggle("Session clock", "widget", "window:SetTelemetry(v)");
        button("Minimize", "window:Close()");
        break;
    }
  }
  lines.push("", "window:SelectTab(" + q(s.page) + ")");
  if (fold) lines.push("window:Close()");
  lines.push("return window");
  return { lines, controls };
}
