// Builds the HexDocs HTML (`gleam docs build`) in a child process and scans it.
// One line per finding; an empty string means the documentation is clean.
import fs from 'node:fs';
import path from 'node:path';
import { spawnSync } from 'node:child_process';

// Hiragana, Katakana, CJK ideographs and full-width forms: the Japanese characters that must not reach the docs.
const japanese = /[぀-ヿ㐀-䶿一-鿿＀-￯]/;

function walk(dir) {
  return fs.readdirSync(dir, { withFileTypes: true }).flatMap((entry) => {
    const full = path.join(dir, entry.name);
    return entry.isDirectory() ? walk(full) : [full];
  });
}

export function docs_findings() {
  const root = process.cwd();
  const built = spawnSync('gleam', ['docs', 'build'], { cwd: root, encoding: 'utf8', timeout: 240000 });
  const findings = [];
  if (built.status !== 0) findings.push(`gleam docs build exited ${built.status}: ${built.stderr.slice(0, 400)}`);
  if (/warning:[^\n]*\n[^\n]*src\/yumemi_auth/.test(built.stderr)) findings.push('gleam docs build warned about yumemi_auth sources');
  const docs = path.join(root, 'build/dev/docs/yumemi_auth');
  if (!fs.existsSync(docs)) return [...findings, 'build/dev/docs/yumemi_auth is missing'].join('\n');
  for (const file of walk(docs).sort()) {
    if (!/\.(html|json|js|css)$/.test(file)) continue;
    const text = fs.readFileSync(file, 'utf8');
    const match = japanese.exec(text);
    if (match) {
      findings.push(`${path.relative(root, file)}: Japanese character near "${text.slice(Math.max(0, match.index - 20), match.index + 20).replace(/\s+/g, ' ')}"`);
    }
  }
  for (const needed of ['yumemi_auth.html', 'yumemi_auth/idp.html', 'yumemi_auth/text.html']) {
    if (!fs.existsSync(path.join(docs, needed))) findings.push(`${needed} is missing`);
  }
  for (const file of walk(docs)) {
    if (!file.endsWith('.html')) continue;
    if (/href="https:\/\/hexdocs\.pm\/yumemi/.test(fs.readFileSync(file, 'utf8'))) {
      findings.push(`${path.relative(root, file)}: links to hexdocs.pm/yumemi`);
    }
    if (/internal/.test(path.relative(docs, file))) findings.push(`${path.relative(root, file)}: internal module is documented`);
  }
  return findings.join('\n');
}
