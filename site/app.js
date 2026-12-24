import { moveToSection } from "./motion.js";
import { project } from "./project.js";
import { dropdown, close } from "./dropdown.js";
const $ = (s) => document.querySelector(s);
const $$ = (s) => [...document.querySelectorAll(s)];
const el = (tag, c, t) => {
  const n = document.createElement(tag);
  if (c) n.className = c;
  if (t !== undefined) n.textContent = t;
  return n;
};
const btn = (label, fn, c = "") => {
  const b = el("button", c, label);
  b.onclick = fn;
  return b;
};
const reduced = matchMedia("(prefers-reduced-motion: reduce)").matches;
const loader =
  'local UI = assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Polymorph.luau")))()';
let timer;
function toast(msg) {
  clearTimeout(timer);
  $("#toast").textContent = msg;
  $("#toast").style.opacity = 1;
  timer = setTimeout(() => ($("#toast").style.opacity = 0), 2300);
}
async function copy(text) {
  try {
    await navigator.clipboard.writeText(text);
    toast("Copied");
  } catch {
    toast("Clipboard permission denied");
  }
}
let shownPage;
function snippet() {
  return project(state, themes, Object.keys(paths), profile, loader, fold);
}
function syncSnippet() {
  const code = $("#snippet");
  const { lines, controls } = snippet();
  const old = code.scrollTop;
  code.replaceChildren();
  lines.forEach((s, i) => {
    code.append(el("span", "ln", i + 1));
    for (const part of s.split(
      /("(?:[^"\\]|\\.)*"|\b(?:true|false|local|function|end|return|not|[0-9.]+)\b|:\w+)/g,
    )) {
      const cls = part.startsWith('"')
        ? "str"
        : part.startsWith(":")
          ? "fn"
          : /^(true|false|[0-9.]+)$/.test(part)
            ? "val"
            : /^(local|function|end|not|return)$/.test(part)
              ? "kw"
              : "";
      code.append(el("span", cls, part));
    }
    code.append("\n");
  });
  const line = code.querySelectorAll(".ln")[controls[state.page]];
  if (shownPage !== state.page) {
    code.scrollTop =
      state.page === "Interface"
        ? 0
        : line.offsetTop - code.querySelector(".ln").offsetTop;
    shownPage = state.page;
  } else code.scrollTop = old;
}
$("#copy").onclick = () => copy(snippet().lines.join("\n"));
$("#reset").onclick = () => {
  state = { ...init };
  fold = false;
  render();
};

function ask(title, desc, fn) {
  const d = $("#dialog");
  d.querySelector("h3").textContent = title;
  d.querySelector("p").textContent = desc;
  d.returnValue = "";
  d.onclose = () => {
    if (d.returnValue === "ok") fn();
  };
  d.showModal();
}
const { catalog, palettes } = await fetch("catalog.json").then((r) => r.json());
const themes = Object.fromEntries([
  ["Default", ["b4eedb", "31554d"]],
  ...palettes.map(([n, x, y]) => [n, [x, y]]),
]);
const init = {
  page: "Interface",
  theme: "Teal",
  accent: "",
  layout: "Side",
  nav: true,
  motion: !reduced,
  speed: 100,
  scale: 100,
  round: 18,
  tips: true,
  effect: "Ripple",
  transition: "Slide",
  background: "None",
  strength: 20,
  scroll: "Subtle",
  key: "ShiftRight",
  title: "Polymorph UI",
  widget: false,
  titleEffect: "Off",
  hover: "Off",
  notes: "",
  font: "Instrument Sans",
};
let state = { ...init },
  fold = false,
  editing = false,
  profile = "Workspace",
  t0 = Date.now(),
  clock;
