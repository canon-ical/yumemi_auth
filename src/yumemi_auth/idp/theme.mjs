// yumemi_auth/idp ── Standard theme of the IdP screens, computed at run time.
//
// The generator passes the three colors of the app face (and, for the gate layout, an optional
// custom stylesheet it hashed itself). Everything else is derived here: the 11 `--auth-*` custom
// properties by WCAG 2.1 contrast, the page CSS, the CSP `style-src` hash and the header markup.
// A change to the standard CSS or markup in this package therefore needs no regeneration.

const DEFAULT_BACKGROUND = [255, 255, 255];
const DEFAULT_TEXT = [17, 17, 17];

function parseHex(raw, fallback) {
  const match = /^#([0-9a-fA-F]{2})([0-9a-fA-F]{2})([0-9a-fA-F]{2})$/.exec(String(raw ?? '').trim());
  if (!match) return fallback;
  return [parseInt(match[1], 16), parseInt(match[2], 16), parseInt(match[3], 16)];
}

function toHex(rgb) {
  return '#' + rgb.map((v) => Math.min(255, Math.max(0, v)).toString(16).padStart(2, '0')).join('');
}

function linearize(channel) {
  const s = channel / 255;
  return s <= 0.04045 ? s / 12.92 : Math.pow((s + 0.055) / 1.055, 2.4);
}

/** WCAG 2.1 relative luminance of an `[r, g, b]` triple. */
export function luminance([r, g, b]) {
  return 0.2126 * linearize(r) + 0.7152 * linearize(g) + 0.0722 * linearize(b);
}

/** WCAG 2.1 contrast ratio of two relative luminances. */
export function contrastRatio(a, b) {
  return (Math.max(a, b) + 0.05) / (Math.min(a, b) + 0.05);
}

/** Derives the 11 `--auth-*` values from three `#rrggbb` colors. */
export function derivePalette({ background, text, accent } = {}) {
  const bg = parseHex(background, DEFAULT_BACKGROUND);
  const fg = parseHex(text, DEFAULT_TEXT);
  const ac = parseHex(accent, DEFAULT_TEXT);
  const bgHex = toHex(bg);
  const lBg = luminance(bg);
  const lAccent = luminance(ac);
  const accentOnBg = contrastRatio(lAccent, lBg);
  const nearBlack = luminance([0x11, 0x11, 0x11]);
  const onAccent =
    accentOnBg >= 4.5
      ? bgHex
      : contrastRatio(lAccent, 1) >= contrastRatio(lAccent, nearBlack)
        ? '#ffffff'
        : '#111111';
  const isRedAccent = ac[0] > ac[1] * 1.5 && ac[0] > ac[2] * 1.3;
  return {
    bg: bgHex,
    text: toHex(fg),
    accent: toHex(ac),
    onAccent,
    colorScheme: lBg >= 0.25 ? 'light' : 'dark',
    surface:
      lBg >= 0.5
        ? 'color-mix(in oklab,#ffffff 70%,var(--auth-bg))'
        : 'color-mix(in oklab,var(--auth-text) 7%,var(--auth-bg))',
    muted: 'color-mix(in oklab,var(--auth-text) 66%,var(--auth-bg))',
    rule: 'color-mix(in oklab,var(--auth-text) 18%,var(--auth-bg))',
    control: 'color-mix(in oklab,var(--auth-text) 38%,var(--auth-bg))',
    danger:
      accentOnBg >= 4.5 && isRedAccent
        ? 'var(--auth-accent)'
        : lBg >= 0.25
          ? '#b42318'
          : '#f97066',
    backdrop: 'color-mix(in oklab,var(--auth-text) 55%,transparent)',
  };
}

