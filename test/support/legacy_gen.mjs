// Frozen outputs of the code generator, for the IdP tests that need SQL or DDL.
//
// `yumemi_auth` must not depend on `yumemi_gen`, so the SQL dictionary and the DDL that the
// generator writes for an app are stored in `test/fixtures/legacy_generated_sql.json`. They were
// captured from the generator at yumemi 0.21.6, keyed by the shape of the declaration that
// produced them. The model classes below only record their arguments to form that key.
import fs from 'node:fs';
import path from 'node:path';
import { toList } from '../../build/dev/javascript/prelude.mjs';
import { resolveTexts } from '../../src/yumemi_auth/idp/text_dict.mjs';

const fixture = JSON.parse(
  fs.readFileSync(path.join(process.cwd(), 'test/fixtures/legacy_generated_sql.json'), 'utf8'),
);
const texts = fixture.texts;
const fns = fixture.fns;

function ser(x) {
  if (x === null || x === undefined) return null;
  if (typeof x === 'string' || typeof x === 'number' || typeof x === 'boolean') return x;
  if (typeof x[Symbol.iterator] === 'function' && typeof x.toArray === 'function') return [...x].map(ser);
  if (Array.isArray(x)) return x.map(ser);
  const name = x.constructor?.name;
  if (name === 'Texts') return ['Texts', x.lang];
  if (name === 'Object' || name === undefined) {
    return Object.fromEntries(Object.entries(x).map(([k, v]) => [k, ser(v)]));
  }
  return [name, ...Object.values(x).map(ser)];
}

function lookup(fn, key) {
  const found = fns[fn]?.[JSON.stringify(key)];
  if (found === undefined) {
    throw new Error(
      `no frozen generator output for ${fn} with ${JSON.stringify(key).slice(0, 200)}; ` +
        'capture it with yumemi_gen and add it to test/fixtures/legacy_generated_sql.json',
    );
  }
  return found;
}

const pairs = (list) => toList(list.map(([name, id]) => [name, texts[id]]));

const classes = new Map();
function shimClass(name) {
  if (!classes.has(name)) {
    const holder = {
      [name]: class {
        constructor(...args) {
          args.forEach((value, index) => {
            this[index] = value;
          });
        }
      },
    };
    classes.set(name, holder[name]);
  }
  return classes.get(name);
}

class Auth extends shimClass('Auth') {
  get clients() {
    return this[9];
  }
}
class App extends shimClass('App') {
  get server() {
    return this[9];
  }
}
Object.defineProperty(Auth, 'name', { value: 'Auth' });

export const modelMod = new Proxy(
  {},
  {
    get(_, name) {
      if (typeof name === 'symbol' || name === 'then') return undefined;
      if (name === 'empty_server') return () => ({ withFields: (fields) => ({ ...fields }) });
      if (name === 'default_password') return undefined; // the old model module did not export it
      if (name === 'Auth') return Auth;
      if (name === 'App') return App;
      return shimClass(String(name));
    },
  },
);

class Texts {
  constructor(lang) {
    Object.assign(this, resolveTexts(lang));
  }
}
export const authText = { ja: new Texts('ja') };

const entries = (module) => (app) => pairs(lookup(module, ser(app.server.auth)));
export const authSqlCore = { entries: entries('sql_core.entries') };
export const authSqlUpstream = { entries: entries('sql_upstream.entries') };
export const authSqlTokens = { entries: entries('sql_tokens.entries') };
export const authSqlPhone = { entries: entries('sql_phone.entries') };
export const authSqlOauth = { entries: entries('sql_oauth.entries') };

export const authIdp = {
  auth_sql_ddl: () => texts[lookup('idp.auth_sql_ddl', '')],
  short_tokens_sql_ddl: () => texts[lookup('idp.short_tokens_sql_ddl', '')],
  oauth_sql_ddl: (clients) => texts[lookup('idp.oauth_sql_ddl', ser(clients))],
};

export const authApp = {
  auth_task_ddl: () => texts[lookup('app.auth_task_ddl', '')],
  session_ddl: () => texts[lookup('app.session_ddl', '')],
  credential_floor_ddl: () => texts[lookup('app.credential_floor_ddl', '')],
  queries: (app) => pairs(lookup('app.queries', ser(app.server.auth))),
};

/** Output of the old standard-theme builder for the colors in `args`, as it was frozen. */
export function frozenTheme(...args) {
  return lookup('ui.build_from_colors', ser(args));
}
export const authUi = {
  build_from_colors: (...args) => frozenTheme(...args),
};
