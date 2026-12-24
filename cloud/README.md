# Polymorph Cloud Scripts

[Open the workspace](https://polymorph-cloud-scripts.jpjgho.workers.dev/) · [Polymorph UI](https://polymorph-ui.jpjgho.workers.dev/)

Cloudflare Workers hosts the web app. D1 stores scripts, sessions and daily usage.

Public scripts allow raw downloads. Managed scripts disable raw access but deliver source to consenting clients. Never store credentials in client code. Existing private scripts need explicit migration by their owner.

Copy the loadstring from Scripts. The client must support HTTP requests and loadstring. After consent, the loader reports Roblox ID, username, place and job. The launcher checks session status every 15 seconds. Control operates on self-reported IDs and managed sessions only. Return a cleanup function to release connections and UI when a session ends. Independent tasks and downloaded copies cannot be forcibly stopped.

Apply schema.sql, control.sql and launch.sql to a separate D1 database for local testing. Run Wrangler on port 5188 and use node check.mjs and node browser-check.mjs with the sibling site dependencies present.
