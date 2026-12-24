import bridge from "./bridge.luau";
// Rewrite only calls whose receiver can be traced to a known UI loader.
// The parser supplies UTF-16 offsets; slices always reference the original input.
import { Parser, Language } from "web-tree-sitter";
import { LuauState } from "luau-web";
import adapter from "./options.luau";
const url =
  "https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Polymorph.luau";
const loader = 'assert(loadstring(game:HttpGet("' + url + '")))()';
const miniLoader = loader.replace(
  "Polymorph-UI/main/Polymorph.luau",
  "Polymorph-Minis/main/Minis.luau",
);
const miniControls = new Set(
  "Button Toggle Slider Dropdown Input Paragraph Colorpicker Keybind CardCheckbox Dividers ImageCard CodeBlock PlayerPicker".split(
    " ",
  ),
);
const aliases = {
  ColorPicker: "Colorpicker",
  KeyBind: "Keybind",
  Bind: "Keybind",
  Textbox: "Input",
  TextBox: "Input",
  Label: "Paragraph",
  Divider: "Dividers",
  Separator: "Dividers",
  CheckBox: "CardCheckbox",
  Checkbox: "CardCheckbox",
  List: "Dropdown",
  Text: "Paragraph",
  Code: "CodeBlock",
  Image: "ImageCard",
};
const regular = new Set(
  "Button Toggle Slider Dropdown Input Paragraph Section Colorpicker Keybind CardCheckbox Dividers ImageCard CodeBlock PlayerPicker".split(
    " ",
  ),
);
const methods = {
  lib: "Notify LoadConfiguration AddTheme SetTheme Unload",
  win: "Notify Destroy Open Close Toggle SelectTab Dialog SetTheme Save Load",
  tab: "Left Right Column",
  control: "Set Get Refresh Lock Unlock Destroy SetTitle Reset Open Close",
  section: "Left Right Column",
};
const known = new Set(
  "Title Name Icon Desc Description Value Default Flag Callback Content Placeholder PlaceholderText CurrentValue CurrentOption Options Values MultipleOptions Multi MultiSelect MultiSelection MaxLength Min Max Range Step Increment Suffix CurrentKeybind Key Keybind HoldToInteract Color ConfigurationSaving configuration KeySystem KeySettings ToggleUIKeybind ToggleKey Theme Folder Size sidebarLayout subtitle Text Duration Image Opened Expanded Searchable Search Variant Style Locked Disabled Action Items AllowNone"
    .toLowerCase()
    .split(" "),
);
function family(s) {
  if (/dawid-scripts\/fluent|^fluent$/i.test(s)) return "Fluent";
  if (/linorialib/i.test(s)) return "Linoria";
  if (/windui/i.test(s)) return "WindUI";
  if (/sirius\.menu\/gen2|rayfield[-_ ]?(?:gen|v)?2/i.test(s))
    return "Rayfield v2";
  if (/sirius\.menu\/rayfield|rayfield/i.test(s)) return "Rayfield v1";
}
const field = (n, k) => n.childForFieldName(k);
const args = (n) =>
  field(n, "arguments").namedChildren.filter((x) => x.type !== "comment");
