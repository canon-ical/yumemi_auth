// yumemi_auth 0.1.0 ── checks of the pieces that are new in the split: the text dictionary resolved at
// run time, the standard theme and its CSP hash computed at run time, and the signed-redirect path.
// `run()` starts this file in a child `node` and returns "" when every check passes.
import assert from 'node:assert/strict';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
import { fileURLToPath, pathToFileURL } from 'node:url';

const thisFile = fileURLToPath(import.meta.url);
const root = process.cwd();
const idp = (name) => pathToFileURL(path.join(root, 'build/dev/javascript/yumemi_auth/yumemi_auth/idp', name)).href;

export function run() {
  const result = spawnSync(process.execPath, [thisFile], { cwd: root, encoding: 'utf8', timeout: 120000 });
  if (result.status === 0) return '';
  return `runtime checks failed (exit ${result.status})\n${result.stdout}\n${result.stderr}`.trim();
}

const japanese = /[぀-ヿ㐀-䶿一-鿿＀-￯]/;
const checks = [];
const check = (name, fn) => checks.push([name, fn]);

check('text dictionary: ja and en carry the same keys and en has no Japanese', async () => {
  const dict = await import(idp('text_dict.mjs'));
  const ja = dict.resolveTexts('ja');
  const en = dict.resolveTexts('en');
  assert.deepEqual(Object.keys(en).sort(), Object.keys(ja).sort());
  assert.equal(Object.keys(ja).length, 123);
  assert.equal(ja.lang, 'ja');
  assert.equal(en.lang, 'en');
  for (const [key, value] of Object.entries(en)) {
    if (typeof value === 'string') assert.equal(japanese.test(value), false, `en.${key} has a Japanese character`);
  }
  assert.match(ja.sign_in_title, /[぀-ヿ一-鿿]/);
  assert.equal(en.sign_in_title, 'Sign in');
  assert.equal(en.sign_in_lead, null);
  assert.deepEqual(en.entry_labels, {});
  assert.deepEqual(en.reasons, []);
});

check('text dictionary: overrides, pairs, reasons and old key names', async () => {
  const { resolveTexts, LEGACY_ALIASES } = await import(idp('text_dict.mjs'));
  const t = resolveTexts('en', {
    consent_title: 'Connect an app to Acme',
    sign_in_lead: 'Hello',
    subject_labels: [['person', 'Acme account']],
    entry_labels: { admin: 'Console' },
    reasons: [{ key: 'expired', message: 'Session expired', hide_links: ['/auth/sign-up'] }],
    viewer_sign_in_lead: 'Sign in to view',
    recaptcha_legal_html: '<a href="x">legal</a>',
    access_refused_title: 'Refused',
    access_bad_entry_message: 'Bad entry',
    viewer_bad_entry_message: 'Bad viewer entry',
  });
  assert.equal(t.consent_title, 'Connect an app to Acme');
  assert.equal(t.sign_in_lead, 'Hello');
  assert.deepEqual(t.subject_labels, { person: 'Acme account' });
  assert.deepEqual(t.entry_labels, { admin: 'Console' });
  assert.deepEqual(t.reasons, [{ key: 'expired', message: 'Session expired', hide_links: ['/auth/sign-up'] }]);
  assert.equal(t.redirect_sign_in_lead, 'Sign in to view');
  assert.equal(t.challenge_legal_html, '<a href="x">legal</a>');
  assert.equal(t.relay_refused_title, 'Refused');
  assert.equal(t.relay_bad_entry_message, 'Bad entry');
  assert.equal(t.redirect_bad_entry_message, 'Bad viewer entry');
  assert.equal(Object.keys(LEGACY_ALIASES).length, 5);
  for (const old of Object.keys(LEGACY_ALIASES)) assert.equal(old in t, false, `${old} must not be an output key`);
  assert.throws(() => resolveTexts('fr'), /unknown base locale/);
  assert.throws(() => resolveTexts('en', { no_such_text: 'x' }), /unknown key/);
  assert.throws(() => resolveTexts('en', { consent_title: 3 }), /must be a string/);
  assert.throws(() => resolveTexts('en', { subject_labels: [['a']] }), /pairs/);
});