/** The exact `<style>` body of the standard theme for `palette`. */
export function pageCss(palette) {
  return (
    ':root{\n' +
    `color-scheme:${palette.colorScheme};\n` +
    `--auth-color-scheme:${palette.colorScheme};\n` +
    `--auth-bg:${palette.bg};--auth-text:${palette.text};--auth-accent:${palette.accent};--auth-on-accent:${palette.onAccent};\n` +
    `--auth-surface:${palette.surface};--auth-muted:${palette.muted};\n` +
    `--auth-rule:${palette.rule};--auth-control:${palette.control};\n` +
    `--auth-danger:${palette.danger};--auth-backdrop:${palette.backdrop};\n` +
    '}\n' +
    '*,*::before,*::after{box-sizing:border-box;}\n' +
    'body{margin:0;background:var(--auth-bg);color:var(--auth-text);font-family:"Noto Sans JP",system-ui,-apple-system,"Segoe UI",sans-serif;font-size:1rem;font-weight:400;line-height:1.75;-webkit-font-smoothing:antialiased;}\n' +
    '.band{display:flex;align-items:center;justify-content:center;min-height:56px;padding:8px 16px;background:var(--auth-accent);color:var(--auth-on-accent);}\n' +
    '.wordmark{display:block;width:160px;max-width:100%;max-height:36px;height:auto;}\n' +
    '.brand-title{font-size:1.125rem;font-weight:600;letter-spacing:.02em;color:var(--auth-on-accent);}\n' +
    '.content{max-width:390px;margin:0 auto;padding:24px 16px 32px;}\n' +
    'h1{margin:0 0 16px;font-size:1.5rem;font-weight:600;line-height:1.35;overflow-wrap:anywhere;}\n' +
    'p{margin:0 0 16px;}\n' +
    'form{margin:0 0 20px;}\n' +
    '.field{margin:0 0 16px;}\n' +
    '.field label{display:block;font-size:.875rem;font-weight:600;line-height:1.5;}\n' +
    '.field input{display:block;width:100%;min-height:48px;margin-top:8px;padding:11px 16px;border:1px solid var(--auth-control);border-radius:4px;background:var(--auth-surface);color:var(--auth-text);font-family:inherit;font-size:1rem;font-weight:400;line-height:1.5;}\n' +
    '.field .hint{display:block;margin-top:8px;font-size:.875rem;line-height:1.5;color:var(--auth-muted);}\n' +
    'a{color:var(--auth-accent);text-decoration:underline;text-underline-offset:.2em;}\n' +
    ':where(a,button,input):focus-visible{outline:2px solid var(--auth-text);outline-offset:3px;}\n' +
    '.age,.fine{font-size:.875rem;line-height:1.5;color:var(--auth-muted);}\n' +
    '.grecaptcha-badge{visibility:hidden;}\n' +
    '.cf-turnstile,.yumemi-human-recaptcha{margin:0 0 16px;}\n' +
    '.notice{padding:12px 16px;border:1px solid var(--auth-rule);border-radius:4px;background:var(--auth-surface);line-height:1.5;}\n' +
    '.error{padding:12px 16px;border:1px solid var(--auth-danger);border-radius:4px;background:var(--auth-surface);color:var(--auth-danger);font-weight:600;line-height:1.5;}\n' +
    '.error::before{content:"！";font-weight:600;margin-right:.25rem;}\n' +
    '.error a{color:inherit;}\n' +
    '.submit{margin:0;}\n' +
    '.submit button{display:flex;align-items:center;justify-content:center;gap:10px;width:100%;min-height:48px;padding:12px 16px;border:1px solid var(--auth-accent);border-radius:4px;background:var(--auth-accent);color:var(--auth-on-accent);font-family:inherit;font-size:.875rem;font-weight:600;line-height:1.5;white-space:nowrap;cursor:pointer;}\n' +
    '.submit-secondary button{background:var(--auth-surface);color:var(--auth-text);border-color:var(--auth-control);}\n' +
    '.divider{margin:20px 0;border:0;border-top:1px solid var(--auth-rule);}\n' +
    '.link{font-size:.875rem;line-height:1.5;}\n' +
    '.sending{position:fixed;inset:0;z-index:1000;display:flex;align-items:center;justify-content:center;padding:16px;background:var(--auth-backdrop);}\n' +
    '.sending[hidden]{display:none;}\n' +
    '.sending-box{width:100%;max-width:320px;padding:24px 16px;border:1px solid var(--auth-rule);border-radius:4px;background:var(--auth-surface);color:var(--auth-text);text-align:center;}\n' +
    '.sending-spin{display:block;width:24px;height:24px;margin:0 auto 12px;border:3px solid var(--auth-rule);border-top-color:var(--auth-accent);border-radius:50%;}\n' +
    '.sending-title{margin:0;font-size:1rem;font-weight:600;line-height:1.5;}\n' +
    '.sending-note{margin:8px 0 0;font-size:.875rem;line-height:1.5;color:var(--auth-muted);}\n' +
    '.sending-note[hidden]{display:none;}\n' +
    '@media (prefers-reduced-motion:no-preference){.sending-spin{animation:sending-spin 900ms linear infinite;}@keyframes sending-spin{to{transform:rotate(360deg);}}}'
  );
}

const escapeHtml = (text) =>
  String(text)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;');

function stripComments(text) {
  let out = text;
  for (;;) {
    const start = out.indexOf('<!--');
    if (start < 0) return out;
    const end = out.indexOf('-->', start + 4);
    if (end < 0) return out.slice(0, start);
    out = out.slice(0, start) + out.slice(end + 3);
  }
}

function stripProlog(text) {
  let rest = text.trimStart();
  for (;;) {
    const lower = rest.toLowerCase();
    if (lower.startsWith('<?xml')) {
      const end = rest.indexOf('?>');
      if (end < 0) return rest;
      rest = rest.slice(end + 2).trimStart();
    } else if (lower.startsWith('<!doctype')) {
      const end = rest.indexOf('>');
      if (end < 0) return rest;
      rest = rest.slice(end + 1).trimStart();
    } else {
      return rest;
    }
  }
}

