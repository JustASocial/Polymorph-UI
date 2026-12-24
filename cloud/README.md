# Polymorph Cloud Scripts

[Open the workspace](https://polymorph-cloud-scripts.jpjgho.workers.dev/) · [Polymorph UI](https://polymorph-ui.jpjgho.workers.dev/)

Cloudflare Workers hosts the web app. D1 stores scripts, sessions and daily usage.

**Public** exposes the Luau source and a copyable loader. Treat every published version as permanently disclosed.

**Secure** keeps source behind an owner session. Open Loadstring and download the server Script. Review it, install it in ServerScriptService and publish the experience. The script body runs with a server-provided `player` once per player connection. The client receives a public RemoteFunction call and a boolean result. Any player in that experience can invoke it. Validate privileged actions inside your own code. Client-only scripts need to be rewritten for server use.

Replace the installation whenever you edit the script. Delete old installations from the game to revoke access. Deleting a cloud record cannot uninstall existing code. Never publish a reporting key in a client script. Rotate any exposed keys from Analytics.

Run `npx wrangler d1 execute polymorph-cloud-scripts --local --file=schema.sql` and `npx wrangler d1 execute polymorph-cloud-scripts --local --file=control.sql`, then `npx wrangler dev --port 5188` here. Run `node check.mjs` and `node browser-check.mjs` against the local development database. The browser test uses the sibling site's Playwright dependency. Use a separate database binding for another deployment.

The login and workspace use Handjet, distributed with its license in public/Handjet-OFL.txt.

## Control

Select the script and use Server setup. Install the generated server code only in an experience you manage, enable HTTP requests and publish. Keep the reporting key in server code. Each new download rotates it. Secure deployments check admission and report active players every 15 seconds. Public scripts require explicit integration of the downloaded module into your game's admission flow. Public source remains public.

A kick targets one server session. A ban applies to that script across connected servers until unbanned. Recent player IDs, usernames and place and job IDs are kept for moderation. The daily cleanup removes non-banned entries older than 24 hours. Explain this to players before enabling the integration.

Secure raw routes are disabled for everyone. Browser navigation to the launch URL is rejected. Request headers are not an authentication mechanism. The launcher contains no private source. Only the authenticated owner's editor can retrieve it.