const ui = el("div", "ui");
const paths = {
  Interface: "M3 4H21V20H3Z M3 10H21 M10 10V20",
  Appearance:
    "M12 3C0 3 0 21 10 21C15 21 9 15 16 15C24 15 23 3 12 3Z M8 10h.2 M12 7h.2 M16 9h.2",
  Colors: "M12 2Q5 11 5 14a7 7 0 1 0 14 0Q19 11 12 2Z",
  Motion: "M3 6h12a2 2 0 1 0-2-2M2 12h17a2 2 0 1 0-2-2M4 18h10a2 2 0 1 1-2 2",
  Profiles: "M2 5h8l2 3h10v12H2Z",
  Shortcuts: "M2 6H22V18H2Z M6 10h.2 M10 10h.2 M14 10h.2 M18 10h.2 M8 14h8",
  Backgrounds: "M3 3H21V21H3Z M3 17l6-6 4 4 3-3 5 5 M15 7h.2",
  Typography: "M3 7V4h18v3M12 4v16M8 20h8",
  Inputs: "M4 3h16v18H4zM7 8h10M7 12h10M7 16h6",
  Interaction: "M4 3l16 9-7 2-3 7z",
  Controls: "M4 7h8m4 0h4M4 17h4m4 0h8M12 5h4v4h-4zM8 15h4v4H8z",
};
const icons = (name) => {
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("viewBox", "0 0 24 24");
  svg.innerHTML =
    '<path fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" d="' +
    paths[name] +
    '"/>';
  return svg;
};
function paint() {
  syncSnippet();
  const [a, b] = themes[state.theme] || themes.Default;
  ui.style.setProperty("--primary", state.accent || "#" + a);
  ui.style.setProperty(
    "--selected",
    state.accent ? state.accent + "66" : "#" + b,
  );
  ui.style.setProperty(
    "--tempo",
    state.motion ? 25000 / state.speed + "ms" : "0ms",
  );
  ui.style.setProperty("--radius", state.round + "px");
  ui.style.fontSize = (state.scale / 100) * 14 + "px";
  ui.style.setProperty(
    "--panel",
    state.theme === "Default"
      ? "#1f1f1f"
      : "color-mix(in srgb,#1f1f1f 82%,#" + b + ")",
  );
  ui.style.setProperty(
    "--surface",
    state.theme === "Default"
      ? "#191919"
      : "color-mix(in srgb,#191919 86%,#" + b + ")",
  );
  ui.className =
    "ui " +
    state.layout +
    " " +
    state.scroll +
    " " +
    (state.motion ? "hover" + state.hover : "");
  ui.style.fontFamily = '"' + state.font + '",sans-serif';
  const back = ui.querySelector(".back");
  if (back) {
    back.className =
      "back " +
      state.background.toLowerCase() +
      (state.motion ? "" : " stopped");
    back.style.opacity = state.strength / 100;
  }
}
function save() {
  try {
    localStorage.setItem("poly.profile." + profile, JSON.stringify(state));
    toast(profile + " saved");
  } catch {
    toast("Storage unavailable");
  }
}
function change(k, v, refresh = true) {
  state[k] = v;
  refresh ? render() : paint();
}
function card(title, ...children) {
  const c = el("div", "card");
  c.append(el("h3", "", title), ...children);
  return c;
}
function field(name, input, hint) {
  const f = el("label", "field");
  const l = el("span", "", name);
  if (state.tips && hint) l.append(el("small", "", hint));
  f.append(l, input);
  return f;
}
function toggle(k, title, hint) {
  const i = el("input");
  i.type = "checkbox";
  i.checked = state[k];
  i.onchange = () => change(k, i.checked);
  return field(title, i, hint);
}
function slider(k, title, min, max, suffix = "%") {
  const i = el("input"),
    v = el("span", "", state[k] + suffix),
    f = el("div");
  Object.assign(i, { type: "range", min, max, value: state[k] });
  i.setAttribute("aria-label", title);
  i.oninput = () => {
    v.textContent = i.value + suffix;
    change(k, +i.value, false);
  };
  f.append(field(title, v), i);
  return f;
}
function select(title, items, value, fn) {
  return field(
    title,
    dropdown(title, items, value, fn, title === "Palette" ? themes : {}),
  );
}
function segments(k, items) {
  const d = el("div", "segments");
  for (const v of items)
    d.append(btn(v, () => change(k, v), v === state[k] ? "active" : ""));
  return d;
}
function palette() {
  const box = el("div", "swatches");
  for (const name of [
    "Default",
    "Ocean",
    "Jade",
    "Rose",
    "Amber",
    "Lime",
    "Orchid",
    "Glacier",
  ]) {
    if (!themes[name]) continue;
    const b = btn(
      "",
      () => {
        state.accent = "";
        change("theme", name);
      },
      name === state.theme ? "chosen" : "",
    );
    b.style.backgroundColor = "#" + themes[name][0];
    b.title = name;
    b.setAttribute("aria-label", name);
    box.append(b);
  }
  return box;
}
function textInput(value, fn) {
  const i = el("input");
  i.type = "text";
  i.maxLength = 32;
  i.value = value;
  i.onchange = () => {
    if (i.value.trim()) fn(i.value.trim());
    else i.value = value;
  };
  return i;
}
const look = () =>
  card(
    "Theme",
    palette(),
    select("Palette", Object.keys(themes), state.theme, (v) => {
      state.accent = "";
      change("theme", v);
    }),
  );
