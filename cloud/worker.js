import {launcher} from "./launcher.js";
import { Buffer } from "node:buffer";
function strong(name, password) {
  if (typeof password !== "string" || password.length > 160)
    fail("Invalid password");
  if (
    password.length < 15 ||
    !/[a-z]/.test(password) ||
    !/[A-Z]/.test(password) ||
    !/[0-9]/.test(password) ||
    !/[\W_]/.test(password) ||
    password.toLowerCase().includes(name.toLowerCase())
  )
    fail(
      "Use 15–160 characters with upper and lower case, a number and a symbol. Leave out your username.",
    );
}
import {
  pbkdf2Sync,
  randomBytes,
  createHash,
  timingSafeEqual,
  createHmac,
} from "node:crypto";
const token = () => randomBytes(32).toString("hex");
const digest = (s) => createHash("sha256").update(s).digest("hex");
const derive = (password, salt) =>
  pbkdf2Sync(
    password,
    salt,
    salt.startsWith("v2:") ? 100000 : 600000,
    32,
    "sha256",
  );
const json = (value, headers = {}) => Response.json(value, { headers });
const fail = (msg, status = 400) => {
  throw new Response(msg, { status });
};
const cookie = (s, age) => ({
  "Set-Cookie":
    "__Host-pcs=" +
    s +
    "; Secure; HttpOnly; SameSite=Lax; Path=/; Max-Age=" +
    age,
});
async function body(req) {
  if (!req.headers.get("content-type")?.startsWith("application/json"))
    fail("JSON required", 415);
  const reader = req.body?.getReader();
  if (!reader) fail("Body required");
  const decoder = new TextDecoder();
  let text = "",
    length = 0;
  while (true) {
    const { done, value } = await reader.read();
    if (done) break;
    length += value.byteLength;
    if (length > 530000) fail("Request exceeds 530 KB", 413);
    text += decoder.decode(value, { stream: true });
  }
  try {
    const b = JSON.parse(text + decoder.decode());
    if (b && typeof b === "object" && !Array.isArray(b)) return b;
  } catch {}
  fail("Invalid request");
}
async function route(req, env) {
  const u = new URL(req.url),
    p = u.pathname,
    m = req.method;
  if (!/^\/(api|raw|run)\//.test(p)) return env.ASSETS.fetch(req);
  const q = (sql, ...args) => env.DB.prepare(sql).bind(...args);
  const now = Math.floor(Date.now() / 1000),
    day = new Date().toISOString().slice(0, 10);
  const post = m === "POST";
  if (!post && m !== "GET") fail("Method unavailable", 405);
  const ip = req.headers.get("CF-Connecting-IP") || "local";
  async function limit(id, max, seconds) {
    const slot = Math.floor(now / seconds);
    const x = await q(
      "INSERT INTO limits VALUES(?,1,?) ON CONFLICT(bucket) DO UPDATE SET count=count+1 RETURNING count",
      digest(id + ":" + slot),
      now + seconds,
    ).first();
    if (x.count > max) fail("Too many requests. Try again later.", 429);
  }
  const session = digest(
    req.headers
      .get("cookie")
      ?.match(/(?:^|; *)__Host-pcs=([a-f0-9]{64})(?:;|$)/)?.[1] || "",
  );
  const identity = () =>
    q(
      "SELECT u.id,u.name,u.email,u.settings,a.reset FROM users u LEFT JOIN admins a ON a.uid=u.id JOIN sessions s ON u.id=s.uid WHERE s.token=? AND s.expires>?",
      session,
      now,
    ).first();
  const raw = p.match(/^\/(raw|run)\/([a-f0-9-]+)$/);
  if (raw && !post) {
    const id = raw[2],
      launch = raw[1] === "run";
    const s = await q(
      "SELECT uid,secure,revision FROM scripts WHERE id=?",
      id,
    ).first();
    if (!s) fail("Script not found", 404);
    if (launch && s.secure===1) fail("Private script. Owner must enable client delivery.",403);
    if (!launch && s.secure) fail("Secure raw access is disabled.", 403);
    if (
      launch &&
      (req.headers.has("Sec-Fetch-Mode") ||
        req.headers.get("Accept")?.includes("text/html"))
    )
      fail("Browser access is disabled. Start from the game.", 403);
    const ticket=token()
    if(launch){
      await limit("issue"+ip,50,60)
      await q("INSERT INTO tickets VALUES(?,?,?,?)",digest(ticket),id,s.revision,now+180).run()
    }
    const v=launch?{source:launcher(u.origin,id,s.revision,ticket)}
      : await q(
          "SELECT source FROM scripts WHERE id=? AND revision=?",
          id,
          s.revision,
        ).first();
    if (!v) fail("Version changed. Reload the page.", 409);
    await q(
      "INSERT INTO traffic VALUES(?,?,1) ON CONFLICT(sid,day) DO UPDATE SET hits=hits+1",
      id,
      day,
    ).run();
    return new Response(v.source, {
      headers: { "Content-Type": "text/plain; charset=utf-8" },
    });
  }
  const lease=p.match(/^\/api\/session\/([a-f0-9-]+)$/)
  if(post&&lease){
    const sid=lease[1],b=await body(req),player=b.player
    if(typeof player!=="string"||!/^\d{1,19}$/.test(player))fail("Invalid ID")
    if(typeof b.session==="string"){
      const session=digest(b.session)
      const existing=await q("SELECT l.job,r.kick,r.banned FROM leases l JOIN scripts s ON s.id=l.sid AND s.revision=l.revision JOIN roster r ON r.sid=l.sid AND r.player=l.player AND r.job=l.job WHERE l.sid=? AND l.player=? AND l.session=? AND l.expires>?",sid,player,session,now).first()
      if(!existing)return json({allowed:false})
      const allowed=!existing.banned&&existing.kick<=now
      await env.DB.batch([
        q("UPDATE leases SET expires=? WHERE sid=? AND player=? AND session=?",allowed?now+50:0,sid,player,session),
        q("UPDATE roster SET seen=? WHERE sid=? AND player=? AND job=?",allowed?now:0,sid,player,existing.job)
      ])
      return json({allowed})
    }
    await limit("launch"+ip,40,60)
    if(typeof b.ticket!=="string"||typeof b.name!=="string"||!/^\w{1,32}$/.test(b.name)||!/^\d{1,19}$/.test(b.place)||typeof b.job!=="string"||!/^[-a-f0-9]{32,40}$/i.test(b.job))fail("Invalid launch")
    const grant=await q("DELETE FROM tickets WHERE sid=? AND token=? AND expires>? RETURNING revision",sid,digest(b.ticket),now).first()
    if(!grant)fail("Launch expired",403)
    const source=await q("SELECT source FROM scripts WHERE id=? AND revision=? AND secure IN (0,2)",sid,grant.revision).first()
    if(!source)fail("Unavailable",403)
    const r=await q("INSERT INTO roster(sid,player,name,job,place,seen) VALUES(?,?,?,?,?,?) ON CONFLICT(sid,player) DO UPDATE SET name=excluded.name,job=excluded.job,place=excluded.place,seen=excluded.seen,kick=0 WHERE banned=0 AND kick<=? RETURNING player",sid,player,b.name,b.job,String(b.place),now,now).first()
    if(!r)fail("Blocked",403)
    const session=token()
    await env.DB.batch([
     q("INSERT OR REPLACE INTO leases VALUES(?,?,?,?,?,?)",sid,player,digest(session),b.job,grant.revision,now+50),
     q("INSERT OR IGNORE INTO players VALUES(?,?,?)",sid,day,digest(sid+":"+player))
    ])
    return json({source:source.source,session})
  }
  const event = p.match(/^\/api\/play\/([a-f0-9-]+)$/);
  if (post && event) {
    const key = req.headers
      .get("authorization")
      ?.match(/^Bearer ([a-f0-9]{64})$/)?.[1];
    if (
      !key ||
      !(await q(
        "SELECT 1 FROM scripts WHERE id=? AND tracking=?",
        event[1],
        digest(key),
      ).first())
    )
      fail("Invalid reporting key", 403);
    const b = await body(req);
    if (Array.isArray(b.players)) {
      const sid = event[1],
        place = String(b.place),
        job = b.job;
      if (
        !/^[1-9]\d{0,18}$/.test(place) ||
        typeof job !== "string" ||
        !/^[-a-f0-9]{32,40}$/i.test(job) ||
        b.players.length > 100
      )
        fail("Invalid server");
      const roster = b.players.map((item) => {
        if (
          !item ||
          !/^[1-9]\d{0,18}$/.test(String(item.id)) ||
          typeof item.name !== "string" ||
          !/^\w{1,32}$/.test(item.name)
        )
          fail("Invalid player");
        return {
          id: String(item.id),
          name: item.name,
          hash: createHmac("sha256", key).update(String(item.id)).digest("hex"),
        };
      });
      const list = JSON.stringify(roster);
      const results = await env.DB.batch([
        q(
          "INSERT INTO roster(sid,player,name,job,place,seen) SELECT ?,json_extract(value,'$.id'),json_extract(value,'$.name'),?,?,? FROM json_each(?) WHERE true ON CONFLICT(sid,player) DO UPDATE SET seen=excluded.seen,job=excluded.job,name=excluded.name,place=excluded.place,kick=CASE WHEN roster.job=excluded.job THEN roster.kick ELSE 0 END",
          sid,
          job,
          place,
          now,
          list,
        ),
        q(
          "INSERT OR IGNORE INTO players SELECT ?,?,json_extract(value,'$.hash') FROM json_each(?) WHERE json_extract(value,'$.id') NOT IN (SELECT player FROM roster WHERE sid=? AND banned=1)",
          sid,
          day,
          list,
          sid,
        ),
        q(
          "SELECT player,banned FROM roster WHERE sid=? AND job=? AND (banned=1 OR kick>?) AND player IN (SELECT json_extract(value,'$.id') FROM json_each(?))",
          sid,
          job,
          now,
          list,
        ),
      ]);
      return json({ remove: results[2].results });
    }
    if (!/^[1-9]\d{0,18}$/.test(String(b.userId))) fail("Invalid player ID");
    const player = createHmac("sha256", key)
      .update(String(b.userId))
      .digest("hex");
    await q(
      "INSERT OR IGNORE INTO players VALUES(?,?,?)",
      event[1],
      day,
      player,
    ).run();
    return json({ ok: true });
  }
  if (
    post &&
    (req.headers.get("Origin") !== u.origin || req.headers.get("X-PCS") !== "1")
  )
    fail("Origin denied", 403);
  if (post && (p === "/api/register" || p === "/api/login")) {
    await limit("auth" + ip, 24, 600);
    const { name, password, email } = await body(req);
    if (typeof name !== "string" || !/^\w{3,24}$/.test(name))
      fail("Use 3–24 letters A–Z, digits or underscores.");
    if (typeof password !== "string" || password.length > 160)
      fail("Invalid password");
    let id;
    if (p.endsWith("register")) {
      if (name.toLowerCase() === "admin") fail("Reserved username", 409);
      strong(name, password);
      if (
        email &&
        (typeof email !== "string" ||
          email.length > 254 ||
          !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email))
      )
        fail("Invalid email");
      const salt = "v2:" + token();
      id = crypto.randomUUID();
      const res = await q(
        "INSERT OR IGNORE INTO users(id,name,email,salt,hash) VALUES(?,?,?,?,?)",
        id,
        name,
        email || null,
        salt,
        derive(password, salt).toString("hex"),
      ).run();
      if (!res.meta.changes) fail("Username already taken.", 409);
    } else {
      await limit("user" + name.toLowerCase(), 12, 300);
      const user = await q("SELECT * FROM users WHERE name=?", name).first();
      const check = derive(password, user?.salt || "v2:" + token());
      if (!user || !timingSafeEqual(check, Buffer.from(user.hash, "hex")))
        fail("Incorrect username or password.", 401);
      id = user.id;
    }
    const s = token(),
      life = 604800;
    await env.DB.batch([
      q("DELETE FROM sessions WHERE token=?", session),
      q("INSERT INTO sessions VALUES(?,?,?)", digest(s), id, now + life),
    ]);
    return json({ ok: true }, cookie(s, life));
  }
  const user = await identity();
  if (!user) fail("Sign in to continue.", 401);
  const uid = user.id;
  if (p === "/api/logout" && post) {
    await q("DELETE FROM sessions WHERE token=?", session).run();
    return json({}, cookie("", 0));
  }
  if (p === "/api/password" && post) {
    await limit("password" + uid, 6, 300);
    const { password, current } = await body(req);
    strong(user.name, password);
    const old = await q("SELECT hash,salt FROM users WHERE id=?", uid).first();
    if (
      typeof current !== "string" ||
      current.length > 160 ||
      !timingSafeEqual(derive(current, old.salt), Buffer.from(old.hash, "hex"))
    )
      fail("Incorrect current password", 403);
    if (current === password) fail("Choose a different password");
    const salt = "v2:" + token();
    const changed = await env.DB.batch([
      q(
        "UPDATE users SET hash=?,salt=? WHERE id=? AND hash=?",
        derive(password, salt).toString("hex"),
        salt,
        uid,
        old.hash,
      ),
      q(
        "UPDATE admins SET reset=0 WHERE uid=? AND EXISTS(SELECT 1 FROM users WHERE id=? AND salt=?)",
        uid,
        uid,
        salt,
      ),
      q("DELETE FROM sessions WHERE uid=?", uid),
    ]);
    if (!changed[0].meta.changes) fail("Sign in again", 409);
    return json({}, cookie("", 0));
  }
  if (user.reset === 1) {
    if (p === "/api/stats" && !post) {
      if (user.reset !== 0) fail("Administrator access required", 403);
      const [stats, trend] = await env.DB.batch([
        q(
          "SELECT (SELECT count(*) FROM users) AS Accounts,(SELECT count(*) FROM scripts) AS Scripts,(SELECT count(*) FROM scripts WHERE secure>0) AS Secure,(SELECT count(DISTINCT uid) FROM sessions WHERE expires>?) AS SignedIn,(SELECT count(*) FROM roster WHERE seen>? AND banned=0) AS LiveSessions,(SELECT coalesce(sum(hits),0) FROM traffic) AS Requests",
          now,
          now - 50,
        ),
        q(
          "WITH RECURSIVE d(day) AS (SELECT date('now','-13 days') UNION ALL SELECT date(day,'+1 day') FROM d WHERE day<date('now')) SELECT day,coalesce((SELECT opens FROM visits v WHERE v.day=d.day),0) AS opens,coalesce((SELECT sum(hits) FROM traffic t WHERE t.day=d.day),0) AS hits,(SELECT count(*) FROM players p WHERE p.day=d.day) AS players FROM d ORDER BY day DESC",
        ),
      ]);
      return json({ stats: stats.results[0], trend: trend.results });
    }
    if (p === "/api/me" && !post) return json({ reset: true, name: user.name });
    fail("Change temporary password first", 403);
  }
  if (p === "/api/stats" && !post) {
    if (user.reset !== 0) fail("Administrator access required", 403);
    const [stats, trend] = await env.DB.batch([
      q(
        "SELECT (SELECT count(*) FROM users) AS Accounts,(SELECT count(*) FROM scripts) AS Scripts,(SELECT count(*) FROM scripts WHERE secure>0) AS Secure,(SELECT count(DISTINCT uid) FROM sessions WHERE expires>?) AS SignedIn,(SELECT count(*) FROM roster WHERE seen>? AND banned=0) AS LiveSessions,(SELECT coalesce(sum(hits),0) FROM traffic) AS Requests",
        now,
        now - 50,
      ),
      q(
        "WITH RECURSIVE d(day) AS (SELECT date('now','-13 days') UNION ALL SELECT date(day,'+1 day') FROM d WHERE day<date('now')) SELECT day,coalesce((SELECT opens FROM visits v WHERE v.day=d.day),0) AS opens,coalesce((SELECT sum(hits) FROM traffic t WHERE t.day=d.day),0) AS hits,(SELECT count(*) FROM players p WHERE p.day=d.day) AS players FROM d ORDER BY day DESC",
      ),
    ]);
    return json({ stats: stats.results[0], trend: trend.results });
  }
  if (p === "/api/me" && !post) {
    const { results: scripts } = await q(
      "SELECT id,title,secure,created,updated,revision,tracking IS NOT NULL AS connected FROM scripts WHERE uid=? ORDER BY updated DESC",
      uid,
    ).all();
    return json({
      admin:
        user.reset === 0
          ? await q(
              "SELECT (SELECT count(*) FROM users) accounts,(SELECT count(*) FROM scripts) scripts,(SELECT coalesce(sum(hits),0) FROM traffic) reads",
            ).first()
          : null,
      name: user.name,
      email: user.email,
      settings: JSON.parse(user.settings),
      scripts,
    });
  }
  if (p === "/api/settings" && post) {
    const { theme, size, wrap } = await body(req);
    if (
      !Number.isInteger(theme) ||
      theme < 0 ||
      theme > 5 ||
      ![13, 15, 17, 19].includes(size) ||
      typeof wrap !== "boolean"
    )
      fail("Invalid settings");
    await q(
      "UPDATE users SET settings=? WHERE id=?",
      JSON.stringify({ theme, size, wrap }),
      uid,
    ).run();
    return json({});
  }
  if (p === "/api/analytics" && !post) {
    const sid = u.searchParams.get("id") || "",
      days = Number(u.searchParams.get("days")) === 7 ? 7 : 30;
    const start = new Date(Date.now() - (days - 1) * 86400000)
      .toISOString()
      .slice(0, 10);
    const base =
      " JOIN scripts s ON s.id=t.sid WHERE s.uid=? AND (?='' OR s.id=?) ";
    const args = [uid, sid, sid];
    const rows = await env.DB.batch([
      q(
        "SELECT day,sum(hits) AS n FROM traffic t" +
          base +
          "AND day>=? GROUP BY day",
        ...args,
        start,
      ),
      q(
        "SELECT day,count(*) AS n FROM players t" +
          base +
          "AND day>=? GROUP BY day",
        ...args,
        start,
      ),
      q(
        "SELECT first AS day,count(*) AS n FROM (SELECT min(day) AS first FROM players t" +
          base +
          "GROUP BY t.sid,player) WHERE first>=? GROUP BY first",
        ...args,
        start,
      ),
      q(
        "SELECT count(*) AS n FROM (SELECT DISTINCT t.sid,player FROM players t" +
          base +
          "AND day>=?)",
        ...args,
        start,
      ),
    ]);
    return json(rows.map((x) => x.results));
  }
  const match = p.match(
    /^\/api\/scripts(?:\/([a-f0-9-]+)(?:\/(delete|tracking|disable|control))?)?$/,
  );
  if (!match) fail("Not found", 404);
  const [, id, action] = match;
  const script =
    id &&
    (await q("SELECT * FROM scripts WHERE id=? AND uid=?", id, uid).first());
  if (id && !script) fail("Script not found", 404);
  if (action === "control") {
    if (!post) {
      const rows = await q(
        "SELECT player,name,job,place,seen,banned,kick FROM roster WHERE sid=? AND (seen>? OR banned=1) ORDER BY banned,seen DESC",
        id,
        now - 50,
      ).all();
      return json({ rows: rows.results, now });
    }
    await limit("moderate" + uid, 60, 60);
    const b = await body(req);
    if (
      !["kick", "ban", "unban"].includes(b.action) ||
      !/^\d{1,19}$/.test(b.player) ||
      typeof b.job !== "string"
    )
      fail("Invalid action");
    const r = await q(
      "UPDATE roster SET kick=?,banned=?,seen=CASE WHEN ?='unban' THEN 0 ELSE seen END WHERE sid=? AND player=? AND job=? AND ((?='unban' AND banned=1) OR (?!='unban' AND banned=0 AND seen>?))",
      b.action === "kick" ? now + 45 : 0,
      +(b.action === "ban"),
      b.action,
      id,
      b.player,
      b.job,
      b.action,
      b.action,
      now - 50,
    ).run();
    if (!r.meta.changes) fail("Session changed. Refresh first.", 409);
    return json({ ok: true });
  }
  if (!post && script)
    return json({ source: script.source, revision: script.revision });
  if (!post) fail("Invalid request");
  await limit("edit" + uid, 90, 60);
  if (action === "tracking" || action === "disable") {
    const key = action === "tracking" ? token() : null;
    await q(
      "UPDATE scripts SET tracking=? WHERE id=? AND uid=?",
      key && digest(key),
      id,
      uid,
    ).run();
    return json({ key });
  }
  const b = await body(req);
  if (action === "delete") {
    const r = await q(
      "DELETE FROM scripts WHERE id=? AND uid=? AND revision=?",
      id,
      uid,
      b.revision || 0,
    ).run();
    if (!r.meta.changes) fail("Version changed. Refresh first.", 409);
    return json({});
  }
  if (
    typeof b.title !== "string" ||
    !b.title.trim() ||
    b.title.length > 80 ||
    typeof b.source !== "string" ||
    !b.source.trim() ||
    new TextEncoder().encode(b.source).length > 256000 ||
    typeof b.secure !== "boolean"
  )
    fail("Enter a title and up to 256 KB of source.");
  const sid = id || crypto.randomUUID();
  const values = [b.title.trim(), b.source, b.secure && b.clientDelivery===true?2:+b.secure];
  if (id) {
    const result = await q(
      "UPDATE scripts SET title=?,source=?,secure=?,updated=?,revision=revision+1 WHERE id=? AND uid=? AND revision=?",
      ...values,
      now,
      id,
      uid,
      b.revision || 0,
    ).run();
    if (!result.meta.changes)
      fail("Another edit was saved. Reopen this script before saving.", 409);
  } else {
    const result = await q(
      "INSERT INTO scripts(id,uid,title,source,secure,created,updated) SELECT ?,?,?,?,?,?,? WHERE (SELECT count(*) FROM scripts WHERE uid=?)<100",
      sid,
      uid,
      ...values,
      now,
      now,
      uid,
    ).run();
    if (!result.meta.changes)
      fail("Workspace limit reached (100 scripts).", 409);
  }
  return json({ id: sid });
}
export default {
  async fetch(req, env, ctx) {
    if (
      req.method === "GET" &&
      ["/", "/index.html"].includes(new URL(req.url).pathname)
    )
      ctx.waitUntil(
        env.DB.prepare(
          "INSERT INTO visits VALUES(date('now'),1) ON CONFLICT(day) DO UPDATE SET opens=opens+1",
        ).run(),
      );
    let response;
    try {
      response = await route(req, env);
    } catch (e) {
      if (!(e instanceof Response)) {
        const cause = String(e.message);
        return new Response(
          cause.includes("D1")
            ? "Storage unavailable"
            : /iteration|pbkdf/i.test(cause)
              ? "Password derivation unavailable"
              : "Runtime unavailable: " + e.name,
          { status: 500 },
        );
      }
      response =
        e instanceof Response
          ? e
          : new Response("Request failed. Please retry.", { status: 500 });
    }
    const r = new Response(response.body, response);
    const h = r.headers;
    h.set("X-Content-Type-Options", "nosniff");
    h.set("Referrer-Policy", "no-referrer");
    h.set("Cache-Control", "private, no-store");
    h.set(
      "Content-Security-Policy",
      "default-src 'none'; script-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self'; connect-src 'self'; font-src 'self' data:; frame-ancestors 'none'; base-uri 'none'; form-action 'self'",
    );
    return r;
  },
  async scheduled(_, env) {
    await env.DB.prepare(
      "DELETE FROM roster WHERE banned=0 AND seen<unixepoch()-86400",
    ).run();
    await env.DB.batch(
      ["limits", "tickets", "leases", "sessions"].map((t) =>
        env.DB.prepare("DELETE FROM " + t + " WHERE expires<=unixepoch()"),
      ),
    );
  },
};
