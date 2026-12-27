// Test copy of the generator's static Wasm extraction for the Workers password hasher.
// It writes `argon2.wasm`, `blake2b.wasm` and a glue module that cannot call
// `WebAssembly.compile`, from the `hash-wasm` package, so the tests can check that the Workers
// hasher agrees with the Node one. The generator (`yumemi_gen`) ships the real implementation.
import fs from "node:fs";
import path from "node:path";

export function emit_auth_wasm(outDir, appDir) {
  const candidates = [
    path.resolve(appDir, "node_modules/hash-wasm"),
    path.resolve(path.dirname(path.resolve(appDir)), "node_modules/hash-wasm"),
    path.resolve(process.cwd(), "node_modules/hash-wasm"),
  ];
  const pkgDir = candidates.find((dir) => fs.existsSync(path.join(dir, "package.json")));
  if (!pkgDir) {
    return 'server.gleam: auth declares Password on Workers, which requires npm package "hash-wasm" (4.12.0) in node_modules — run npm install hash-wasm@4.12.0';
  }
  let source;
  try {
    source = fs.readFileSync(path.join(pkgDir, "dist/index.esm.js"), "utf8");
  } catch (error) {
    return `hash-wasm/dist/index.esm.js is unreadable: ${error instanceof Error ? error.message : String(error)}`;
  }
  const destDir = path.resolve(outDir, "src/gen/auth");
  fs.mkdirSync(destDir, { recursive: true });
  const modules = [];
  for (const match of source.matchAll(/var name(\$\w+) = "(argon2|blake2b)";\r?\nvar data\1 = "([A-Za-z0-9+/=]+)";/g)) {
    const modName = match[2];
    const bytes = Buffer.from(match[3], "base64");
    if (!WebAssembly.validate(bytes)) {
      return `hash-wasm packaged invalid Wasm bytes for ${modName}`;
    }
    fs.writeFileSync(path.join(destDir, `${modName}.wasm`), bytes);
    modules.push(modName);
    source = source.replace(match[0], match[0].replace(match[3], ""));
  }
  if (modules.sort().join(",") !== "argon2,blake2b") {
    return `hash-wasm/dist/index.esm.js did not contain expected argon2 and blake2b Wasm modules (found: ${modules.join(",")})`;
  }
  const cacheTarget = "const wasmModuleCache = new Map();";
  if (source.split(cacheTarget).length !== 2) {
    return "hash-wasm/dist/index.esm.js has an unexpected wasmModuleCache layout";
  }
  source = source.replace(
    cacheTarget,
    'const wasmModuleCache = new Map([["argon2", Promise.resolve(argon2Module)], ["blake2b", Promise.resolve(blake2bModule)]]);',
  );
  const loaderRe = /const asm = decodeBase64\(binary\.data\);\r?\n\s*const promise = WebAssembly\.compile\(asm\);\r?\n\s*wasmModuleCache\.set\(binary\.name, promise\);/g;
  const replaced = source.replace(loaderRe, 'throw new Error("Unbundled Wasm module: " + binary.name);');
  if (replaced === source || replaced.includes("WebAssembly.compile(")) {
    return "hash-wasm/dist/index.esm.js still contains dynamic WebAssembly.compile(";
  }
  const header =
    "// GENERATED from the hash-wasm package - do not edit\n" +
    'import argon2Module from "./argon2.wasm";\n' +
    'import blake2bModule from "./blake2b.wasm";\n';
  fs.writeFileSync(path.join(destDir, "argon2_wasm.mjs"), header + replaced);
  return "";
}
