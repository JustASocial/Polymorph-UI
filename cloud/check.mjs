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
await call(raw, null, 403);
const run = "/run/" + id;
const key = (await call(base + "/tracking", {})).key;
cookie = "";
await call(raw, null, 403);
await call(base, null, 401);
await call("/api/register", { name: name + "x", password });
await call(raw, null, 403);
await call(base, null, 404);
await call(base + "/ticket", {}, 404);
await call(base + "/delete", { revision: 1 }, 404);
await call(run, null, 403);
await call("/api/stats", null, 403);
await call(base + "/control", null, 404);

await call("/api/play/" + id, { userId: 1 }, 403);
for (let i = 0; i < 2; i++)
  await call("/api/play/" + id, { userId: 1 }, 200, key);
cookie = owner;
assert.equal((await call("/api/analytics"))[3][0].n, 1);
const job = randomUUID(),
  player = "123";
const pulse = () =>
  call(
    "/api/play/" + id,
    { place: 1234, job, players: [{ id: player, name: "TestUser" }] },
    200,
    key,
  );
assert.equal((await pulse()).remove.length, 0);
assert.equal((await call(base + "/control")).rows[0].player, player);
for (const action of ["kick", "ban", "unban"]) {
  await call(base + "/control", { player, job, action });
  assert.equal((await pulse()).remove.length, action === "unban" ? 0 : 1);
}
await call(base, { ...data, revision: 1, secure: false });
await call(base, { ...data, revision: 1 }, 409);
await call("/api/logout", {});
assert.equal(await call(raw), data.source);
await call("/api/login", { name, password });
await call(base,{...data,revision:2,clientDelivery:true})
await call(raw,null,403)
const {get}=await import("node:http")
const launch=await new Promise((resolve,reject)=>get(origin+run,r=>{let text="";r.on("data",v=>text+=v);r.on("end",()=>resolve(text))}).on("error",reject))
assert.ok(launch.includes("Allow and run")&&!launch.includes(data.source))
const {LuauState}=await import("../site/node_modules/luau-web/src/index.js")
const vm=await LuauState.createAsync()
vm.loadstring(launch,"Loader",true)
vm.destroy()
const ticket=launch.match(/ticket="([a-f0-9]+)"/)[1]
const start={name:"Player",player:"5678",job,place:"123",ticket}
const path="/api/session/"+id
const lease=await call(path,start)
assert.equal(lease.source,data.source)
await call(path,start,403)
const ping={session:lease.session,player:start.player}
assert.equal((await call(path,ping)).allowed,true)
await call(base+"/control",{player:start.player,job,action:"kick"})
assert.equal((await call(path,ping)).allowed,false)
await call(base + "/delete", { revision: 3 });
await call(raw, null, 404);
console.log(
  "Passed local authorization, publication, analytics and session checks",
);
