import assert from "node:assert/strict";
import { copyFile, cp, mkdir, mkdtemp, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { pathToFileURL } from "node:url";

const root = await mkdtemp(join(tmpdir(), "agent3d-loader-retry-"));
try {
  await cp(new URL("../lib/", import.meta.url), join(root, "lib"), { recursive: true });
  const { loadAgent3D } = await import(pathToFileURL(join(root, "lib", "index.mjs")));
  await assert.rejects(loadAgent3D(), { code: "ENOENT" });
  await mkdir(join(root, "wasm"));
  await copyFile(new URL("../wasm/agent3d.wasm", import.meta.url), join(root, "wasm", "agent3d.wasm"));
  const [first, second] = await Promise.all([loadAgent3D(), loadAgent3D()]);
  assert.equal(first, second);
  assert.match(first.spec(), /Agent3D-Pipe/);
} finally {
  await rm(root, { recursive: true, force: true });
}
