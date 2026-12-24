# Polymorph Cloud Scripts

[Open the workspace](https://polymorph-cloud-scripts.jpjgho.workers.dev/) · [Polymorph UI](https://polymorph-ui.jpjgho.workers.dev/)

Cloudflare Workers hosts the web app. D1 stores scripts, sessions and daily usage.

**Public** exposes the Luau source and a copyable loader. Treat every published version as permanently disclosed.

**Secure** keeps source behind an owner session. Open Loadstring and download the server Script. Review it, install it in ServerScriptService and publish the experience. The script body runs with a server-provided `player` once per player connection. The client receives a public RemoteFunction call and a boolean result. Any player in that experience can invoke it. Validate privileged actions inside your own code. Client-only scripts need to be rewritten for server use.

Replace the installation whenever you edit the script. Delete old installations from the game to revoke access. Deleting a cloud record cannot uninstall existing code. Never publish a reporting key in a client script. Rotate any exposed keys from Analytics.

Run `npx wrangler d1 execute polymorph-cloud-scripts --local --file=schema.sql` and `npx wrangler dev --port 5188` here. Run `node check.mjs` and `node browser-check.mjs` against the local development database. The browser test uses the sibling site's Playwright dependency. Use a separate database binding for another deployment.

The login and workspace use Handjet, distributed with its license in public/Handjet-OFL.txt.
