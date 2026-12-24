import { setup } from "./rebuilder.js";
const ready = setup();
onmessage = async (e) => {
  try {
    postMessage(await (await ready)(e.data.input, e.data.mode));
  } catch (err) {
    postMessage({ error: err.message });
  }
};