function ensureWordmarkClass(svg) {
  if (!svg.toLowerCase().startsWith('<svg')) return svg;
  const close = svg.indexOf('>');
  if (close < 0) return svg;
  const open = svg.slice(0, close);
  const rest = svg.slice(close + 1);
  const found = /[ \n\t\r]class=(["'])(.*?)\1/s.exec(open);
  if (!found) return open.slice(0, 4) + ' class="wordmark"' + open.slice(4) + '>' + rest;
  const tokens = found[2].split(' ').map((t) => t.trim());
  if (tokens.includes('wordmark')) return svg;
  const value = found[2].trim();
  const next = value === '' ? 'wordmark' : 'wordmark ' + value;
  const replaced = open.slice(0, found.index) + found[0].replace(found[2], next) + open.slice(found.index + found[0].length);
  return replaced + '>' + rest;
}

/** Removes the XML declaration, the doctype and comments of an SVG and tags its root `wordmark`. */
export function cleanSvgLogo(raw) {
  return ensureWordmarkClass(stripProlog(stripComments(String(raw))).trim());
}

/** `<header class="band">` with the inline logo or the escaped brand name. */
export function brandHeaderHtml(name, logoSvg) {
  return logoSvg
    ? `<header class="band">${cleanSvgLogo(logoSvg)}</header>`
    : `<header class="band"><span class="brand-title">${escapeHtml(name)}</span></header>`;
}

/** Logo markup for the top of `<main>` in the gate layout. */
export function brandLogoHtml(name, logoSvg) {
  return logoSvg ? cleanSvgLogo(logoSvg) : `<p class="brand-title">${escapeHtml(name)}</p>`;
}

const hashCache = new Map();

/** CSP `style-src` token `'sha256-<base64>'` of the exact style text (Web Crypto, cached per isolate). */
export async function styleSrcOf(css) {
  const cached = hashCache.get(css);
  if (cached !== undefined) return cached;
  const digest = new Uint8Array(await crypto.subtle.digest('SHA-256', new TextEncoder().encode(css)));
  let binary = '';
  for (const byte of digest) binary += String.fromCharCode(byte);
  const token = `'sha256-${btoa(binary)}'`;
  hashCache.set(css, token);
  return token;
}

const uiCache = new WeakMap();

/**
 * Resolves the UI assets of a configuration: `{ pageCss, styleSrc, brandHeaderHtml, layout,
 * brandLogoHtml }`. A configuration that carries a ready `ui.pageCss` (a custom stylesheet, or one
 * baked by an earlier generator) keeps that stylesheet, with its newlines normalized to LF; a
 * missing hash or markup is built here from `ui.logoSvg` and the brand name. Otherwise the
 * standard theme is built from `ui.colors` and hashed here. The result is cached for the isolate.
 */
export async function prepareUi(config) {
  if (config === null || typeof config !== 'object') return {};
  const cached = uiCache.get(config);
  if (cached) return cached;
  const ui = config.ui ?? {};
  const brandName = config.brand?.name ?? '';
  const gate = ui.layout === 'gate';
  let resolved;
  if (typeof ui.pageCss === 'string' && ui.pageCss !== '') {
    // The HTML parser turns CRLF and lone CR into LF before CSP hashes the `<style>` text,
    // so the stylesheet is normalized the same way before it is hashed.
    const css = ui.pageCss.replace(/\r\n?/g, '\n');
    resolved = {
      ...ui,
      pageCss: css,
      styleSrc: ui.styleSrc || (await styleSrcOf(css)),
      // A baked ui carries its markup; a custom stylesheet with `logoSvg` gets it built here.
      ...(typeof ui.brandHeaderHtml !== 'string'
        ? { brandHeaderHtml: gate ? '' : brandHeaderHtml(brandName, ui.logoSvg) }
        : {}),
      ...(gate && typeof ui.brandLogoHtml !== 'string'
        ? { brandLogoHtml: brandLogoHtml(brandName, ui.logoSvg) }
        : {}),
    };
  } else {
    const css = pageCss(derivePalette(ui.colors ?? {}));
    resolved = {
      ...ui,
      pageCss: css,
      styleSrc: await styleSrcOf(css),
      brandHeaderHtml: gate ? '' : brandHeaderHtml(brandName, ui.logoSvg),
      ...(gate ? { layout: 'gate', brandLogoHtml: brandLogoHtml(brandName, ui.logoSvg) } : {}),
    };
  }
  uiCache.set(config, resolved);
  return resolved;
}

/** The resolved UI of a configuration, or its raw `ui` when `prepareUi` has not run for it. */
export function resolvedUi(config) {
  return uiCache.get(config) ?? config?.ui ?? {};
}