const navCard = () =>
  card(
    "Navigation",
    segments("layout", ["Side", "Top", "Bottom"]),
    toggle("nav", "Show tabs", "Use the menu to bring tabs back"),
  );
const settings = () =>
  card(
    "Window",
    toggle("tips", "Tooltips", "Show descriptions below controls"),
    toggle("motion", "Motion", "Animate controls and pages"),
    slider("scale", "Text scale", 85, 120),
  );
function content(page) {
  switch (page) {
    case "Interface":
      return [settings(), navCard(), look()];
    case "Appearance":
      return [
        look(),
        navCard(),
        card(
          "Shape",
          slider("round", "Corner radius", 0, 26, " px"),
          segments("scroll", ["Subtle", "Visible", "Hidden"]),
        ),
      ];
    case "Colors": {
      const color = el("input");
      color.type = "color";
      color.value = state.accent || "#" + themes[state.theme][0];
      color.oninput = () => change("accent", color.value, false);
      return [
        card(
          "Personal palette",
          field("Accent", color),
          btn("Restore palette", () => change("accent", "")),
        ),
        look(),
      ];
    }
    case "Motion":
      return [
        card(
          "Transitions",
          toggle("motion", "Animate changes"),
          slider("speed", "Speed", 50, 175),
          field("Page animation", el("span")),
          segments("transition", ["Slide", "Fade", "Zoom"]),
        ),
        card(
          "Button feedback",
          segments("effect", ["Ripple", "Ring", "Burst", "Off"]),
          btn("Try feedback", () => toast(state.effect)),
        ),
      ];
    case "Profiles": {
      const saved = Object.keys(localStorage)
        .filter((k) => k.startsWith("poly.profile."))
        .map((k) => k.slice(13));
      return [
        card(
          "Local profiles",
          field(
            "Name",
            textInput(profile, (v) => {
              profile = v;
              render();
            }),
          ),
          btn(
            "Save profile",
            () => {
              save();
              render();
            },
            "tint",
          ),
        ),
        card(
          "Saved in this browser",
          ...(!saved.length
            ? [el("span", "", "No profiles saved")]
            : saved.map((name) =>
                field(
                  name,
                  elButtons(
                    btn("Load", () => {
                      try {
                        state = {
                          ...init,
                          ...JSON.parse(
                            localStorage.getItem("poly.profile." + name),
                          ),
                          page: "Profiles",
                        };
                        profile = name;
                        render();
                        toast(name + " loaded");
                      } catch {
                        toast("Invalid profile");
                      }
                    }),
                    btn("Delete", () =>
                      ask("Delete profile?", name, () => {
                        localStorage.removeItem("poly.profile." + name);
                        render();
                      }),
                    ),
                  ),
                ),
              )),
          btn("Restore defaults", () =>
            ask(
              "Reset this window?",
              "Saved profiles will stay in this browser.",
              () => {
                state = { ...init };
                render();
              },
            ),
          ),
        ),
      ];
    }
    case "Shortcuts":
      return [
        card(
          "Keyboard",
          field(
            "Hide or restore",
            btn(editing ? "Press a key" : state.key, () => {
              editing = true;
              render();
            }),
          ),
          field("Cancel recording", el("kbd", "", "Esc")),
          field("Focus tab search", el("kbd", "", "Ctrl + K")),
        ),
      ];
    case "Backgrounds":
      return [
        card(
          "Window background",
          select(
            "Pattern",
            ["None", "Gradient", "Stars", "Hexagon", "Bubble", "Topography"],
            state.background,
            (v) => change("background", v),
          ),
          slider("strength", "Intensity", 0, 80),
          toggle("motion", "Animate patterns"),
        ),
      ];
    case "Typography":
      return [
        card(
          "Page titles",
          select(
            "Animation",
            ["Off", "Shimmering", "Gradient", "Sliding", "Rotating", "Typing"],
            state.titleEffect,
            (v) => change("titleEffect", v),
          ),
          btn("Replay title", () => render(true)),
        ),
        card(
          "Text",
          select(
            "Browser font",
            ["Instrument Sans", "Segoe UI", "Arial", "Consolas", "Georgia"],
            state.font,
            (v) => change("font", v),
          ),
          slider("scale", "Text scale", 85, 120),
        ),
      ];
    case "Interaction":
      return [
        card(
          "Pointer",
          select("Hover", ["Off", "Shine", "Tilt"], state.hover, (v) =>
            change("hover", v),
          ),
          select(
            "Click",
            ["Off", "Ripple", "Ring", "Burst"],
            state.effect,
            (v) => change("effect", v),
          ),
          btn("Show current time", () =>
            toast(new Date().toLocaleTimeString()),
          ),
        ),
        navCard(),
      ];
    case "Inputs": {
      const area = el("textarea");
      area.value = state.notes;
      area.placeholder = "Write a session note";
      area.oninput = () => {
        state.notes = area.value;
        syncSnippet();
      };
      area.maxLength = 4096;
      return [
        card(
          "Session notes",
          area,
          elButtons(
            btn("Copy", () => copy(area.value)),
            btn("Clear", () => {
              area.value = "";
              state.notes = "";
            }),
          ),
        ),
        card(
          "Window",
          field(
            "Title",
            textInput(state.title, (v) => change("title", v)),
          ),
        ),
      ];
    }
    case "Controls":
      return [
        card(
          "Workspace",
          field(
            "Window title",
            textInput(state.title, (v) => change("title", v)),
          ),
          toggle(
            "widget",
            "Session clock",
            "Display elapsed time in the toolbar",
          ),
          btn("Minimize", () => {
            fold = true;
            render();
          }),
        ),
        card(
          "Session",
          btn("Restart clock", () => {
            t0 = Date.now();
            state.widget = true;
            render();
          }),
        ),
      ];
  }
}
function elButtons(...items) {
  const d = el("div", "row");
  d.append(...items);
  return d;
}
function percent(n) {
  n.style.setProperty(
    "--pct",
    (100 * (+n.value - Number(n.min || 0))) /
      (Number(n.max || 100) - Number(n.min || 0)) +
      "%",
  );
}
document.addEventListener("input", (e) => {
  if (e.target.type === "range") percent(e.target);
});
function render(animate = false) {
  const previous = ui.querySelector(".page")?.scrollTop || 0;
  close();
  if (fold) syncSnippet();
  clearInterval(clock);
  ui.replaceChildren();
  ui.style.display = fold ? "none" : "flex";
  $("#restore")?.remove();
  if (fold) {
    const b = btn(
      "Restore " + state.title,
      () => {
        fold = false;
        render();
      },
      "primary",
    );
    b.id = "restore";
    ui.after(b);
    return;
  }
  const nav = el("nav"),
    search = el("input");
  search.type = "search";
  search.placeholder = "Search…";
  search.setAttribute("aria-label", "Search tabs");
  search.oninput = () =>
    nav
      .querySelectorAll("button")
      .forEach(
        (b) =>
          (b.hidden = !b.textContent
            .toLowerCase()
            .includes(search.value.toLowerCase())),
      );
  nav.append(el("b", "", state.title), search);
  for (const name in paths) {
    const b = btn(
      name,
      () => {
        editing = false;
        state.page = name;
        render(true);
      },
      "navbtn" + (name === state.page ? " active" : ""),
    );
    b.prepend(icons(name));
    nav.append(b);
  }
  const body = el("div", "body"),
    top = el("div", "top"),
    page = el("div", "page");
  const hide = btn("☰", () => change("nav", !state.nav));
  hide.title = "Toggle navigation";
  top.append(hide, el("div", "title", state.page));
  if (state.widget) {
    const t = el("span");
    const tick = () =>
      (t.textContent = new Date(Date.now() - t0).toISOString().slice(11, 19));
    tick();
    clock = setInterval(tick, 1000);
    top.append(t);
  }
  const min = btn("−", () => {
    fold = true;
    render();
  });
  min.title = "Minimize";
  top.append(btn("Save", save, "tint"), min);
  page.append(...content(state.page));
  body.append(top, page);
  ui.append(el("div", "back"));
  if (state.nav) ui.append(nav);
  ui.append(body);
  paint();
  document.querySelectorAll("input[type=range]").forEach(percent);
  if (state.layout === "Top" && state.nav) top.after(nav);
  if (!animate) page.scrollTop = previous;
  const active = nav.querySelector(".active");
  if (active && state.nav) {
    if (state.layout === "Side")
      nav.scrollTop = Math.max(
        0,
        active.offsetTop - nav.offsetTop - nav.clientHeight + 55,
      );
    else
      nav.scrollLeft = Math.max(
        0,
        active.offsetLeft - nav.offsetLeft - nav.clientWidth / 2 + 40,
      );
  }
  if (!reduced && state.motion) {
    const title = top.querySelector(".title");
    title.classList.add("fx" + state.titleEffect);
    const d = 62000 / state.speed;
    if (state.titleEffect === "Typing")
      title.animate(
        [{ clipPath: "inset(0 100% 0 0)" }, { clipPath: "inset(0 0 0 0)" }],
        { duration: d, easing: "steps(" + state.page.length + ")" },
      );
    if (state.titleEffect === "Rotating")
      title.animate(
        [
          { transform: "perspective(220px) rotateX(90deg)" },
          { transform: "none" },
        ],
        { duration: d },
      );
    if (state.titleEffect === "Sliding")
      title.animate(
        [
          { translate: "-12px 0", opacity: 0 },
          { translate: "0 0", opacity: 1 },
        ],
        { duration: d },
      );
  }
  if (animate && state.motion && !reduced)
    page.animate(
      [
        {
          opacity: 0,
          transform:
            state.transition === "Slide"
              ? "translateY(14px)"
              : state.transition === "Zoom"
                ? "scale(.94)"
                : "none",
        },
        { opacity: 1, transform: "none" },
      ],
      { duration: 28000 / state.speed, easing: "cubic-bezier(.2,.8,.2,1)" },
    );
}
ui.addEventListener("pointerdown", (e) => {
  const b = e.target.closest("button");
  if (!b || !state.motion || reduced) return;
  if (state.effect === "Ring" || state.effect === "Burst") {
    const rect = b.getBoundingClientRect();
    for (let i = 0; i < (state.effect === "Ring" ? 1 : 10); i++) {
      const r = el("i", "particle");
      b.append(r);
      r.style.cssText =
        "left:" +
        (e.clientX - rect.left) +
        "px;top:" +
        (e.clientY - rect.top) +
        "px";
      const ring = state.effect === "Ring";
      if (ring) {
        r.style.background = "none";
        r.style.border = "0.5px solid var(--primary)";
      }
      r.animate(
        [
          { opacity: 1, transform: "scale(1)" },
          {
            opacity: 0,
            transform: ring
              ? "scale(15)"
              : "translate(" +
                36 * Math.cos(i * 0.628) +
                "px," +
                36 * Math.sin(i * 0.628) +
                "px)",
          },
        ],
        { duration: 47000 / state.speed, easing: "ease-out" },
      ).onfinish = () => r.remove();
    }
  }
  if (state.effect === "Ripple") {
    const r = el("i", "ripple"),
      rect = b.getBoundingClientRect();
    r.style.left = e.clientX - rect.left - 6 + "px";
    r.style.top = e.clientY - rect.top - 6 + "px";
    b.append(r);
    setTimeout(() => r.remove(), 1050);
  }
});
window.addEventListener("keydown", (e) => {
  if (
    ($("#home").hidden && $("#example").hidden) ||
    $("#dialog").open ||
    e.repeat
  )
    return;
  if (editing) {
    e.preventDefault();
    if (
      e.code !== "Escape" &&
      /^(Shift|Control|Alt)(Left|Right)$|^(Key[A-Z]|F[1-9]|F1[0-2]|Insert|Home|End|Space)$/.test(
        e.code,
      )
    )
      state.key = e.code;
    else if (e.code !== "Escape")
      toast("Use a letter, modifier, function key or Space");
    editing = false;
    render();
    return;
  }
  if (e.ctrlKey && e.code === "KeyK") {
    e.preventDefault();
    state.nav = true;
    state.layout = "Side";
    fold = false;
    render();
    ui.querySelector("input").focus();
    return;
  }
  if (e.code === state.key && !e.target.matches("input,textarea,select")) {
    e.preventDefault();
    fold = !fold;
    render();
  }
});
$("#count").textContent = catalog.length;
$("#element-list").replaceChildren(
  ...catalog.map((name) => el("li", "", name)),
);
const mode = $("#mode");
const modePick = dropdown(
  "Source library",
  [...mode.options].map((o) => o.value),
  mode.value,
  (v) => {
    mode.value = v;
    reset();
  },
);
mode.hidden = true;
mode.before(modePick);
let worker;
function reset() {
  if (worker) {
    worker.terminate();
    worker = null;
  }
  $("#convert").disabled = false;
  $("#output").value = "";
  $("#targetName").textContent = "Polymorph UI";
  $("#miniOffer").hidden = true;
  $("#swapTarget").onclick = null;
  $("#status").textContent = "";
  $("#notes").textContent = "";
  $("#mapping").replaceChildren();
  $("#clip").disabled = $("#download").disabled = true;
}
$("#input").oninput = reset;
$("#mode").onchange = reset;
$("#sample").onclick = () => {
  if (
    $("#input").value &&
    !confirm("Replace the editor contents with an example?")
  )
    return;
  reset();
  const mode = $("#mode").value;
  if (mode === "Fluent" || mode === "Linoria") {
    const fluent = mode === "Fluent";
    const source = fluent
      ? "https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"
      : "https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua";
    $("#input").value = `local Library = loadstring(game:HttpGet("${source}"))()
local window = Library:CreateWindow({Title = "Camera", AutoShow = true})
local view = window:AddTab(${fluent ? '{Title = "View"}' : '"Main"):AddLeftGroupbox("View"'})

view:AddSlider("FOV", {
    ${fluent ? "Title" : "Text"} = "Field of view",
    Min = 40, Max = 100, Default = 70, Rounding = 0,
    Callback = function(value)
        workspace.CurrentCamera.FieldOfView = value
    end,
})`;
    return;
  }
  const wind = $("#mode").value === "WindUI",
    gen = $("#mode").value === "Rayfield v2";
  const path = wind
    ? "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
    : "https://sirius.menu/" + (gen ? "gen2" : "rayfield");
  const method = wind ? "" : "Create";
  $("#input").value =
    'local Library = loadstring(game:HttpGet("' +
    path +
    '"))()\nlocal window = Library:CreateWindow({' +
    (gen ? "name" : wind ? "Title" : "Name") +
    ' = "Camera"})\nlocal tab = window:' +
    method +
    "Tab(" +
    (wind
      ? '{Title = "View"}'
      : gen
        ? '{name = "View"}'
        : '"View", 4483362458') +
    ")\n\ntab:" +
    method +
    "Slider({\n    " +
    (wind
      ? 'Title = "Field of view",\n    Value = {Min = 40, Max = 100, Default = 70},'
      : gen
        ? 'name = "Field of view",\n    min = 40, max = 100, value = 70,'
        : 'Name = "Field of view",\n    Range = {40, 100}, CurrentValue = 70,') +
    "\n    " +
    (gen ? "callback" : "Callback") +
    " = function(value)\n        workspace.CurrentCamera.FieldOfView = value\n    end,\n})";
};
async function load(file) {
  if (!file) return;
  if (file.size > 500000) {
    toast("Choose a file under 500 KB");
    return;
  }
  if ($("#input").value && !confirm("Replace the editor contents?")) return;
  reset();
  $("#input").value = await file.text();
}
$("#upload").onclick = () => $("#file").click();
$("#file").onchange = (e) => {
  load(e.target.files[0]);
  e.target.value = "";
};
$("#input").ondragover = (e) => e.preventDefault();
$("#input").ondrop = (e) => {
  e.preventDefault();
  load(e.dataTransfer.files[0]);
};
$("#convert").onclick = () => {
  reset();

  $("#convert").disabled = true;
  $("#status").textContent = "Parsing and checking Luau…";
  worker = new Worker("worker.js", { type: "module" });
  const done = () => {
    clearTimeout(timeout);
    worker?.terminate();
    worker = null;
    $("#convert").disabled = false;
  };
  const fail = (msg) => {
    done();
    $("#status").textContent = msg;
  };
  const timeout = setTimeout(
    () => fail("Time limit reached. Try a smaller file."),
    30000,
  );
  worker.onerror = () =>
    fail("The local parser failed to load. Reload this page and try again.");
  worker.onmessage = ({ data }) => {
    if (data.error) return fail(data.error);
    done();
    $("#output").value = data.out;
    if (data.minis) {
      const offer = $("#miniOffer"),
        toggle = $("#swapTarget");
      let compact = false;
      offer.hidden = false;
      function choose() {
        $("#targetName").textContent = compact
          ? "Polymorph Minis"
          : "Polymorph UI";
        toggle.textContent = compact ? "Use full UI" : "Use Minis";
        const n = data.minis.controls;
        $("#miniText").textContent = compact
          ? "Minis selected for copy and download."
          : n +
            " control" +
            (n === 1 ? "" : "s") +
            " · This script fits a compact Minis window.";
        $("#output").value = compact ? data.minis.out : data.out;
      }
      toggle.onclick = () => {
        compact = !compact;
        choose();
        map.querySelector(".picked")?.click();
      };
      choose();
    }
    $("#output").scrollTop = $("#output").scrollHeight;
    $("#status").textContent =
      data.types.join(" + ") +
      " · " +
      data.count +
      " calls · Syntax checked · " +
      data.notes.length +
      " to review";
    $("#notes").textContent = data.notes.join("\n");
    function reveal(box, n) {
      const a = box.value.split("\n");
      const start = a.slice(0, n).join("\n").length + (n ? 1 : 0);
      box.setSelectionRange(start, start + (a[n]?.length || 0));
      box.scrollTop = Math.max(
        0,
        n * parseFloat(getComputedStyle(box).lineHeight) - 70,
      );
      box.scrollLeft = 0;
    }
    const map = $("#mapping");
    for (const m of data.mapping) {
      const b = btn(
        "L" + (m.row + 1) + "   " + m.from + "   →   " + m.to,
        () => {
          map
            .querySelectorAll("button")
            .forEach((x) => x.classList.toggle("picked", x === b));
          reveal($("#input"), m.row);
          reveal($("#output"), m.row + data.offset);
        },
      );
      map.append(b);
    }
    map.firstElementChild?.click();
    $("#clip").disabled = $("#download").disabled = false;
  };
  worker.postMessage({ input: $("#input").value, mode: $("#mode").value });
};
$("#clip").onclick = () => copy($("#output").value);
$("#download").onclick = () => {
  const link = el("a");
  link.download =
    $("#targetName").textContent === "Polymorph Minis"
      ? "Minis.rebuilt.luau"
      : "Polymorph.rebuilt.luau";
  link.href = URL.createObjectURL(
    new Blob([$("#output").value], { type: "text/plain" }),
  );
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 1000);
};
function route() {
  close();
  const loc = location.hash.slice(1);
  const name = ["example", "rebuilder", "elements"].includes(loc)
    ? loc
    : "home";
  $$("section").forEach((n) => (n.hidden = n.id !== name));
  $$(".links a").forEach((a) =>
    a.classList.toggle("active", a.hash === "#" + name),
  );
  (name === "example" ? $("#wide") : $("#mount")).append(ui);
  render();
  scrollTo(0, 0);
  moveToSection(document.getElementById(name));
}
window.onhashchange = route;
route();
