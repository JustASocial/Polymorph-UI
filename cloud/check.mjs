import assert from "node:assert/strict";
import { randomUUID } from "node:crypto";
const origin = "http://127.0.0.1:5188";
let cookie = "";
async function call(path, b, expected = 200, key) {
  const r = await fetch(origin + path, {
    method: b ? "POST" : "GET",
    headers: {
      origin,
      "X-PCS": "1",
      "Content-Type": "application/json",
      cookie,
      ...(key && { authorization: "Bearer " + key }),
    },
    body: b && JSON.stringify(b),
  });
  const t = await r.text();
  assert.equal(
    r.status,
    expected,
    path + " " + r.status + " " + t.slice(0, 90),
  );
  if (r.headers.has("set-cookie"))
    cookie = r.headers.get("set-cookie").split(";")[0];
  return r.headers.get("content-type").includes("json") ? JSON.parse(t) : t;
}
const name = "QA" + randomUUID().slice(0, 7),
  password = "tA!3" + randomUUID();
await call("/api/register", { name, password: "short" }, 400);
await call("/api/register", { name, password });
await call("/api/register", { name: name.toLowerCase(), password }, 409);
const owner = cookie;
const data = { title: "Test", source: 'print("Test")', secure: true };
const { id } = await call("/api/scripts", data);
const base = "/api/scripts/" + id,
  raw = "/raw/" + id;
assert.equal(await call(raw), data.source);
const run="/run/"+id;
const key = (await call(base + "/tracking", {})).key;
cookie = "";
await call(raw, null, 403);
await call(base, null, 401);
await call("/api/register", { name: name + "x", password });
await call(raw, null, 403);
await call(base, null, 404);
await call(base + "/ticket", {}, 404);
await call(base + "/delete", { revision: 1 }, 404);
assert.ok((await call(run)).includes('InvokeServer'));
assert.ok(!(await call(run)).includes(data.source));
await call("/api/play/" + id, { userId: 1 }, 403);
for (let i = 0; i < 2; i++)
  await call("/api/play/" + id, { userId: 1 }, 200, key);
cookie = owner;
assert.equal((await call("/api/analytics"))[3][0].n, 1);
await call(base, { ...data, revision: 1, secure: false });
await call(base, { ...data, revision: 1 }, 409);
await call("/api/logout", {});
assert.equal(await call(raw), data.source);
await call("/api/login", { name, password });
await call(base + "/delete", { revision: 2 });
await call(raw, null, 404);
console.log(
  "Passed local authorization, publication, analytics and session checks",
);
