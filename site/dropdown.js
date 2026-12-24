let opened;
export function close() {
  if (!opened) return;
  const { menu, b, life } = opened;
  life.abort();
  menu.remove();
  b.setAttribute("aria-expanded", "false");
  opened = null;
}
export function dropdown(label, items, val, fn, colors = {}) {
  const b = document.createElement("button");
  b.type = "button";
  b.className = "drop";
  b.textContent = val;
  b.setAttribute("aria-haspopup", "listbox");
  b.setAttribute("aria-expanded", "false");
  b.setAttribute("aria-label", label + " · " + val);
  const show = () => {
    if (opened?.b === b) {
      close();
      return;
    }
    close();
    const menu = document.createElement("div"),
      life = new AbortController();
    opened = { b, menu, life };
    const signal = life.signal;
    menu.className = "picklist";
    menu.setAttribute("role", "listbox");
    menu.setAttribute("aria-label", label);
    menu.style.setProperty(
      "--local",
      getComputedStyle(b).getPropertyValue("--selected"),
    );
    const rect = b.getBoundingClientRect();
    const below = innerHeight - rect.bottom;
    const up =
      below < Math.min(items.length * 42 + 20, 292) && rect.top > below;
    menu.style.maxHeight = Math.min(300, (up ? rect.top : below) - 14) + "px";
    menu.style.width =
      Math.min(Math.max(195, rect.width), innerWidth - 24) + "px";
    menu.style.left =
      Math.max(
        8,
        Math.min(
          innerWidth - parseFloat(menu.style.width) - 10,
          rect.right - parseFloat(menu.style.width),
        ),
      ) + "px";
    menu.style[up ? "bottom" : "top"] =
      6 + (up ? innerHeight - rect.top : rect.bottom) + "px";
    for (const name of items) {
      const opt = document.createElement("button");
      opt.type = "button";
      opt.setAttribute("role", "option");
      opt.setAttribute("aria-selected", name === val);
      opt.textContent = name;
      opt.tabIndex = -1;
      if (colors[name]) {
        const dot = document.createElement("i");
        dot.style.background = "#" + colors[name][0];
        opt.prepend(dot);
      }
      opt.onclick = () => {
        val = name;
        b.textContent = name;
        b.setAttribute("aria-label", label + " · " + name);
        close();
        b.focus({ preventScroll: true });
        fn(name);
      };
      menu.append(opt);
    }
    document.body.append(menu);
    b.setAttribute("aria-expanded", "true");
    let pos = Math.max(0, items.indexOf(val)),
      prefix = "",
      at = 0;
    function go(i) {
      pos = (i + items.length) % items.length;
      const n = menu.children[pos];
      n.focus({ preventScroll: true });
      menu.scrollTop = n.offsetTop - menu.clientHeight / 2 + n.offsetHeight / 2;
    }
    go(pos);
    menu.onkeydown = (e) => {
      if (["Escape", "Tab"].includes(e.key)) {
        close();
        b.focus();
        return;
      }
      if (e.key === "ArrowDown" || e.key === "ArrowUp") {
        e.preventDefault();
        go(pos + (e.key === "ArrowDown" ? 1 : -1));
      }
      if (e.key === "Home" || e.key === "End") {
        e.preventDefault();
        go(e.key === "Home" ? 0 : items.length - 1);
      }
      if (e.key.length === 1 && e.key !== " ") {
        prefix =
          (performance.now() - at > 700 ? "" : prefix) + e.key.toLowerCase();
        at = performance.now();
        const i = items.findIndex((v) => v.toLowerCase().startsWith(prefix));
        if (i >= 0) go(i);
      }
    };
    document.addEventListener(
      "pointerdown",
      (e) => {
        if (!menu.contains(e.target) && !b.contains(e.target)) close();
      },
      { capture: true, signal },
    );
    document.addEventListener(
      "scroll",
      (e) => {
        if (!menu.contains(e.target)) close();
      },
      { capture: true, signal },
    );
    window.addEventListener("resize", close, { signal });
  };
  b.onclick = show;
  b.onkeydown = (e) => {
    if (e.key === "ArrowDown" || e.key === "ArrowUp") {
      e.preventDefault();
      show();
    }
  };
  return b;
}