check('text.gleam has one with_* function for every key of the dictionary', async () => {
  const { resolveTexts } = await import(idp('text_dict.mjs'));
  const source = fs.readFileSync(path.join(root, 'src/yumemi_auth/text.gleam'), 'utf8');
  for (const key of Object.keys(resolveTexts('en'))) {
    if (key === 'lang') continue;
    assert.ok(source.includes(`pub fn with_${key}(`), `text.gleam has no with_${key}`);
  }
  const builders = [...source.matchAll(/^pub fn with_[a-z_]+\(/gm)].length;
  assert.equal(builders, 122 + 2, 'with_* functions: 122 keys + with_text + with_hide_links');
});

check('theme: the standard CSS and its CSP hash are computed here and equal the frozen generator output', async () => {
  const theme = await import(idp('theme.mjs'));
  const legacy = JSON.parse(fs.readFileSync(path.join(root, 'test/fixtures/legacy_generated_sql.json'), 'utf8'));
  const frozen = Object.entries(legacy.fns['ui.build_from_colors'])[0];
  const [name, bg, text, accent] = JSON.parse(frozen[0]);
  const golden = frozen[1];
  const palette = theme.derivePalette({ background: bg, text, accent });
  const css = theme.pageCss(palette);
  assert.equal(css, golden.page_css);
  assert.equal(await theme.styleSrcOf(css), golden.style_src);
  assert.equal(theme.brandHeaderHtml(name, null), golden.brand_header_html);
  assert.equal(await theme.styleSrcOf(css), await theme.styleSrcOf(css));
});

check('theme: prepareUi builds the standard theme, honors a custom stylesheet and a baked ui', async () => {
  const theme = await import(idp('theme.mjs'));
  const standard = { brand: { name: 'Demo' }, ui: { colors: { background: '#faf7f0', text: '#3d2419', accent: '#a93632' } } };
  const ui = await theme.prepareUi(standard);
  assert.match(ui.styleSrc, /^'sha256-[A-Za-z0-9+/]+=*'$/);
  assert.equal(ui.styleSrc, `'sha256-${crypto.createHash('sha256').update(ui.pageCss, 'utf8').digest('base64')}'`);
  assert.equal(theme.resolvedUi(standard), ui);
  assert.match(ui.brandHeaderHtml, /<header class="band">/);

  const gate = {
    brand: { name: 'A&B' },
    ui: { layout: 'gate', pageCss: 'body{color:red}', logoSvg: '<?xml version="1.0"?><!-- c --><svg viewBox="0 0 1 1"></svg>' },
  };
  const gateUi = await theme.prepareUi(gate);
  assert.equal(gateUi.pageCss, 'body{color:red}');
  assert.equal(gateUi.styleSrc, `'sha256-${crypto.createHash('sha256').update('body{color:red}', 'utf8').digest('base64')}'`);
  assert.equal(theme.cleanSvgLogo(gate.ui.logoSvg), '<svg class="wordmark" viewBox="0 0 1 1"></svg>');
  assert.equal(gateUi.brandLogoHtml, '<svg class="wordmark" viewBox="0 0 1 1"></svg>');
  assert.equal(gateUi.brandHeaderHtml, '');
  assert.equal(theme.brandLogoHtml('A&B', null), '<p class="brand-title">A&amp;B</p>');

  // A custom stylesheet with CRLF is hashed as the HTML parser sees it (LF only).
  const crlf = { brand: { name: 'C' }, ui: { layout: 'gate', pageCss: 'a{}\r\nb{}\rc{}' } };
  const crlfUi = await theme.prepareUi(crlf);
  assert.equal(crlfUi.pageCss, 'a{}\nb{}\nc{}');
  assert.equal(crlfUi.styleSrc, `'sha256-${crypto.createHash('sha256').update('a{}\nb{}\nc{}', 'utf8').digest('base64')}'`);
  assert.equal(crlfUi.brandLogoHtml, '<p class="brand-title">C</p>');

  const baked = { ui: { pageCss: 'p{}', styleSrc: "'sha256-fixed'" } };
  assert.equal((await theme.prepareUi(baked)).styleSrc, "'sha256-fixed'");
  const bakedGate = { brand: { name: 'D' }, ui: { pageCss: 'p{}', styleSrc: "'sha256-fixed'", layout: 'gate', brandHeaderHtml: '', brandLogoHtml: '<svg class="wordmark"></svg>' } };
  const bakedGateUi = await theme.prepareUi(bakedGate);
  assert.equal(bakedGateUi.brandLogoHtml, '<svg class="wordmark"></svg>');
  assert.equal(bakedGateUi.brandHeaderHtml, '');
});

check('ui: the inline script hashes in the CSP match the scripts', async () => {
  const ui = await import(idp('ui.mjs'));
  const hash = (s) => `'sha256-${crypto.createHash('sha256').update(s, 'utf8').digest('base64')}'`;
  assert.equal(ui.SENDING_SCRIPT_SRC, hash(ui.SENDING_INLINE_SCRIPT));
  assert.equal(ui.RECAPTCHA_SCRIPT_SRC, hash(ui.RECAPTCHA_INLINE_SCRIPT));
});

check('signed redirect: the endpoint path defaults to /oauth/viewer and can be set', async () => {
  const config = await import(idp('config.mjs'));
  assert.equal(config.redirectEndpointPath({}), '/oauth/viewer');
  assert.equal(config.redirectEndpointPath({ shortTokens: { viewer: {} } }), '/oauth/viewer');
  assert.equal(config.redirectEndpointPath({ shortTokens: { viewer: { endpointPath: '/oauth/signed' } } }), '/oauth/signed');
  assert.equal(config.redirectEndpointPath({ shortTokens: { viewer: { endpointPath: 'nope' } } }), '/oauth/viewer');
  const viewer = await import(idp('viewer.mjs'));
  const url = new URL('https://auth.example.test/oauth/signed/other');
  assert.equal(await viewer.handleViewer(new Request(url), url, { config: { shortTokens: { viewer: { endpointPath: '/oauth/signed' } } } }), null);
});

check('no module of the IdP or the client imports the generator or a parser package', async () => {
  const dirs = ['src/yumemi_auth/idp', 'src/yumemi_auth/client'];
  for (const dir of dirs) {
    for (const file of fs.readdirSync(path.join(root, dir)).filter((f) => f.endsWith('.mjs'))) {
      const source = fs.readFileSync(path.join(root, dir, file), 'utf8');
      assert.doesNotMatch(source, /yumemi_gen|glance|glexer|simplifile|argv/, `${dir}/${file}`);
    }
  }
});

if (process.argv[1] && path.resolve(process.argv[1]) === thisFile) {
  const failures = [];
  for (const [name, fn] of checks) {
    try {
      await fn();
    } catch (error) {
      failures.push(`${name}: ${error?.stack ?? error}`);
    }
  }
  if (failures.length > 0) {
    console.log(failures.join('\n'));
    process.exit(1);
  }
  console.log(`${checks.length} runtime checks ok`);
}
