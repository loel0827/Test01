# AGENTS.md

## Cursor Cloud specific instructions

This repo contains two JavaScript/Node parts, both managed with npm:

- Root (`/workspace`): static-site + one-off PPTX conversion utilities (`scripts/*.mjs`). Not a runtime service.
- `react-ai-tools/`: the primary product — a Vite + React 18 SPA ("AI Tools Directory", Korean UI). This is what you develop and run.

Dependencies for both are installed by the startup update script (`npm install` at root and in `react-ai-tools/`), so you normally don't need to reinstall.

### Run / build / test (from `react-ai-tools/`)

- Dev server: `npm run dev` (Vite, serves on `http://localhost:5173/`).
- Production build: `npm run build` → `dist/`; preview it with `npm run preview`.
- Lint: none configured (no ESLint/Prettier setup in the repo).
- Tests: no automated test framework is configured. The root `package.json` `name` is `test-root` but has no test script.

### Supabase is optional (graceful degradation)

- The SPA calls `getSupabase()` (`src/lib/supabaseClient.js`), which returns `null` unless `VITE_SUPABASE_ANON_KEY` is set in `react-ai-tools/.env`. With no key, the app runs fully in guest mode and persists state to browser `localStorage` — you can browse, add/edit/delete tools & categories, favorite, search, and use per-tool boards locally without any backend.
- Login/signup, cross-device sync, and the admin user-management page (`/admin/settings`) only work with a configured Supabase project. Admin user create/delete additionally requires the Vercel serverless functions in `/api/*` (needs `SUPABASE_SERVICE_ROLE_KEY`), i.e. run via `vercel dev` or a Vercel deployment — the plain Vite dev server does not serve `/api`.
- Copy `react-ai-tools/.env.example` → `react-ai-tools/.env` and fill in keys only when you need to exercise auth/DB-backed flows.
