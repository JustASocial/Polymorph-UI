const $ = (s) => document.querySelector(s),
  $$ = (s) => [...document.querySelectorAll(s)];
const esc = (v) =>
  String(v)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
const ui = $("#page"),
  auth = $("#auth"),
  modal = $("#modal");
const themes = [
  ["Mint", "#a5edd3"],
  ["Sky", "#a9d6ff"],
  ["Lilac", "#d5bcfa"],
  ["Peach", "#ffc1a8"],
  ["Rose", "#ffaec4"],
  ["Honey", "#f6d684"],
];
let me,
  register = true,
  tab = "Scripts",
  timer,
  view = 0,
  selection = "",
  days = 7,
  metric = 0;
function note(t) {
  clearTimeout(timer);
  $("#notice").textContent = t;
  timer = setTimeout(() => ($("#notice").textContent = ""), 3500);
}
function error(e) {
  if (modal.open) $("#modal .error").textContent = e.message;
  else if (!$("#account").hidden) $("#auth .error").textContent = e.message;
  else note(e.message);
}
async function act(button, fn) {
  if (button) button.disabled = true;
  try {
    await fn();
  } catch (e) {
    error(e);
  } finally {
    if (button) button.disabled = false;
  }
}
async function api(path, data) {
  const r = await fetch("/api/" + path, {
    method: data ? "POST" : "GET",
    headers: { "X-PCS": "1", "Content-Type": "application/json" },
    body: data && JSON.stringify(data),
  });
  if (r.status === 401 && me) {
    me = null;
    location.reload();
  }
  if (!r.ok) throw Error((await r.text()).slice(0, 200));
  return r.json();
}
function apply() {
  const { theme, size } = me.settings;
  document.documentElement.style.setProperty("--a", themes[theme][1]);
  document.documentElement.style.setProperty("--font", size + "px");
}
function changePassword() {
  show(
    "Change password",
    '<p>Use 15–160 characters with upper and lower case, a number and a symbol. Leave out your username. All sessions will sign out.</p><label>Current password<input type="password" name="current" required autocomplete="current-password"></label><label>New password<input type="password" name="password" minlength="15" maxlength="160" required autocomplete="new-password"></label><label>Repeat new password<input type="password" name="confirm" required autocomplete="new-password"></label>',
    "Change password",
    async (b) => {
      if (b.password !== b.confirm) throw Error("Passwords do not match");
      await api("password", { current: b.current, password: b.password });
      location.replace("/#login");
      location.reload();
    },
  );
}
async function refresh() {
  me = await api("me");
  $("#landing").hidden = true;
  if (me.admin && !$("#statistics")) {
    $("nav").insertAdjacentHTML(
      "beforeend",
      '<button id="statistics"><svg viewBox="0 0 24 24"><path d="M3 19V5h18v14ZM7 14l4-4 3 3 4-5"/></svg>Statistics</button>',
    );
  }
  me.settings = { theme: 0, size: 15, wrap: false, ...me.settings };
  apply();
  $("#account").hidden = true;
  $("#workspace").hidden = false;
  $(".identity b").textContent = me.name;
  if (!me.scripts.some((s) => s.id === selection)) selection = "";
  render();
}
$("#switch").onclick = () => {
  register = !register;
  history.replaceState(null, "", register ? "#register" : "#login");
  $("#welcome").textContent = $("#submit").textContent = register
    ? "Create account"
    : "Sign in";
  $("#subtitle").textContent = register
    ? "Your personal workspace for Luau scripts."
    : "Welcome back to your workspace.";
  $("#optional").hidden =
    $("#rules").hidden =
    auth.elements.email.disabled =
      !register;
  $("#hint").textContent = register
    ? "Already registered?"
    : "New to Polymorph?";
  $("#switch").textContent = register ? "Sign in" : "Create account";
  auth.elements.name.placeholder = register
    ? "Choose a username"
    : "Your username";
  auth.elements.password.autocomplete = register
    ? "new-password"
    : "current-password";
  $("#auth .error").textContent = "";
};
$("#show").onclick = (e) => {
  const p = auth.elements.password;
  p.type = p.type === "password" ? "text" : "password";
  e.target.textContent = p.type === "password" ? "Show" : "Hide";
};
auth.oninput = () => {
  const v = auth.elements.password.value;
  const n = [
    v.length >= 15,
    /[A-Z]/.test(v) && /[a-z]/.test(v),
    /\d/.test(v),
    /[\W_]/.test(v),
  ].filter(Boolean).length;
  $$(".strength i").forEach((el, i) => el.classList.toggle("lit", i < n));
};
auth.onsubmit = (e) => {
  e.preventDefault();
  $("#auth .error").textContent = "";
  act($("#submit"), async () => {
    await api(
      register ? "register" : "login",
      Object.fromEntries(new FormData(auth)),
    );
    await refresh();
    auth.reset();
  });
};
$("#logout").onclick = (e) =>
  act(e.target, async () => {
    await api("logout", {});
    location.reload();
  });
