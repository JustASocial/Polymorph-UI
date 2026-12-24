const root = document.documentElement;
const reduce = matchMedia("(prefers-reduced-motion: reduce)");
const contrast = matchMedia("(forced-colors: active)");
const bars = new Map();
let frame,
  scan = true;
function schedule(rescan = false) {
  scan ||= rescan === true;
  if (!frame) frame = requestAnimationFrame(draw);
}
const resize = new ResizeObserver(() => schedule());
const selector =
  "pre, textarea, .ui nav, .page, .picklist, #mapping, dialog, #snippet";
function createBar(node, horizontal) {
  const bar = document.createElement("div");
  bar.className = "snake-scroll" + (horizontal ? " across" : "");
  bar.setAttribute("aria-hidden", "true");
  bar.innerHTML =
    '<svg width="100%" height="100%"><path fill="none" stroke="currentColor" stroke-width="3.5" stroke-linecap="round"/><circle fill="currentColor" r="3.6"/><circle fill="#191919" r="1"/></svg>';
  (node.closest("dialog[open]") || document.body).append(bar);
  const prop = horizontal ? "scrollLeft" : "scrollTop";
  let drag;
  const pos = (e) => (horizontal ? e.clientX : e.clientY);
  bar.onpointerdown = (e) => {
    if (e.button !== 0) return;
    e.preventDefault();
    bar.setPointerCapture(e.pointerId);
    bar.classList.add("held");
    drag = { start: pos(e), value: node[prop] };
  };
  bar.onpointermove = (e) => {
    if (drag) node[prop] = drag.value + (pos(e) - drag.start) * bar.ratio;
  };
  bar.onlostpointercapture = () => {
    drag = null;
    bar.classList.remove("held");
  };
  bar.addEventListener(
    "wheel",
    (e) => {
      const delta =
        (horizontal ? e.deltaX || e.deltaY : e.deltaY) *
        (e.deltaMode === 1 ? 16 : 1);
      const old = node[prop];
      node[prop] += delta;
      if (node[prop] !== old) e.preventDefault();
    },
    { passive: false },
  );
  return bar;
}
function paint(bar, length, phase, h) {
  const [path, head, eye] = bar.firstChild.children;
  const pt = (a, b) => (h ? [b, a] : [a, b]);
  const mid = (i) => 7 + 2.35 * Math.sin(i * 0.15 + phase);
  let d = "";
  for (let i = 3; i < length - 5; i += 2)
    d += (i === 3 ? "M" : "L") + pt(mid(i), i).join(" ");
  path.setAttribute("d", d);
  for (const dot of [head, eye]) {
    const [x, y] = pt(
      mid(length - 6) + (dot === eye ? 1 : 0),
      length - (dot === eye ? 4.7 : 6),
    );
    dot.setAttribute("cx", x);
    dot.setAttribute("cy", y);
  }
}
function draw() {
  frame = 0;
  if (scan) {
    scan = false;
    const nodes = contrast.matches
      ? new Set()
      : new Set([root, ...document.querySelectorAll(selector)]);
    for (const [n, pair] of bars)
      if (!nodes.has(n)) {
        pair.forEach((b) => b.remove());
        bars.delete(n);
        resize.unobserve(n);
        n.classList.remove("custom-scroll");
      }
    for (const n of nodes)
      if (!bars.has(n)) {
        bars.set(n, []);
        resize.observe(n);
        n.classList.add("custom-scroll");
      }
  }
  for (const [n, pair] of bars) {
    const page = n === root;
    const r = page
      ? {
          top: 0,
          left: 0,
          width: innerWidth,
          height: innerHeight,
          right: innerWidth,
          bottom: innerHeight,
        }
      : n.getBoundingClientRect();
    const style = getComputedStyle(n);
    for (let axis = 0; axis < 2; axis++) {
      const h = axis === 1,
        extent = h ? n.clientWidth : n.clientHeight;
      const range = (h ? n.scrollWidth : n.scrollHeight) - extent;
      const span = (h ? r.width : r.height) - 16;
      let bar = pair[axis];
      if (
        range < 2 ||
        span < 34 ||
        r.bottom < 0 ||
        r.right < 0 ||
        r.top > innerHeight ||
        r.left > innerWidth ||
        (!page && !/auto|scroll/.test(h ? style.overflowX : style.overflowY)) ||
        (page && h)
      ) {
        if (bar) bar.hidden = true;
        continue;
      }
      if (!bar) bar = pair[axis] = createBar(n, h);
      const length = Math.min(
        span * 0.75,
        Math.max(32, Math.min(96, (span * extent) / (extent + range))),
      );
      const value = h ? n.scrollLeft : n.scrollTop;
      const offset = 8 + ((span - length) * value) / range;
      bar.hidden = false;
      bar.ratio = range / (span - length);
      bar.style[h ? "width" : "height"] = length + "px";
      bar.style.transform =
        "translate3d(" +
        (h ? r.left + offset : r.right - 14) +
        "px," +
        (h ? r.bottom - 14 : r.top + offset) +
        "px,0)";
      const phase = reduce.matches ? 0 : value * 0.028;
      if (bar.phase !== phase || bar.length !== length) {
        paint(bar, length, phase, h);
        bar.phase = phase;
        bar.length = length;
      }
    }
  }
}
const observer = new MutationObserver((records) => {
  if (records.some((e) => !e.target.closest?.(".snake-scroll"))) schedule(true);
});
observer.observe(document.body, {
  subtree: true,
  childList: true,
  attributes: true,
  attributeFilter: ["hidden", "class", "open"],
});
document.addEventListener("scroll", schedule, true);
document.addEventListener("input", schedule, true);
window.addEventListener("resize", schedule);
contrast.addEventListener("change", () => schedule(true));
document.fonts.ready.then(() => schedule(true));
schedule(true);

// Let a single stroke follow the selected section, even during rapid navigation.
let active;
export function moveToSection(section) {
  const link = document.querySelector(".links a.active");
  if (!link) return;
  const from = active?.getBoundingClientRect(),
    to = link.getBoundingClientRect();
  active = link;
  schedule(true);
  if (reduce.matches || !from || from.left === to.left) return;
  const a = from.left + from.width / 2,
    b = to.left + to.width / 2;
  const distance = Math.abs(a - b);
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("aria-hidden", "true");
  svg.setAttribute("class", "route-trace");
  svg.style.left = Math.min(a, b) - 4 + "px";
  svg.style.top = to.bottom - 6 + "px";
  svg.setAttribute("width", distance + 8);
  svg.setAttribute("height", 12);
  const path = document.createElementNS(svg.namespaceURI, "path");
  let d = "";
  for (let i = 0; i <= distance; i += 2)
    d +=
      (i ? "L" : "M") +
      (4 + (a < b ? i : distance - i)) +
      " " +
      (6 + 2 * Math.sin(i * 0.14));
  path.setAttribute("d", d);
  path.setAttribute("pathLength", "100");
  svg.append(path);
  document.querySelector(".route-trace")?.remove();
  document.body.append(svg);
  path.animate([{ strokeDashoffset: 38 }, { strokeDashoffset: -100 }], {
    duration: 420,
    easing: "cubic-bezier(.22,.62,.25,1)",
    fill: "both",
  }).onfinish = () => svg.remove();
  section.animate(
    [
      { opacity: 0.55, transform: "translateY(6px)" },
      { opacity: 1, transform: "none" },
    ],
    { duration: 240, easing: "cubic-bezier(.2,.8,.2,1)" },
  ).onfinish = () => schedule();
}
