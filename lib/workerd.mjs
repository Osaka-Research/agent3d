/**
 * agent3d/workerd — Zero-boilerplate Cloudflare Workers entrypoint.
 *
 * Selected automatically via the `workerd` export condition in package.json.
 * Statically imports `../wasm/agent3d.wasm` (matching Wrangler's default `.wasm`
 * CompiledWasm bundling rule) so `evalPipe`, `exportMesh`, `renderPng`,
 * `drawSvg`, `getSpec`, and `loadAgent3D()` work with zero setup.
 */

import agent3dWasm from "../wasm/agent3d.wasm";
import { _setDefaultWasmModule } from "./edge.mjs";

_setDefaultWasmModule(agent3dWasm);

export {
  Agent3DEngine,
  Agent3DSession,
  loadAgent3D,
  evalPipe,
  exportMesh,
  renderPng,
  drawSvg,
  getSpec,
  getSpecTopic,
} from "./edge.mjs";