const icons = {
  Scripts: "M5 3h10l4 4v14H5Z M14 3v6h5 M9 12l-2 2 2 2m6-4 2 2-2 2",
  Analytics: "M3 4v17h18 M8 16v-5m5 5V5m5 11V8",
  Control:
    "M3 7h6m4 0h8M3 17h11m4 0h3 M13 7a2 2 0 1 1-4 0 2 2 0 0 1 4 0 M18 17a2 2 0 1 1-4 0 2 2 0 0 1 4 0",
  Settings: "M20 6 12 2 4 6v12l8 4 8-4Z M16 12a4 4 0 1 1-8 0 4 4 0 1 1 8 0",
};
$("nav").innerHTML = Object.entries(icons)
  .map(
    ([name, d]) =>
      '<button><svg viewBox="0 0 24 24"><path d="' +
      d +
      '"/></svg>' +
      name +
      "</button>",
  )
  .join("");
$("nav").onclick = (e) => {
  const b = e.target.closest("button");
  if (b) {
    tab = b.textContent;
    render();
  }
};
function header(desc, action = "") {
  ui.innerHTML =
    "<header><div><h1>" +
    tab +
    "</h1><p>" +
    desc +
    "</p></div>" +
    action +
    "</header>";
}
function show(title, content, button, action) {
  modal.innerHTML =
    "<form><h2>" +
    esc(title) +
    "</h2>" +
    content +
    '<div role="alert" class="error"></div><div class="actions"><button type="button" id="cancel">' +
    (button ? "Cancel" : "Close") +
    "</button>" +
    (button ? '<button class="primary">' + button + "</button>" : "") +
    "</div></form>";
  $("#cancel").onclick = () => modal.close();
  $("#modal form").onsubmit = (e) => {
    e.preventDefault();
    if (action)
      act(e.submitter, () =>
        action(Object.fromEntries(new FormData(e.target))),
      );
  };
  if (!modal.open) modal.showModal();
}
modal.onclose = () => modal.replaceChildren();
async function copy(text) {
  try {
    await navigator.clipboard.writeText(text);
    note("Copied to clipboard");
    if (modal.open) $("#modal .error").textContent = "Copied to clipboard";
  } catch {
    show("Copy manually", "<textarea readonly>" + esc(text) + "</textarea>");
    $("#modal textarea").select();
  }
}
function snippet(title, text, description) {
  show(
    title,
    "<p>" + description + "</p><pre>" + esc(text) + "</pre>",
    "Copy",
    () => copy(text),
  );
}
const endpoint = (s) => "scripts/" + s.id;
const raw = (s) => location.origin + "/raw/" + s.id;
const loader = (url) => 'loadstring(game:HttpGet("' + url + '"))()';
async function editor(s) {
  const info = s ? await api(endpoint(s)) : { source: "" };
  show(
    s ? "Edit script" : "New script",
    '<label>Title<input required name="title" maxlength="80" placeholder="Script name" value="' +
      esc(s?.title || "") +
      '"></label><label>Visibility<select name="access"><option value="secure">Secure · Server launch</option><option value="public">Public · Anyone with the link</option></select></label><p class="fine" id="privacy"></p><div class="row"><label class="button">Import file<input type="file" id="file" accept=".luau,.lua,.txt" hidden></label><small>Luau · 256 KB maximum</small></div><textarea name="source" required spellcheck="false" aria-label="Source" placeholder="Paste your Luau script here" class="' +
      (me.settings.wrap ? "wrap" : "") +
      '"></textarea>',
    s ? "Save changes" : "Publish script",
    async (b) => {
      const secure = b.access === "secure";
      if (
        s?.secure &&
        !secure &&
        !confirm(
          "Anyone with the raw link will be able to read this script. Continue?",
        )
      )
        return;
      const { id } = await api(s ? endpoint(s) : "scripts", {
        title: b.title,
        source: b.source,
        secure,
        revision: info.revision,
      });
      await refresh();
      const saved = me.scripts.find((v) => v.id === id);
      show(
        "Script saved",
        "<p>" +
          (secure
            ? "Raw access is closed. Share this loader with your players."
            : "Anyone with this link can read your source.") +
          "</p><pre>" +
          (secure ? loader(location.origin + "/run/" + id) : raw(saved)) +
          '</pre><button type="button" id="launch">Loadstring</button>',
        secure ? "Copy loadstring" : "Copy raw link",
        () =>
          copy(secure ? loader(location.origin + "/run/" + id) : raw(saved)),
      );
      $("#launch").onclick = () => launch(saved);
    },
  );
  const form = $("#modal form");
  form.elements.source.value = info.source;
  const access = form.elements.access;
  access.value = s && !s.secure ? "public" : "secure";
  access.onchange = () =>
    ($("#privacy").textContent =
      access.value === "secure"
        ? "Public loader, private source. Only for server code in an experience you manage. Install the server script after saving."
        : "Anyone with the link can read, copy or run this script.");
  access.onchange();
  $("#file").onchange = (e) =>
    act(null, async () => {
      const f = e.target.files[0];
      if (!f) return;
      if (f.size > 256000) throw Error("Choose a file up to 256 KB.");
      form.elements.source.value = await f.text();
    });
}
function launch(s) {
  if (!s.secure) return copy(loader(raw(s)));
  const text = loader(location.origin + "/run/" + s.id);
  show(
    "Share a secure launch",
    "<p>Anyone in your experience can use this loader. Only your account can read the stored source.</p><pre>" +
      esc(text) +
      "</pre><h3>Server setup · version " +
      s.revision +
      '</h3><p>Install the downloaded code as a Script in ServerScriptService and publish your experience. Replace the old installation after each edit. Remove it manually to revoke access. The code runs once per player per server session. Use the player parameter and only trusted server code.</p><button id="install" type="button">Download server script</button>',
    "Copy loadstring",
    () => copy(text),
  );
  $("#install").onclick = (e) =>
    act(e.target, async () => {
      if (s.connected) return connect(s);
      const result = await api(endpoint(s));
      if (result.revision !== s.revision)
        throw Error("Version changed. Reopen this script.");
      const code = `-- Run this Script in ServerScriptService. Only install your own reviewed server code.
local function onLaunch(player)
${result.source}
end

local storage=game:GetService("ReplicatedStorage")
local name="PCS_${s.id}_${s.revision}"
assert(not storage:FindFirstChild(name),"Duplicate installation")
local endpoint=Instance.new("RemoteFunction")
endpoint.Name=name
local used={}
game:GetService("Players").PlayerRemoving:Connect(function(player) used[player]=nil end)
endpoint.OnServerInvoke=function(player)
    if used[player] then return false end
    used[player]=true
    local ok,err=pcall(onLaunch,player)
    if not ok then warn(err) end
    return ok
end
endpoint.Parent=storage
`;
      const link = document.createElement("a");
      link.href = URL.createObjectURL(new Blob([code], { type: "text/plain" }));
      link.download = "PCS-" + s.id + ".server.luau";
      link.click();
      setTimeout(() => URL.revokeObjectURL(link.href), 1000);
    });
}
function tracking(s) {
  if (s.connected && s.secure) {
    selection = s.id;
    tab = "Control";
    render();
    return;
  }
  show(
    "Player analytics",
    "<p>Report a player when your server actually delivers the script. Keep the reporting key in server-only code. Inform players before collecting usage data.</p><p>We store a script-specific pseudonym and UTC date. Rotating the key starts a new player identity series.</p>" +
      (s.connected
        ? '<button type="button" id="disable">Stop reporting</button>'
        : ""),
    s.connected ? "Rotate key" : "Enable reporting",
    async () => {
      const { key } = await api(endpoint(s) + "/tracking", {});
      s.connected = 1;
      snippet(
        "Server integration",
        `local Http = game:GetService("HttpService")
local function reportUse(player)
    local response = Http:RequestAsync({
        Url = "${location.origin}/api/play/${s.id}",
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json",
            Authorization = "Bearer ${key}",
        },
        Body = Http:JSONEncode({userId = player.UserId}),
    })
    return response.Success
end
return reportUse`,
        "Store this module on the server. Call it with a Player on verified use. Enable HTTP requests and handle failures with pcall. The key is shown once.",
      );
    },
  );
  if ($("#disable"))
    $("#disable").onclick = (e) =>
      act(e.target, async () => {
        await api(endpoint(s) + "/disable", {});
        s.connected = 0;
        modal.close();
        note("Reporting stopped");
      });
}
function scripts() {
  header(
    me.scripts.length + " / 100 scripts",
    '<button id="new" class="primary ts-button">+ New script</button>',
  );
  ui.insertAdjacentHTML(
    "beforeend",
    '<input type="search" id="search" aria-label="Find scripts" placeholder="Find a script"><div id="list" class="ts-folio"></div>',
  );
  ui.querySelector("h1").className = "ts-title";
  $("#new").onclick = (e) => act(e.target, () => editor());
  const list = $("#list");
  function draw() {
    const entries = me.scripts.filter((s) =>
      s.title.toLowerCase().includes($("#search").value.toLowerCase()),
    );
    list.innerHTML =
      entries
        .map(
          (s) =>
            '<article data-id="' +
            s.id +
            '"><div><div class="row"><h3>' +
            esc(s.title) +
            '</h3><span class="badge">' +
            (s.secure ? "Secure" : "Public") +
            "</span></div><small>v" +
            s.revision +
            " · Updated " +
            new Date(s.updated * 1000).toLocaleString() +
            '</small></div><div class="actions"><button>Edit</button>' +
            (s.secure
              ? "<button>Control</button>"
              : '<a class="button" target="_blank" rel="noopener" href="' +
                raw(s) +
                '">Raw ↗</a><button>Copy link</button>') +
            '<button>Loadstring</button><button>Analytics</button><button class="danger">Delete</button></div></article>',
        )
        .join("") ||
      '<div class="panel empty"><h2>' +
        (me.scripts.length
          ? "No matching scripts"
          : "Your workspace is ready") +
        "</h2><p>" +
        (me.scripts.length
          ? "Try a different title."
          : "Create your first script or import a Luau file with New script.") +
        "</p></div>";
  }
  $("#search").oninput = draw;
  draw();
  list.onclick = (e) => {
    const b = e.target.closest("button");
    if (!b) return;
    const s = me.scripts.find((s) => s.id === b.closest("article").dataset.id);
    act(b, () =>
      ({
        Edit: () => editor(s),
        Control: () => {
          selection = s.id;
          tab = "Control";
          render();
        },
        "Copy link": () => copy(raw(s)),
        Loadstring: () => launch(s),
        Analytics: () => {
          selection = s.id;
          tab = "Analytics";
          render();
        },
        Delete: () =>
          show(
            "Delete script?",
            "<p>This permanently removes " +
              esc(s.title) +
              " and its analytics.</p>",
            "Delete",
            async () => {
              await api(endpoint(s) + "/delete", { revision: s.revision });
              modal.close();
              await refresh();
            },
          ),
      })[b.textContent](),
    );
  };
}
function selector() {
  return (
    '<select aria-label="Script" id="select"><option value="">All scripts</option>' +
    me.scripts
      .map(
        (s) =>
          '<option value="' +
          s.id +
          '" ' +
          (selection === s.id ? "selected" : "") +
          ">" +
          esc(s.title) +
          "</option>",
      )
      .join("") +
    "</select>"
  );
}
function picker() {
  $("#select").onchange = (e) => {
    selection = e.target.value;
    render();
  };
}
async function analytics() {
  const current = view;
  header("Daily usage in UTC", selector());
  picker();
  const s = me.scripts.find((s) => s.id === selection);
  ui.insertAdjacentHTML(
    "beforeend",
    '<div class="row"><select id="range" aria-label="Period"><option value="7">Last 7 days</option><option value="30">Last 30 days</option></select>' +
      (s ? '<button id="track">Player reporting</button>' : "") +
      '</div><div id="stats">Loading…</div>',
  );
  $("#range").value = days;
  $("#range").onchange = (e) => {
    days = +e.target.value;
    render();
  };
  if (s) $("#track").onclick = () => tracking(s);
  const data = await api("analytics?id=" + selection + "&days=" + days);
  if (view !== current) return;
  const rows = Array.from({ length: days }, (_, i) => {
    const date = new Date(Date.now() - (days - 1 - i) * 86400000)
      .toISOString()
      .slice(0, 10);
    return [
      date,
      ...data.slice(0, 3).map((set) => set.find((x) => x.day === date)?.n || 0),
    ];
  });
  const sum = (i) => rows.reduce((v, r) => v + r[i], 0);
  const labels = ["Requests", "Players", "New players"];
  const totals = [sum(1), data[3][0].n, sum(3)];
  const stats = $("#stats");
  stats.innerHTML =
    '<div class="metrics">' +
    labels
      .map(
        (n, i) => "<div><small>" + n + "</small><b>" + totals[i] + "</b></div>",
      )
      .join("") +
    '</div><div class="panel"><select id="metric" aria-label="Metric">' +
    labels
      .map((n, i) => '<option value="' + i + '">' + n + "</option>")
      .join("") +
    '</select><div id="plot"></div><details><summary>Daily breakdown</summary><table><thead><tr><th>Date</th><th>Reads</th><th>Players</th><th>New</th></tr></thead><tbody>' +
    rows
      .slice()
      .reverse()
      .map(
        (r) => "<tr>" + r.map((v) => "<td>" + v + "</td>").join("") + "</tr>",
      )
      .join("") +
    '</tbody></table></details></div><p class="fine">Requests count raw and loader downloads, including your own. Players require server reporting. ' +
    (s
      ? "Use Player reporting to connect your game."
      : "Choose a script to connect it. A player using two scripts counts once for each script.") +
    "</p>";
  function chart() {
    const values = rows.map((r) => r[metric + 1]),
      max = Math.max(1, ...values);
    const step = 660 / days;
    $("#plot").innerHTML =
      '<svg class="chart" viewBox="0 0 720 226" role="img" aria-label="Daily ' +
      labels[metric] +
      '"><g font-size="15" fill="#aaa">' +
      [0, 1]
        .map(
          (i) =>
            '<path stroke="#444" d="M45 ' +
            (184 - 155 * i) +
            'H709"/><text x="0" y="' +
            (189 - 155 * i) +
            '">' +
            i * max +
            "</text>",
        )
        .join("") +
      rows
        .map(([d], i) => {
          const x = 45 + step * i,
            h = (values[i] * 155) / max;
          return (
            '<rect fill="currentColor" rx="4" x="' +
            (x + step * 0.15) +
            '" y="' +
            (184 - h) +
            '" width="' +
            step * 0.7 +
            '" height="' +
            h +
            '"><title>' +
            d +
            " · " +
            values[i] +
            "</title></rect>" +
            (i % Math.ceil(days / 7) === 0
              ? '<text x="' + x + '" y="213">' + d.slice(5) + "</text>"
              : "")
          );
        })
        .join("") +
      (!values.some(Boolean)
        ? '<text x="380" y="106" text-anchor="middle">No activity in this period</text>'
        : "") +
      "</g></svg>";
  }
  $("#metric").value = metric;
  $("#metric").onchange = (e) => {
    metric = +e.target.value;
    chart();
  };
  chart();
}
function settings() {
  header("Your account and editor");
  ui.insertAdjacentHTML(
    "beforeend",
    '<div class="panel"><h3>' +
      esc(me.name) +
      "</h3><p>" +
      esc(me.email || "No email provided") +
      '</p></div><div class="panel"><h3>Workspace theme</h3><div class="themes">' +
      themes
        .map(
          ([n, c], i) =>
            '<button data-theme="' +
            i +
            '"><i style="background:' +
            c +
            '"></i>' +
            n +
            "</button>",
        )
        .join("") +
      '</div><label>Editor font size<select id="size">' +
      [13, 15, 17, 19]
        .map((x) => '<option value="' + x + '">' + x + " px</option>")
        .join("") +
      '</select></label><label>Long lines<select id="wrap"><option value="off">Scroll horizontally</option><option value="on">Wrap text</option></select></label><button class="primary" id="save">Save settings</button></div>',
  );
  if (me.admin) {
    ui.querySelector("header").insertAdjacentHTML(
      "afterend",
      '<div class="panel"><div class="row"><h3>Service overview</h3><span class="badge">Administrator</span></div><div class="metrics">' +
        Object.entries(me.admin)
          .map(
            ([label, n]) =>
              "<div><small>" + label + "</small><b>" + n + "</b></div>",
          )
          .join("") +
        "</div></div>",
    );
  }
  const account = ui.querySelector(".panel h3:not(.row h3)");
  const change = document.createElement("button");
  change.textContent = "Change password";
  change.onclick = changePassword;
  account.parentElement.append(change);
  let draft = me.settings.theme;
  function choose(i) {
    draft = i;
    $$("[data-theme]").forEach((b) =>
      b.setAttribute("aria-pressed", +b.dataset.theme === i),
    );
    document.documentElement.style.setProperty("--a", themes[i][1]);
  }
  $$("[data-theme]").forEach(
    (b) => (b.onclick = () => choose(+b.dataset.theme)),
  );
  choose(draft);
  $("#size").value = me.settings.size;
  $("#wrap").value = me.settings.wrap ? "on" : "off";
  $("#save").onclick = (e) =>
    act(e.target, async () => {
      const values = {
        theme: draft,
        size: +$("#size").value,
        wrap: $("#wrap").value === "on",
      };
      await api("settings", values);
      me.settings = values;
      apply();
      note("Settings saved");
    });
}
function render() {
  clearInterval(controlTimer);
  view++;
  apply();
  window.scrollTo(0, 0);
  $$("nav button").forEach((b) =>
    b.classList.toggle("active", b.textContent === tab),
  );
  if (tab === "Scripts") scripts();
  else if (tab === "Settings") settings();
  else if (tab === "Analytics") act(null, analytics);
  else if (tab === "Statistics") act(null, siteReport);
  else act(null, control);
}
let controlTimer;
function home() {
  const landing = $("#landing");
  if (me) return;
  const path = location.hash;
  const sign = ["#register", "#login"].includes(path);
  landing.hidden = sign;
  $("#account").hidden = !sign;
  if (sign && register !== (path === "#register")) $("#switch").click();
}
window.addEventListener("hashchange", home);
async function siteReport() {
  const current = view;
  header(
    "Site-wide activity · UTC",
    '<button id="reloadStats">Refresh</button>',
  );
  $("#reloadStats").onclick = render;
  const { stats, trend } = await api("stats");
  if (view !== current) return;
  const peak = Math.max(1, ...trend.map((r) => r.opens));
  ui.insertAdjacentHTML(
    "beforeend",
    '<div class="metrics">' +
      Object.entries(stats)
        .map(
          ([k, v]) =>
            "<div><small>" +
            k.replace(/([a-z])([A-Z])/g, "$1 $2") +
            "</small><b>" +
            v +
            "</b></div>",
        )
        .join("") +
      '</div><section class="panel"><h2>Last 14 days</h2><p>Page opens include reloads. Player counts are unique per script each day.</p><table><thead><tr><th>Date</th><th>Page opens</th><th>Requests</th><th>Players</th></tr></thead><tbody>' +
      trend
        .map(
          (r) =>
            "<tr><td>" +
            r.day.slice(5) +
            '</td><td><span class="meter" style="--pct:' +
            (100 * r.opens) / peak +
            '%">' +
            r.opens +
            "</span></td><td>" +
            r.hits +
            "</td><td>" +
            r.players +
            "</td></tr>",
        )
        .join("") +
      "</tbody></table></section>",
  );
}
function saveFile(filename, body) {
  const link = document.createElement("a");
  link.href = URL.createObjectURL(new Blob([body], { type: "text/plain" }));
  link.download = filename;
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 1000);
}
function connect(s) {
  show(
    "Connect your game",
    "<p>Only install this in an experience you operate. Enable HTTP requests and disclose that player IDs, usernames and server locations are sent for moderation. Active records expire within two days. Bans persist until lifted.</p><p>" +
      (s.secure
        ? "Replace your previous server installation. Each launch checks access before calling your private code."
        : "Install as a ModuleScript called PCSControl in ServerScriptService. Call the module from a server script when delivering access. A public raw link cannot enforce a ban.") +
      "</p>" +
      (s.connected
        ? '<p class="danger">This replaces the current reporting key. Republish every connected server.</p>'
        : ""),
    s.connected ? "Replace and download" : "Connect and download",
    async () => {
      const data = await api(endpoint(s));
      if (data.revision !== s.revision)
        throw Error("Refresh before connecting.");
      const { key } = await api(endpoint(s) + "/tracking", {});
      const code = `-- Server only. Keep the reporting key out of replicated objects.
local Players=game:GetService("Players")
local Http=game:GetService("HttpService")
local active={}
local function report(list)
 local entries={}
 for _,p in ipairs(list) do
  table.insert(entries,{id=tostring(p.UserId),name=p.Name})
 end
 local response=Http:RequestAsync({
   Url="${location.origin}/api/play/${s.id}",Method="POST",
   Headers={["Content-Type"]="application/json",Authorization="Bearer ${key}"},
   Body=Http:JSONEncode({job=game.JobId,place=tostring(game.PlaceId),players=entries})
 })
 assert(response.Success,"Reporting failed")
 local remove=Http:JSONDecode(response.Body).remove
 for _,entry in ipairs(remove) do
  local p=Players:GetPlayerByUserId(tonumber(entry.player))
  if p and table.find(list,p) then
   active[p]=nil
   p:Kick(entry.banned==1 and "Access revoked by the experience administrator." or "Disconnected by the experience administrator.")
  end
 end
 return #remove==0
end
Players.PlayerRemoving:Connect(function(p) active[p]=nil end)
task.spawn(function()
 while task.wait(15) do
  local batch={}
  for p,ready in pairs(active) do
   if ready and p.Parent==Players then table.insert(batch,p) end
   if #batch==100 then pcall(report,batch) batch={} end
  end
  if #batch>0 then pcall(report,batch) end
 end
end)
local function admit(p)
 if active[p]~=nil or p.Parent~=Players then return false end
 active[p]=false
 local ok,allowed=pcall(report,{p})
 if not ok or not allowed or p.Parent~=Players then
  task.delay(10,function() if active[p]==false then active[p]=nil end end)
  return false
 end
 active[p]=true
 return true
end
`;
      const server = s.secure
        ? `local function launch(player)
${data.source}
end
local storage=game:GetService("ReplicatedStorage")
local remote=Instance.new("RemoteFunction")
remote.Name="PCS_${s.id}_${s.revision}"
assert(not storage:FindFirstChild(remote.Name),"Remove the old installation")
remote.OnServerInvoke=function(player)
 if not admit(player) then return false end
 local ok,why=pcall(launch,player)
 if not ok then warn(why) end
 return ok
end
remote.Parent=storage`
        : "return admit";
      saveFile(s.secure ? "PCS.server.luau" : "PCSControl.luau", code + server);
      s.connected = 1;
      show(
        "Install the download",
        "<p>" +
          (s.secure
            ? "Place the downloaded Script in ServerScriptService. Remove earlier versions."
            : "Add the downloaded ModuleScript to ServerScriptService as PCSControl. Call this from your server before granting access.</p><pre>local admit = require(game.ServerScriptService.PCSControl)\nif not admit(player) then return end</pre><p>") +
          " Publish the experience and test on a live server. Control updates every 15 seconds.</p>",
      );
      render();
    },
  );
}
async function control() {
  const current = view;
  if (!selection) selection = me.scripts[0]?.id || "";
  header("Moderate connected servers", selector());
  $("#select").options[0].remove();
  picker();
  const s = me.scripts.find((x) => x.id === selection);
  if (!s) {
    ui.insertAdjacentHTML(
      "beforeend",
      '<div class="panel empty">Create a script before connecting a game.</div>',
    );
    return;
  }
  ui.insertAdjacentHTML(
    "beforeend",
    '<div class="row"><button id="connect" class="primary">Server setup</button><button id="sync">Refresh</button><small id="syncTime"></small></div><p class="fine">Only players checked by your game server appear here. Kick disconnects the current session. Ban blocks future launches through this integration.</p><section class="panel"><h2>Live players</h2><div id="online"></div></section><section class="panel"><h2>Banned players</h2><div id="blocked"></div></section>',
  );
  $("#connect").onclick = () => connect(s);
  let busy = false;
  async function sync() {
    if (view !== current || busy) return;
    busy = true;
    try {
      const { rows, now } = await api(endpoint(s) + "/control");
      if (view !== current) return;
      for (const [sel, banned] of [
        ["#online", 0],
        ["#blocked", 1],
      ]) {
        const target = $(sel);
        target.innerHTML =
          rows
            .filter((r) => r.banned === banned)
            .map(
              (r) =>
                "<article><div><h3>" +
                esc(r.name) +
                "</h3><small>" +
                r.player +
                '</small></div><div class="actions">' +
                (banned
                  ? '<button data-cmd="unban">Unban</button>'
                  : '<a class="button" href="https://www.roblox.com/games/start?placeId=' +
                    r.place +
                    "&amp;gameInstanceId=" +
                    r.job +
                    '">Join ↗</a><button data-cmd="kick" ' +
                    (r.kick > now ? "disabled>Queued" : ">Kick") +
                    '</button><button class="danger" data-cmd="ban">Ban</button>') +
                "</div></article>",
            )
            .join("") ||
          "<p>" +
            (banned ? "No active bans." : "No recent game reports.") +
            "</p>";
        const people = rows.filter((r) => r.banned === banned);
        target.querySelectorAll("article").forEach((el, i) => {
          const r = people[i];
          el.querySelectorAll("button").forEach(
            (b) =>
              (b.onclick = () =>
                show(
                  b.textContent + " " + r.name + "?",
                  "<p>This applies to " +
                    esc(s.title) +
                    " in connected game servers.</p>",
                  b.textContent,
                  async () => {
                    await api(endpoint(s) + "/control", {
                      action: b.dataset.cmd,
                      player: r.player,
                      job: r.job,
                    });
                    modal.close();
                    await sync();
                  },
                )),
          );
        });
      }
      $("#syncTime").textContent = "Updated " + new Date().toLocaleTimeString();
    } finally {
      busy = false;
    }
  }
  $("#sync").onclick = (e) => act(e.target, sync);
  controlTimer = setInterval(() => {
    if (!document.hidden && !modal.open) act(null, sync);
  }, 15000);
  await sync();
}
window.addEventListener("pageshow", (e) => {
  if (e.persisted) location.reload();
});
home();
refresh().catch((e) => {
  if (e.message !== "Sign in to continue.") error(e);
});
