// Mount once. Search changes visibility without discarding edited values.
export function gallery(names, { el, btn, field, dropdown, copy, ask, toast }) {
  const grid = document.querySelector("#grid"),
    filter = document.querySelector("#filter");
  const library = fetch("Polymorph.luau").then((r) => r.text());
  const sources = ["published.png", "buttons.png", "backgrounds.png"];
  const choices = ["Main", "Style", "Tools"];
  const make = (tag, props = {}) => Object.assign(el(tag), props);
  function input(type, value, fn, more = {}) {
    const n = make("input", { type, ...more });
    n.value = value;
    n.oninput = () => fn(n.value);
    return n;
  }
  function row(...children) {
    const r = el("div", "row");
    r.append(...children);
    return r;
  }
  function toggle(label, change, checked = false) {
    const n = make("input", { type: "checkbox", checked });
    n.onchange = () => change(n.checked);
    return field(label, n);
  }
  function slider(value, action, min = 0, max = 100) {
    return input("range", value, (v) => action(+v), { min, max });
  }
  function stamp() {
    return new Date().toLocaleTimeString();
  }
  function image(i) {
    return make("img", {
      src: sources[i],
      loading: "lazy",
      alt: ["Interface", "Buttons", "Backgrounds"][i] + " in Polymorph UI",
    });
  }
  function widget(kind, host, output) {
    const say = (text) => (output.textContent = String(text));
    const add = (...nodes) => host.append(...nodes);
    const button = (t, fn) => btn(t, fn);
    const mark = (e) => e.classList.toggle("picked");
    const count = (label, n = 0) =>
      button(label, (e) => {
        say(++n + " clicks");
        mark(e.currentTarget);
      });
    const tag = (v) => el("span", "tag", v);
    switch (kind) {
      case "Accordion":
      case "Section":
      case "TreeView": {
        const panel = make("details", { open: kind === "Section" });
        panel.append(el("summary", "", "Window settings"));
        if (kind === "TreeView") {
          for (const name of choices) {
            const leaf = el("details");
            leaf.append(
              el("summary", "", name),
              button("Select " + name, () => say(name)),
            );
            panel.append(leaf);
          }
        } else
          panel.append(toggle("Show time", (v) => say(v ? stamp() : "Hidden")));
        add(panel);
        break;
      }
      case "AnimatedText":
      case "Primitive": {
        const t = el("strong", "letters", "Polymorph");
        function replay() {
          t.replaceChildren();
          for (const [i, c] of [..."Polymorph"].entries()) {
            const a = el("span", "", c);
            t.append(a);
            if (!matchMedia("(prefers-reduced-motion: reduce)").matches)
              a.animate(
                [
                  {
                    opacity: 0,
                    translate: kind === "AnimatedText" ? "0 12px" : "-8px 0",
                  },
                  { opacity: 1, translate: "none" },
                ],
                { duration: 380, delay: i * 55, fill: "both" },
              );
          }
        }
        add(t, button("Replay", replay));
        replay();
        break;
      }
      case "Avatar":
      case "AvatarGroup":
      case "AvatarEditor":
      case "PlayerPicker": {
        const id = input(
          "text",
          "",
          (v) => {
            say("");
            if (v && !/^\d+$/.test(v)) say("Use numeric Roblox user IDs");
          },
          { placeholder: "Roblox user ID", inputMode: "numeric" },
        );
        const code = () => {
          if (kind === "PlayerPicker")
            return 'tab:PlayerPicker({Title="Players", Callback=function(id) print(id) end})';
          if (kind === "AvatarEditor")
            return 'tab:AvatarEditor({Title="Marketplace", Fit=true})';
          const ids = id.value.trim().split(/[ ,]+/);
          if (
            ids.some(
              (x) =>
                !/^\d+$/.test(x) ||
                Number(x) < 1 ||
                !Number.isSafeInteger(Number(x)),
            )
          )
            return;
          return kind === "Avatar"
            ? "tab:Avatar({UserId=" + ids[0] + "})"
            : "tab:AvatarGroup({Users={" + ids.join(",") + "}})";
        };
        if (kind === "AvatarGroup") {
          id.placeholder = "User IDs, separated by commas";
          id.oninput = () => say("");
        }
        if (kind === "Avatar" || kind === "AvatarGroup") add(id);
        add(
          el("small", "", "Requires Roblox · add to a tab"),
          button("Copy Luau", () =>
            code() ? copy(code()) : say("Enter a valid user ID"),
          ),
        );
        if (kind === "AvatarEditor")
          add(
            make("a", {
              href: "https://www.roblox.com/my/avatar",
              textContent: "Open Roblox avatar editor",
              target: "_blank",
              rel: "noopener",
            }),
          );
        break;
      }
      case "Background": {
        const b = el("div", "art");
        add(
          b,
          dropdown(
            "Pattern",
            ["Gradient", "Stars", "Bubble"],
            "Gradient",
            (v) => (b.className = "art " + v),
          ),
        );
        break;
      }
      case "Badges":
      case "TopbarTags":
      case "DismissibleTags":
      case "TagEditor":
      case "FilterChips": {
        const r = row();
        function addTag(v) {
          const n = button(
            v +
              (kind === "DismissibleTags" || kind === "TagEditor" ? " ×" : ""),
            () => {
              if (kind === "DismissibleTags" || kind === "TagEditor") {
                n.remove();
                say(r.children.length + " tags");
              } else {
                mark(n);
                say(
                  [...r.querySelectorAll(".picked")]
                    .map((b) => b.textContent)
                    .join(", ") || "None",
                );
              }
            },
          );
          n.classList.add("chip");
          r.append(n);
        }
        choices.forEach(addTag);
        add(r);
        if (kind === "TagEditor") {
          const n = input("text", "", () => {}, {
            placeholder: "Type a tag and press Enter",
            maxLength: 22,
          });
          n.onkeydown = (e) => {
            if (e.key === "Enter" && n.value.trim()) {
              addTag(n.value.trim());
              n.value = "";
            }
          };
          add(n);
        }
        if (kind === "DismissibleTags")
          add(
            button("Reset", () => {
              r.replaceChildren();
              choices.forEach(addTag);
              say("");
            }),
          );
        break;
      }
      case "BezierCurve":
      case "XYPad": {
        const pad = make("canvas", { width: 380, height: 160, tabIndex: 0 });
        pad.setAttribute("aria-label", "Use arrow keys or drag");
        const g = pad.getContext("2d");
        let x = 0.4,
          y = 0.45;
        function draw() {
          g.clearRect(0, 0, 380, 160);
          g.strokeStyle = "#97dbc7";
          g.fillStyle = "#b4eedb";
          g.lineWidth = 3;
          g.beginPath();
          if (kind === "BezierCurve") {
            g.moveTo(0, 160);
            g.bezierCurveTo(x * 380, y * 160, 310, 0, 380, 0);
          } else {
            g.moveTo(x * 380, 0);
            g.lineTo(x * 380, 160);
            g.moveTo(0, y * 160);
            g.lineTo(380, y * 160);
          }
          g.stroke();
          g.beginPath();
          g.arc(x * 380, y * 160, 10, 0, 7);
          g.fill();
          say("X " + x.toFixed(2) + "    Y " + (1 - y).toFixed(2));
        }
        const clamp = (n) => Math.min(1, Math.max(0, n));
        pad.onpointerdown = (e) => {
          pad.setPointerCapture(e.pointerId);
          pad.onpointermove(e);
        };
        pad.onpointermove = (e) => {
          if (pad.hasPointerCapture(e.pointerId)) {
            x = clamp(e.offsetX / pad.clientWidth);
            y = clamp(e.offsetY / pad.clientHeight);
            draw();
          }
        };
        pad.onkeydown = (e) => {
          if (e.key.startsWith("Arrow")) {
            e.preventDefault();
            x = clamp(
              x +
                (e.key === "ArrowRight"
                  ? 0.05
                  : e.key === "ArrowLeft"
                    ? -0.05
                    : 0),
            );
            y = clamp(
              y +
                (e.key === "ArrowDown"
                  ? 0.05
                  : e.key === "ArrowUp"
                    ? -0.05
                    : 0),
            );
            draw();
          }
        };
        add(pad);
        draw();
        break;
      }
      case "Button":
        add(count("Press me"));
        break;
      case "CardCheckbox":
      case "Toggle":
        add(
          toggle(
            "Use accent color",
            (on) => {
              host.classList.toggle("marked", on);
              say(on ? "On" : "Off");
            },
            false,
          ),
        );
        break;
      case "CardRadio": {
        for (const v of choices) {
          const n = make("input", {
            type: "radio",
            name: "card",
            checked: v === "Main",
          });
          n.onchange = () => say(v);
          add(field(v, n));
        }
        break;
      }
      case "Calendar":
      case "DateTimePicker":
        add(
          input(kind === "Calendar" ? "date" : "datetime-local", "", (v) =>
            say(v),
          ),
        );
        break;
      case "Carousel":
      case "ImageCard":
      case "ImageCarousel":
      case "ImageCompare": {
        let index = 0;
        const picture = image(0);
        if (kind === "ImageCompare") {
          const frame = el("div", "compare"),
            other = image(1);
          frame.append(other, picture);
          picture.style.clipPath = "inset(0 50% 0 0)";
          add(
            frame,
            slider(
              50,
              (v) =>
                (picture.style.clipPath = "inset(0 " + (100 - v) + "% 0 0)"),
            ),
          );
        } else {
          const change = (d) => {
            index = (index + d + 3) % 3;
            picture.src = sources[index];
            picture.alt = image(index).alt;
            say(index + 1 + " / 3");
          };
          add(
            picture,
            kind === "ImageCard"
              ? button("Open screenshot", () =>
                  window.open(picture.src, "_blank", "noopener"),
                )
              : row(
                  button("Previous", () => change(-1)),
                  button("Next", () => change(1)),
                ),
          );
        }
        break;
      }
      case "CodeBlock":
      case "LuaTextarea":
      case "Paragraph":
      case "Quote": {
        const sample =
          kind === "Quote"
            ? "“" + document.title + "”"
            : kind === "Paragraph"
              ? "Click copy to put this paragraph on your clipboard."
              : 'local tab = window:Tab("Home")';
        const t =
          kind === "LuaTextarea"
            ? make("textarea", { value: sample })
            : el(
                kind === "CodeBlock"
                  ? "code"
                  : kind === "Quote"
                    ? "blockquote"
                    : "p",
                "",
                sample,
              );
        add(
          t,
          button("Copy", () => copy(t.value ?? t.textContent)),
        );
        break;
      }
      case "Colorpicker": {
        const c = input("color", "#b4eedb", (v) => {
          say(v);
          host.style.borderColor = v;
        });
        add(
          c,
          button("Copy hex", () => copy(c.value)),
        );
        break;
      }
      case "GradientEditor":
      case "ContrastMeter": {
        const a = input("color", "#b4eedb", paint),
          b = input("color", "#191919", paint),
          sample = el("div", "art", "Sample");
        function paint() {
          sample.style.background =
            kind === "ContrastMeter"
              ? b.value
              : "linear-gradient(115deg," + a.value + "," + b.value + ")";
          sample.style.color = kind === "ContrastMeter" ? a.value : "white";
          const lum = (c) =>
            c.match(/../g).reduce((s, p, i) => {
              let x = parseInt(p, 16) / 255;
              return (
                s +
                [0.2126, 0.7152, 0.0722][i] *
                  (x <= 0.04045 ? x / 12.92 : ((x + 0.055) / 1.055) ** 2.4)
              );
            }, 0);
          const x = lum(a.value.slice(1)),
            y = lum(b.value.slice(1));
          say(
            kind === "ContrastMeter"
              ? ((Math.max(x, y) + 0.05) / (Math.min(x, y) + 0.05)).toFixed(2) +
                  " : 1"
              : a.value + " / " + b.value,
          );
        }
        add(sample, row(a, b));
        paint();
        break;
      }
      case "Combobox":
      case "CommandPalette":
      case "SearchInput": {
        const list = el("div", "row");
        function find(s) {
          list.replaceChildren(
            ...names
              .filter((k) => k.toLowerCase().includes(s.toLowerCase()))
              .slice(0, 3)
              .map((k) =>
                button(k, () => {
                  if (kind === "CommandPalette") {
                    filter.value = k;
                    filter.oninput();
                    grid.scrollIntoView();
                  } else {
                    box.value = k;
                    say(k);
                    list.replaceChildren();
                  }
                }),
              ),
          );
          if (!list.childElementCount) list.textContent = "No matches";
        }
        const box = input("search", "", find, {
          placeholder: "Find a control",
        });
        box.onfocus = () => find(box.value);
        add(box, list);
        break;
      }
      case "Console":
      case "History": {
        const logs = el("code");
        add(
          logs,
          row(
            button("Add entry", () => {
              logs.textContent = (
                stamp() +
                " · " +
                performance.now().toFixed(0) +
                " ms\n" +
                logs.textContent
              )
                .split("\n")
                .slice(0, 4)
                .join("\n");
            }),
            button("Clear", () => (logs.textContent = "")),
          ),
        );
        break;
      }
      case "ContextMenu":
      case "Dropdown":
      case "Popup":
      case "SplitButton": {
        const pick = dropdown(kind, choices, "Main", say);
        if (kind === "ContextMenu")
          host.oncontextmenu = (e) => {
            e.preventDefault();
            pick.click();
          };
        add(
          kind === "SplitButton"
            ? row(
                button("Copy", () => copy(pick.textContent)),
                pick,
              )
            : pick,
        );
        if (kind === "ContextMenu") say("Right-click or tap to open");
        break;
      }
      case "Countdown":
      case "Stopwatch": {
        const t = el("strong", "clock");
        let start = 0,
          passed = 0,
          task;
        const stop = () => {
          clearInterval(task);
          task = null;
          startButton.textContent = "Start";
        };
        const update = () => {
          const d = passed + (task ? Date.now() - start : 0);
          t.textContent =
            (
              (kind === "Countdown" ? Math.max(0, 30000 - d) : d) / 1000
            ).toFixed(1) + " s";
          if (kind === "Countdown" && d >= 30000) {
            stop();
            passed = 0;
          }
        };
        const startButton = button("Start", () => {
          if (task) {
            passed += Date.now() - start;
            stop();
          } else {
            start = Date.now();
            task = setInterval(update, 80);
            startButton.textContent = "Pause";
          }
        });
        add(
          t,
          row(
            startButton,
            button("Reset", () => {
              stop();
              passed = 0;
              update();
            }),
          ),
        );
        update();
        break;
      }
      case "DataTable":
      case "KeyValueTable":
      case "Spreadsheet": {
        const rows = [
          ["Controls", names.length],
          ["Themes", 38],
          ["Holidays", 8],
        ];
        const table = el("table");
        let asc = false;
        function draw() {
          table.replaceChildren();
          for (const [key, n] of rows) {
            const tr = table.insertRow();
            tr.insertCell().textContent = key;
            const cell = tr.insertCell();
            cell.textContent = n;
            if (kind === "Spreadsheet") {
              cell.contentEditable = "true";
              cell.oninput = () =>
                say(
                  "Sum " +
                    [...table.rows].reduce(
                      (s, r) => s + (+r.cells[1].textContent || 0),
                      0,
                    ),
                );
            } else cell.append(button("Copy", () => copy(String(n))));
          }
        }
        draw();
        add(table);
        if (kind !== "Spreadsheet")
          add(
            button("Sort by value", () => {
              asc = !asc;
              rows.sort((a, b) => (a[1] - b[1]) * (asc ? 1 : -1));
              draw();
            }),
          );
        else say("Edit a number");
        break;
      }
      case "Dialog":
      case "SlideOverDrawer": {
        const trigger = button("Open", () => {
          const d = el("dialog", kind === "SlideOverDrawer" ? "drawer" : "");
          d.append(
            el("h3", "", kind),
            el("p", "", "Apply the accent to this card?"),
            row(
              button("Cancel", () => d.close()),
              button("Apply", () => {
                mark(host);
                d.close();
              }),
            ),
          );
          document.body.append(d);
          d.onclose = () => d.remove();
          d.showModal();
        });
        add(trigger);
        break;
      }
      case "Dividers":
      case "Space": {
        const bar = el("div", "bar");
        add(
          tag("Above"),
          bar,
          tag("Below"),
          slider(6, (v) => (bar.style.height = v + "px"), 1, 32),
        );
        if (kind === "Space") bar.style.background = "transparent";
        break;
      }
      case "EmptyState": {
        let n = 0;
        const l = el("span", "", "No notes");
        add(
          l,
          row(
            button("Add note", () => {
              n++;
              l.textContent = "Note " + n + " · " + stamp();
            }),
            button("Clear", () => {
              n = 0;
              l.textContent = "No notes";
            }),
          ),
        );
        break;
      }
      case "Error":
      case "Input":
      case "PasswordInput": {
        const p = kind === "PasswordInput";
        const t = input(
          p ? "password" : "text",
          "",
          (v) =>
            say(
              kind === "Error"
                ? /^[0-9]+$/.test(v)
                  ? "Valid number"
                  : "Enter digits only"
                : v.length + " characters",
            ),
          {
            placeholder: kind === "Error" ? "Enter digits" : "Type here",
            autocomplete: "off",
          },
        );
        add(
          t,
          p
            ? button(
                "Show / hide",
                () => (t.type = t.type === "password" ? "text" : "password"),
              )
            : button("Clear", () => {
                t.value = "";
                say("");
              }),
        );
        break;
      }
      case "FileDropzone":
      case "MusicPlayer":
      case "VideoPlayer": {
        const file = make("input", {
          type: "file",
          accept:
            kind === "MusicPlayer"
              ? "audio/*"
              : kind === "VideoPlayer"
                ? "video/*"
                : ".lua,.luau,.txt,.json",
        });
        const pick = button("Choose a local file", () => file.click());
        let url;
        const media =
          kind === "FileDropzone"
            ? null
            : make(kind === "VideoPlayer" ? "video" : "audio", {
                controls: true,
                preload: "metadata",
              });
        function load(f) {
          if (!f) return;
          if (media) {
            if (url) URL.revokeObjectURL(url);
            media.src = url = URL.createObjectURL(f);
          }
          say(f.name + " · " + f.size + " bytes");
        }
        file.onchange = () => load(file.files[0]);
        host.ondragover = (e) => e.preventDefault();
        host.ondrop = (e) => {
          e.preventDefault();
          load(e.dataTransfer.files[0]);
        };
        add(pick);
        if (media) add(media);
        say("Local files only");
        break;
      }
      case "FloatingHUD": {
        const handle = button("Drag", () => {});
        handle.style.touchAction = "none";
        handle.style.cursor = "move";
        let x, y;
        handle.onpointerdown = (e) => {
          handle.setPointerCapture(e.pointerId);
          x = e.clientX - handle.offsetLeft;
          y = e.clientY - handle.offsetTop;
        };
        handle.onpointermove = (e) => {
          if (handle.hasPointerCapture(e.pointerId)) {
            handle.style.position = "absolute";
            handle.style.left =
              Math.max(
                0,
                Math.min(host.clientWidth - handle.offsetWidth, e.clientX - x),
              ) + "px";
            handle.style.top =
              Math.max(
                0,
                Math.min(
                  host.clientHeight - handle.offsetHeight,
                  e.clientY - y,
                ),
              ) + "px";
          }
        };
        add(handle);
        break;
      }
      case "InlineAlert":
      case "Notification":
      case "Snackbar": {
        add(
          button("Show " + kind, () => {
            if (kind === "InlineAlert") {
              const alert = row(
                tag(stamp()),
                button("Dismiss", () => alert.remove()),
              );
              add(alert);
            } else toast(kind + " · " + stamp());
          }),
        );
        break;
      }
      case "Keybind":
      case "Keycaps": {
        const k = button("Press to bind", () => {
          k.textContent = "Press a key";
          k.focus();
          k.onkeydown = (e) => {
            e.preventDefault();
            e.stopPropagation();
            k.textContent = e.code;
            say("Captured");
            k.onkeydown = null;
          };
        });
        k.onblur = () => {
          if (k.onkeydown) {
            k.onkeydown = null;
            k.textContent = "Press to bind";
          }
        };
        add(k);
        break;
      }
      case "KeySystem":
      case "SegmentedKeyInput": {
        const code = String(
          (crypto.getRandomValues(new Uint32Array(1))[0] % 9000) + 1000,
        );
        const keys = row();
        for (let i = 0; i < 4; i++) {
          const n = input(
            "text",
            "",
            (v) => {
              if (v) n.nextSibling?.focus();
              say("");
            },
            { maxLength: 1, inputMode: "numeric" },
          );
          n.className = "digit";
          keys.append(n);
        }
        add(
          el("small", "", "Type " + code + " to check the input"),
          keys,
          button("Check", () =>
            say(
              [...keys.children].map((c) => c.value).join("") === code
                ? "Match"
                : "Try again",
            ),
          ),
        );
        break;
      }
      case "Link":
        add(
          make("a", {
            href: "https://github.com/JustASocial/Polymorph-UI",
            target: "_blank",
            rel: "noopener",
            textContent: "View on GitHub",
          }),
        );
        break;
      case "LiveGraph":
      case "Stat": {
        const graph = make("canvas", { width: 400, height: 120 }),
          g = graph.getContext("2d");
        let last = 0,
          id,
          frames = 0,
          values = [];
        function tick(t) {
          frames++;
          if (t - last > 250) {
            const fps = Math.round((1000 * frames) / (t - last));
            frames = 0;
            last = t;
            values.push(fps);
            values = values.slice(-50);
            say(fps + " FPS · browser");
            g.clearRect(0, 0, 400, 120);
            g.fillStyle = "#b4eedb";
            values.forEach((v, i) =>
              g.fillRect(i * 8, 120, 6, (-v * 112) / Math.max(...values, 60)),
            );
          }
          id = requestAnimationFrame(tick);
        }
        const b = button("Measure FPS", () => {
          if (id) {
            cancelAnimationFrame(id);
            id = 0;
            b.textContent = "Measure FPS";
          } else {
            last = performance.now();
            frames = 0;
            id = requestAnimationFrame(tick);
            b.textContent = "Stop";
          }
        });
        if (kind === "LiveGraph") add(graph);
        add(b);
        break;
      }
      case "NumberStepper":
      case "Pagination": {
        let n = 1;
        const label = el("strong", "", "1");
        const update = (d) => {
          n = Math.max(1, Math.min(n + d, kind === "Pagination" ? 10 : 100));
          label.textContent = n;
          say(kind === "Pagination" ? "Page " + n + " of 10" : "Value " + n);
        };
        add(
          row(
            button("−", () => update(-1)),
            label,
            button("+", () => update(1)),
          ),
        );
        break;
      }
      case "OpenButton":
        add(button("Open playground", () => (location.hash = "example")));
        break;
      case "Progress":
      case "Slider": {
        const bar = make("progress", { value: 45, max: 100 });
        if (kind === "Progress") add(bar);
        add(
          slider(45, (v) => {
            bar.value = v;
            say(v + "%");
          }),
        );
        say("45%");
        break;
      }
      case "Rating": {
        const r = row();
        for (let i = 1; i <= 5; i++)
          r.append(
            button(i, () => {
              [...r.children].forEach((b, j) =>
                b.classList.toggle("picked", j < i),
              );
              say(i + " / 5");
            }),
          );
        add(r);
        break;
      }
      case "RadialWheel": {
        const wheel = el("div", "wheel");
        for (let i = 0; i < 6; i++) {
          const n = button(i + 1, () => {
            say("Action " + (i + 1));
            wheel
              .querySelectorAll("button")
              .forEach((b) => b.classList.toggle("picked", b === n));
          });
          n.style.left = 50 + 34 * Math.cos((i * Math.PI) / 3) + "%";
          n.style.top = 50 + 34 * Math.sin((i * Math.PI) / 3) + "%";
          wheel.append(n);
        }
        add(wheel);
        break;
      }
      case "Skeleton": {
        const art = el("div", "skeleton");
        add(
          art,
          button("Load screenshot", async () => {
            art.className = "skeleton";
            art.replaceChildren();
            const i = image(0);
            i.loading = "eager";
            await i.decode();
            art.className = "";
            art.append(i);
          }),
        );
        break;
      }
      case "SortableList": {
        const items = [...choices];
        const draw = () => {
          host.replaceChildren();
          items.forEach((s, i) =>
            add(
              field(
                s,
                row(
                  ...[-1, 1].map((d) => {
                    const b = button(d < 0 ? "Up" : "Down", () => {
                      items.splice(i, 1);
                      items.splice(i + d, 0, s);
                      draw();
                    });
                    b.disabled = !items[i + d];
                    return b;
                  }),
                ),
              ),
            ),
          );
        };
        draw();
        break;
      }
      case "Tooltip": {
        const b = button("Hover or tap", () => say("This is a tooltip"));
        b.onfocus = b.onmouseenter = b.onclick;
        b.onblur = b.onmouseleave = () => say("");
        add(b);
        break;
      }
      case "Breadcrumbs":
      case "ConnectedButtonGroup":
      case "FABDock":
      case "HorizontalTabs":
      case "ModeSwitcher":
      case "SegmentedControl":
      case "Stepper":
      case "VerticalTabSection": {
        const r = el("div", "group " + kind);
        for (const [i, t] of (kind === "ModeSwitcher"
          ? ["Light", "Dark"]
          : choices
        ).entries()) {
          const b = button(kind === "Stepper" ? i + 1 : t, () => {
            [...r.children].forEach((v) =>
              v.classList.toggle("picked", v === b),
            );
            say(t);
            if (kind === "ModeSwitcher")
              host.classList.toggle("light", i === 0);
          });
          r.append(b);
        }
        add(r);
        break;
      }
      default:
        throw Error("Missing component " + kind);
    }
  }
  for (const name of names) {
    const card = el("article", "demo"),
      host = el("div", "stage"),
      output = el("output");
    const source = btn("Source", async () => {
      const code = await library;
      const i = code.indexOf('modules["Components.' + name + '"]');
      const j = code.indexOf('\nmodules["', i + 10);
      const d = el("dialog", "sourceview");
      d.append(
        row(
          el("h3", "", name),
          btn("Copy", () => copy(code.slice(i, j))),
          btn("Close", () => d.close()),
        ),
        el("pre", "", code.slice(i, j)),
      );
      document.body.append(d);
      d.onclose = () => d.remove();
      d.showModal();
    });
    const photo = el("div", "photo"),
      index = names.indexOf(name);
    photo.style.backgroundImage =
      "url(teal" + (Math.floor(index / 12) + 1) + ".png)";
    photo.style.backgroundPosition =
      ((index % 4) * 100) / 3 + "% " + Math.floor((index % 12) / 4) * 50 + "%";
    photo.setAttribute("role", "img");
    photo.setAttribute("aria-label", name + " in Roblox");
    host.hidden = output.hidden = true;
    const label = [
      "PlayerPicker",
      "Avatar",
      "AvatarGroup",
      "AvatarEditor",
    ].includes(name)
      ? "Luau"
      : "Try";
    const open = btn(label, () => {
      photo.hidden = !photo.hidden;
      host.hidden = output.hidden = !photo.hidden;
      open.textContent = photo.hidden ? "Photo" : label;
    });
    card.dataset.name = name;
    card.append(row(el("h3", "", name), open, source), photo, host, output);
    grid.append(card);
    widget(name, host, output);
    for (const n of host.querySelectorAll("input,textarea"))
      n.setAttribute("aria-label", n.placeholder || name);
  }
  filter.oninput = () => {
    let count = 0;
    for (const child of grid.children) {
      child.hidden = !child.dataset.name
        .toLowerCase()
        .includes(filter.value.toLowerCase().trim());
      if (!child.hidden) count++;
    }
    document.querySelector("#count").textContent = count;
  };
  filter.oninput();
}