const childScope = (e) => Object.create(e);
export async function setup() {
  await Parser.init({ locateFile: () => "/tree-sitter.wasm" });
  const lang = await Language.load("/tree-sitter-luau.wasm");
  const parser = new Parser();
  parser.setLanguage(lang);
  return function convert(input, mode = "Auto") {
    if (!input.trim()) throw Error("Paste a Luau script or open a file first.");
    if (input.length > 500000)
      throw Error("Split the script into files under 500,000 characters.");
    const state = LuauState.createAsync();
    return state.then((vm) => {
      let tree;
      try {
        vm.loadstring(input, "Source", true);
        tree = parser.parse(input);
        const changes = [],
          notes = [],
          mapping = [],
          types = new Set(),
          env = Object.create(null);
        let count = 0,
          helper = false;
        const flags = new Set();
        let compat = null,
          ownerName = null;
        const linoria = /linorialib/i.test(input);
        const extras = new Set(["Fluent", "Linoria"]);
        if (
          /\.Creator\b|:(?:Group|Section|Tag|Popup|Space)\s*\(|\.ConfigManager\b/.test(
            input,
          )
        )
          extras.add("WindUI");
        const names = {
          AddColorPicker: "Colorpicker",
          AddKeyPicker: "Keybind",
          AddLeftGroupbox: "Section",
          AddRightGroupbox: "Section",
          AddLeftTabbox: "Column",
          AddRightTabbox: "Column",
          AddLabel: "Paragraph",
          AddDivider: "Dividers",
          SetValue: "Set",
          SetValueRGB: "Set",
          OnChanged: "Changed",
          OnClick: "OnPress",
          AddDependencyBox: "Section",
          SetupDependencies: "Changed",
          CreateWindow: "CreateWindow",
        };

        let miniSafe =
          input.length <= 6000 && !/\b(?:for|while|repeat)\b/.test(input);
        let fn = "__polyOptions";
        while (input.includes(fn)) fn += "_";
        function warn(n, message) {
          notes.push("L" + (n.startPosition.row + 1) + "  " + message);
        }
        const patch = (n, t) => changes.push([n.startIndex, n.endIndex, t]);
        const insert = (i, t) => changes.push([i, i, t]);
        const wrap = (n, before, after) => {
          insert(n.startIndex, before);
          insert(n.endIndex, after);
        };
        const choose = (f) => (mode === "Auto" ? f : mode);
        function options(n, kind, lib, method) {
          const list = args(n),
            a = list[0],
            par = field(n, "arguments");
          const inside = par.text[0] === "(";
          if (!a) {
            if (kind === "Dividers") return;
            warn(n, "Check missing options for " + kind);
            return;
          }
          if (a.type === "table_constructor") {
            for (const f of a.namedChildren) {
              const key = field(f, "name")?.text;
              if (
                /^(flag|keysystem|keysettings|configuration|configurationsaving|folder|togglekey|toggleuikeybind|sideBarLayout|size|action)$/i.test(
                  key,
                )
              )
                miniSafe = false;
              if (
                key?.toLowerCase() === "flag" &&
                field(f, "value")?.type === "string"
              ) {
                const id = field(f, "value").text.slice(1, -1);
                if (flags.has(id)) warn(f, "Duplicate control flag " + id);
                flags.add(id);
              }
              if (
                key?.toLowerCase() === "keysystem" &&
                field(f, "value")?.text !== "false"
              )
                warn(f, "Verify the key configuration and ownership checks");
              if (key && !known.has(key.toLowerCase()))
                warn(f, "Review " + kind + "." + key + " (preserved)");
              if (
                key?.toLowerCase() === "theme" &&
                field(f, "value")?.text.replace(/['"]/g, "") !== "Default"
              )
                warn(f, "Check the theme name and color tokens");
            }
          } else if (a.type === "identifier")
            warn(n, "Verify dynamic " + kind + " options");
          if (kind === "Section" && lib === "WindUI")
            warn(n, "Check section nesting and initial expansion");
          if (kind === "Keybind" && /HoldToInteract\s*=\s*true/i.test(a.text))
            warn(
              n,
              "Hold uses press and release events. Check repeating actions.",
            );
          if (list.length > 1 && kind !== "Tab" && method !== "Label")
            warn(n, "Check extra arguments to " + kind);
          helper = true;
          const head =
            fn + '("' + kind + '", "' + lib + '", "' + method + '", ';
          if (inside) {
            insert(par.startIndex + 1, head);
            insert(par.endIndex - 1, ")");
          } else wrap(par, "(" + head, "))");
        }
        function visit(n, scope) {
          if (n.type === "identifier") return scope[n.text];
          if (n.type === "comment" || n.type === "string") return;
          if (
            n.type === "block" ||
            n.type === "function_declaration" ||
            n.type === "function_definition"
          ) {
            const inner = childScope(scope);
            if (n.type === "function_declaration" && field(n, "name"))
              inner[field(n, "name").text] = null;
            for (const param of field(n, "parameters")?.namedChildren || []) {
              const id = param.namedChildren.find(
                (c) => c.type === "identifier",
              );
              if (id) inner[id.text] = null;
            }
            for (const c of n.namedChildren) visit(c, inner);
            return;
          }
          if (n.type === "assignment_statement") {
            const ids =
              n.namedChildren
                .find((c) => c.type === "variable_list")
                ?.namedChildren.filter((c) => c.type !== "comment") || [];
            const values =
              n.namedChildren
                .find((c) => c.type === "expression_list")
                ?.namedChildren.filter((c) => c.type !== "comment") || [];
            const info = values.map((v, i) => {
              const id = ids[i]?.text || "";
              const raw = v.text;
              if (
                v.type === "function_call" &&
                /^(?:loadstring|require)\s*\(/.test(raw)
              ) {
                if (
                  compat &&
                  /^(SaveManager|ThemeManager|InterfaceManager)$/.test(id) &&
                  raw.includes(id)
                ) {
                  patch(v, ownerName + ".Managers." + id);
                  warn(
                    v,
                    "Replaced " +
                      id +
                      " with built-in settings. Existing files use a different format.",
                  );
                  return null;
                }
                const detected =
                  family(raw) ||
                  family(id) ||
                  (linoria && id === "Library" && raw.includes("Library.lua")
                    ? "Linoria"
                    : null);
                if (
                  detected ||
                  (mode !== "Auto" && /^(ui|lib|library)$/i.test(id))
                ) {
                  const lib = choose(detected);
                  if (extras.has(lib)) {
                    if (
                      lib === "WindUI" &&
                      id === "WindUI" &&
                      raw.startsWith("require") &&
                      raw.includes('WaitForChild("WindUI")')
                    ) {
                      // WindUI's example tries the relative development module before either public loader.
                      let block = n.parent;
                      while (block && block.type !== "do_statement")
                        block = block.parent;
                      const localInit = block
                        ?.descendantsOfType("function_call")
                        .find((call) => call.text === 'require("./src/Init")');
                      if (
                        localInit &&
                        /if\s+ok\s+then\s+WindUI\s*=\s*result\s+else/.test(
                          block.text,
                        )
                      )
                        patch(
                          localInit,
                          fn + 'Bridge("WindUI", ' + loader + ", " + fn + ")",
                        );
                    }
                    if (!types.has(lib) && lib === "WindUI") {
                      warn(
                        v,
                        "Navigation sections become page paths. Untitled groups flow vertically. Check external images and icon packs.",
                      );
                      if (input.includes("Creator.Request"))
                        warn(
                          v,
                          "External requests remain in the original callbacks. Review network calls before running.",
                        );
                    }
                    compat = lib;
                    ownerName = id;
                    types.add(lib);
                    helper = true;
                    patch(
                      v,
                      fn +
                        "Bridge(" +
                        JSON.stringify(lib) +
                        ", " +
                        loader +
                        ", " +
                        fn +
                        ")",
                    );
                    if (lib === "Linoria") {
                      insert(
                        v.endIndex,
                        "; local Options, Toggles = " +
                          id +
                          ".Options, " +
                          id +
                          ".Toggles",
                      );
                      warn(
                        v,
                        "Tabboxes use expandable groups. Check nested dependencies and shortcuts.",
                      );
                    }
                    return null;
                  }
                  patch(v, loader);
                  types.add(lib);
                  if (!detected)
                    warn(v, "Verify the manually selected UI loader");
                  return { type: "lib", lib };
                }
              }
              return visit(v, scope);
            });
            ids.forEach((id, i) => {
              if (id.type !== "identifier") return;
              let dest = scope;
              if (n.parent.type !== "variable_declaration")
                while (
                  !Object.hasOwn(dest, id.text) &&
                  Object.getPrototypeOf(dest)
                )
                  dest = Object.getPrototypeOf(dest);
              dest[id.text] = info[i] || null;
            });
            return;
          }
          if (
            n.type === "variable_declaration" &&
            !n.namedChildren.some((c) => c.type === "assignment_statement")
          ) {
            for (const id of n.descendantsOfType("identifier"))
              scope[id.text] = null;
            return;
          }
          if (n.type === "parenthesized_expression")
            return visit(n.firstNamedChild, scope);
          if (
            n.type === "function_call" &&
            field(n, "name")?.type === "method_index_expression"
          ) {
            const expr = field(n, "name"),
              obj = field(expr, "table"),
              token = field(expr, "method");
            const receiver = visit(obj, scope);
            const method = token.text;
            let result;
            if (compat && !receiver) {
              const target =
                names[method] ||
                {
                  Group: "Group",
                  Image: "ImageCard",
                  Space: "Paragraph",
                  Select: "Set",
                  Highlight: "Success",
                  Popup: "Dialog",
                  Tag: "Tag",
                  SetToggleKey: "SetShortcut",
                  SetUIScale: "SetScale",
                  SetPanelBackground: "Background",
                }[method] ||
                method.replace(/^Add/, "");
              if (
                method === "Toggle" ||
                method === "Dropdown" ||
                method === "Slider" ||
                method === "Input" ||
                method === "Keybind" ||
                method === "Colorpicker"
              ) {
                for (const f of args(n)[0]?.namedChildren || []) {
                  const id = f.text.match(/^Flag\s*=\s*["']([^"']+)["']/)?.[1];
                  if (id && flags.has(id))
                    warn(
                      f,
                      "Duplicate flag " + id + " receives a numbered suffix.",
                    );
                  if (id) flags.add(id);
                }
              }
              if (
                regular.has(target) ||
                names[method] ||
                [
                  "Tab",
                  "Dialog",
                  "Notify",
                  "Column",
                  "Group",
                  "Set",
                  "Success",
                  "Tag",
                  "SetShortcut",
                  "SetScale",
                  "Background",
                ].includes(target)
              ) {
                mapping.push({
                  from: method,
                  to: target,
                  row: token.startPosition.row,
                });
                count++;
              } else if (
                /^Add[A-Z]/.test(method) ||
                (/(?:Tab|Window|Section|Group|Box|Library|WindUI|Fluent|^t$|^w$)\d*$/i.test(
                  obj.text,
                ) &&
                  ![
                    "OnUnload",
                    "Unload",
                    "Destroy",
                    "SetWatermark",
                    "SetWatermarkVisibility",
                    "SelectTab",
                    "SetTheme",
                    "Open",
                    "Close",
                    "Set",
                    "Refresh",
                  ].includes(method))
              )
                warn(token, "Check unrecognized " + method);
            }
            if (receiver) {
              const { type, lib } = receiver;
              let target = method.replace(/^Create/, "");
              const original = target;
              if (!(
                (type === "lib" && target === "Window") ||
                (type === "win" && target === "Tab") ||
                (type === "tab" && miniControls.has(aliases[target] || target))
              ))
                miniSafe = false;
              target = aliases[target] || target;
              if (
                type === "control" &&
                method === "Set" &&
                receiver.kind === "Dropdown" &&
                lib === "Rayfield v1" &&
                receiver.single &&
                args(n)[0]?.type === "table_constructor"
              ) {
                wrap(args(n)[0], "(", ")[1]");
              } else if (type === "lib" && target === "Window") {
                target = "CreateWindow";
                result = { type: "win", lib };
              } else if (type === "win" && target === "Tab")
                result = { type: "tab", lib };
              else if (
                (type === "tab" || type === "section") &&
                regular.has(target)
              )
                result = {
                  type: target === "Section" ? "section" : "control",
                  lib,
                  kind: target,
                  single:
                    target === "Dropdown" &&
                    /MultipleOptions\s*=\s*false/.test(n.text),
                };
              else if (
                target === "Notify" &&
                (type === "lib" || type === "win")
              )
                result = { type: "control", lib };
              else if (type === "lib" && method === "Destroy") {
                patch(token, "Unload");
                count++;
              } else if (type === "win" && method === "SetToggleKey") {
                warn(n, "Set ToggleKey in CreateWindow");
              } else if (type === "control" && method === "OnChanged") {
                patch(token, "Connect");
                insert(obj.endIndex, ".Changed");
                count++;
              } else if (
                type === "control" &&
                [
                  "Disable",
                  "Enable",
                  "SetValue",
                  "SetOptions",
                  "SetText",
                ].includes(method)
              ) {
                patch(
                  token,
                  {
                    Disable: "Lock",
                    Enable: "Unlock",
                    SetValue: "Set",
                    SetOptions: "Refresh",
                    SetText: "Set",
                  }[method],
                );
                count++;
              } else if (
                type === "control" &&
                method === "Set" &&
                receiver.kind === "Dropdown" &&
                lib === "Rayfield v1" &&
                args(n)[0]?.type === "table_constructor"
              ) {
                warn(
                  n,
                  "A single-select dropdown accepts a scalar in Set. Check the selection type.",
                );
              } else if (!methods[type]?.split(" ").includes(method))
                warn(
                  n,
                  "Unmapped " +
                    obj.text.slice(0, 42) +
                    ":" +
                    method +
                    " kept for review",
                );
              else if (method === "Refresh" && args(n).length > 1)
                warn(n, "Check whether Refresh should clear the selection");
              if (result) {
                mapping.push({
                  from: method,
                  to: target,
                  row: token.startPosition.row,
                });
                if (method !== target) patch(token, target);
                options(n, target, lib, original);
                count++;
              }
            } else if (
              !compat &&
              /^(CreateWindow|CreateTab|CreateToggle|CreateSlider|CreateButton)$/.test(
                method,
              )
            )
              warn(n, "Unresolved UI receiver " + obj.text.slice(0, 50));
            for (const c of args(n)) visit(c, scope);
            return result;
          }
          if (
            n.type === "dot_index_expression" &&
            scope[field(n, "table")?.text]
          )
            warn(n, "Review property access " + n.text.slice(0, 72));
          for (const c of n.namedChildren) visit(c, scope);
        }
        visit(tree.rootNode, env);
        if (!types.size)
          throw Error(
            "No supported loader found. Include the local loadstring or require assignment and select the source library.",
          );
        if (!count)
          warn(
            tree.rootNode,
            "No recognized UI calls. Check the loader alias and wrappers.",
          );
        if (tree.rootNode.hasError)
          warn(
            tree.rootNode,
            "The AST contains unsupported Luau syntax. Review unconverted regions.",
          );
        let out = input;
        for (const [a, b, t] of changes.sort(
          (a, b) => b[0] - a[0] || b[1] - a[1],
        ))
          out = out.slice(0, a) + t + out.slice(b);
        if (helper) {
          const prefix = out.match(/^(?:[ \t]*--![^\n]*\n)*/)[0];
          out =
            prefix +
            adapter.replaceAll("__polyOptions", fn) +
            (compat ? "\n" + bridge.replaceAll("__poly", fn) : "") +
            "\n" +
            out.slice(prefix.length);
        }
        vm.loadstring(out, "Converted", true);
        let minis = null;
        const controls = mapping.filter((m) => miniControls.has(m.to)).length;
        if (
          miniSafe &&
          !compat &&
          !notes.length &&
          types.size === 1 &&
          mapping.filter((m) => m.to === "CreateWindow").length === 1 &&
          mapping.filter((m) => m.to === "Tab").length <= 3 &&
          controls >= 1 &&
          controls <= 8 &&
          out.split(loader).length === 2
        ) {
          const compact = out.replace(loader, miniLoader);
          vm.loadstring(compact, "Minis", true);
          minis = { out: compact, controls };
        }
        return {
          out,
          minis,
          notes,
          mapping,
          offset: out.split("\n").length - input.split("\n").length,
          count,
          types: [...types],
        };
      } finally {
        tree?.delete();
        vm.destroy();
      }
    });
  };
}
