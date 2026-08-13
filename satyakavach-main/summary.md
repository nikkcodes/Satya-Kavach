Project-wide file-by-file summary for SatyaKavach (concise, focused).

Top-level files

- `App.tsx`: Root React component. Sets up `AuthProvider`, routing (`react-router-dom`) with public and protected routes, global toast (`react-hot-toast`), and error boundaries around main pages. Primary entry for client-side navigation and route-level protection.

- `index.tsx`: Client bootstrap. Mounts `App` into the DOM using React 18 `createRoot` on `#root`.

- `index.html`: Vite SPA HTML template and global CSS variables. Loads Tailwind CDN, font families, global utility CSS (glassmorphism, animations) and bootstraps `index.tsx` module.

- `package.json`: Project manifest. Lists dependencies (React 19, @google/genai, supabase, framer-motion, tailwind, etc.), dev scripts for `vite`, `tsx` server watcher, and combined `dev` using `concurrently`.

- `tsconfig.json`: TypeScript compiler options for the project (paths, target, JSX settings) used by Vite and server runtime.

- `vite.config.ts`: Vite configuration (React plugin, aliasing, build options). Controls dev server behavior and build outputs.

- `vercel.json`: Vercel deployment configuration (routing/headers or functions mapping) used when deploying to Vercel.

- `README.md`: Quick run instructions: `npm install`, set `GEMINI_API_KEY` in `.env.local`, and `npm run dev`.

- `metadata.json`: Project metadata (descriptive fields used by build/deploy or telemetry).

- `server.ts`: Express-based local backend adapter that mounts Vercel-style handlers from `api/*`. Provides simple CORS, JSON parsing, a Vercel adapter wrapper, auth-backed routes, debug endpoints, and an admin seeding function that inserts a default admin into Supabase on startup. Also logs server startup diagnostics and GEMINI API key presence.

- `server.js`: Likely JS compiled or fallback server script; mirror of `server.ts` for environments that prefer JS. (Used by some hosting or legacy runs.)

- `test-gemini.ts`: Local TypeScript script used to exercise Gemini calls or debugging during development (quick test harness for the AI integration).

- `env.d.ts`: Vite client ambient types reference (`/// <reference types="vite/client" />`).

SQL and Supabase

- `setup_db.sql`: SQL script that creates the initial database schema (tables like `users_custom`, `analysis_history`, `analysis_cache`) used in Supabase.

- `fix_db.sql`: SQL patch/fix script to repair or tweak schema issues after initial setup.

- `supabase_full_setup.sql`: Comprehensive Supabase configuration (roles, functions, additional objects) for a full project import.

- `supabase/migrations/001_schema.sql`: First migration file — creates core tables, columns, and indexes for the app's DB model.

- `supabase/migrations/002_hybrid_cache.sql`: Migration to add hybrid cache structures or a vector-matching RPC used for semantic retrieval (matching `analysis_cache` embeddings).

Types & shared interfaces

- `types.ts`: TypeScript interfaces used across server and client: `AnalysisResult`, `AnalysisRecord`, `Profile`, `DashboardStats`. Centralizes the data shapes expected by UI and API layers.

API / backend (server-side) — `api/`

- `api/analyze.ts`: Main analysis endpoint. Validates requests, enforces a per-user throttle, performs hybrid cache lookup (URL hash match, vector similarity via `match_analysis_cache` RPC, keyword fallback), calls Gemini via `api/services/geminiService.ts` with retry/backoff, persists results to `analysis_history` and `analysis_cache` in Supabase, and returns structured `AnalysisResult`. Handles auth bypass in dev and robust error mapping (rate-limit, safety, auth errors).

- `api/history.ts`: History endpoint. Requires auth. Implements `GET` to list recent `analysis_history` items for the authenticated user or fetch a single item by `id`. Also supports `DELETE` to remove a user's specific historical analysis. Formats DB rows into the frontend-expected shape.

- `api/auth/signup.ts`: Signup handler. Validates email/password, checks Supabase availability and `users_custom` table, hashes password with `bcryptjs`, inserts user, and returns a JWT token signed with `JWT_SECRET`. Includes defensive timeouts and helpful error messages for misconfiguration.

- `api/auth/login.ts`: Login handler. Validates credentials against `users_custom`, verifies `bcryptjs` password hash, and issues a JWT like signup. Robust error mapping for DB connection or missing tables.

- `api/auth/logout.ts`: Simple stateless logout handler (POST). Because client uses JWTs, logout is handled client-side by deleting the token; endpoint just returns success.

- `api/auth/me.ts`: Returns authenticated user info. Verifies bearer JWT and fetches user record from Supabase (short DB timeout). Used by `AuthContext` on client bootstrap to claim user session.

- `api/debug/gemini.ts`: Diagnostic endpoint to test Gemini connectivity. Makes a couple of test `generateContent` calls (basic and grounding-enabled) via `@google/genai`, returns diagnostic metadata (apiKey presence, latencies, partial responses) — helpful for local debugging.

- `api/lib/supabaseServer.ts`: Server-side Supabase client factory. Reads `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` from env, detects placeholder credentials, and creates a `supabaseServer` client configured for server usage (no session persistence and a `ws` transport for realtime). Export `isSupabaseConfigured` helper.

- `api/services/geminiService.ts`: Server-side Gemini service layer. Uses `@google/genai` to call Gemini models for generation and embedding. Exposes `callGeminiAPI(newsText)` that crafts a grounding prompt, tries multiple candidate models with a grounding tool (falls back to non-grounded if needed), parses JSON output, extracts grounding metadata, maps to `AnalysisResult`, and throws typed `AnalysisError` for auth/rate-limit/safety. Also exports `embedText` to produce vector embeddings (tries multiple embedding models and gracefully degrades).

- `api/utils/helpers.ts`: Small utility functions: `hashText` (SHA-256), `normalizeUrl`, `normalizeQuery` (clean text for keyword match), and `executeWithRetry` (exponential backoff, avoids retrying 429 rate-limits).

- `api/middleware/auth.ts`: JWT verification utility used by server handlers. Validates `Bearer` token against `JWT_SECRET`, returns decoded `{ uid, email, admin }`, attaches `req.user`. Provides a `dev_bypass_token` convenience in non-production for local debugging.

Client-side libraries and services

- `lib/supabase.ts`: Client-side Supabase initialization using Vite env `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`. Exposes `supabase` client and `isSupabaseConfigured` helper.

- `services/apiService.ts`: Frontend API wrapper. Handles authenticated requests to server endpoints under `VITE_API_URL`, automatically includes JWT (or Supabase session token fallback), normalizes backend `AnalysisResult` shapes (`normalizeAnalysisResult`) to guarantee fields, surfaces HTTP errors and redirects to `/login` on 401. Provides methods: `analyzeText`, `getHistory`, `getHistoryResult`, `deleteHistory`, and various admin helpers (stats, users, submissions) used for an admin UI.

- `services/geminiService.ts` (frontend): Thin proxy wrapper that delegates to `apiService.analyzeText`. Keeps compatibility with prior direct-frontend Gemini calls but throws typed `AnalysisError` on rate-limit, safety, or auth problems.

UI components — `components/`

- `components/InputForm.tsx`: Primary user input form for analysis. Features: large textarea, speech-to-text integration using Web Speech API with multi-language dropdown, cooldown/locking to prevent double submits, language search dropdown, and CTA button. Handles local mic start/stop and provides accessibility affordances.

- `components/Analyzer.tsx`: Lightweight analyzer UI (alternate) — a minimal textarea + analyze CTA used in some layouts. Displays character counts and inline error messages.

- `components/AnalyzingOverlay.tsx`: Animated processing overlay shown while analysis is running. Simulates pipeline stages, progress meter, fake log lines, and an animated scanner UI to indicate background work.

- `components/ResultsCard.tsx`: Rich result presentation for a single `AnalysisResult`. Visual confidence ring, animated counters, language (Telugu/English) toggles, speech synthesis for reading explanations, key findings list, grounding assets display, and risk badges. Implements graceful defaults and visual polish.

- `components/ResultsView.tsx` and `components/ResultView.tsx`: Larger, alternative report layouts and dashboards for results — charts (recharts radar), grounding lists, metric bars, and executive brief panels. Both render `AnalysisResult` details in slightly different templates used by different pages.

- `components/HistoryPanel.tsx`: Slide-over panel to list recent analysis history. Calls `apiService.getHistory`, handles loading, error fallback, and navigation to `HistoryView` for a selected item.

- `components/SpeechAssistant.tsx`: Small reusable speech assistant UI for speech-to-text and text-to-speech operations. Uses `SpeechRecognition` and `speechSynthesis` with language selection.

- `components/FloatingParticles.tsx`: Decorative background layer — generates ambient gradient orbs, neural-node SVG lines, animated particles and streaks. Pointer-events none; purely visual.

- `components/ErrorBoundary.tsx`: React class `ErrorBoundary` to catch render-time errors in subtrees and show a recoverable UI with "Try Again" and "Go Home" actions.

- `components/ProtectedRoute.tsx` and `components/PublicRoute.tsx`: Route guarding components that use `useAuth()`; `ProtectedRoute` shows a spinner while loading and redirects to `/login` if unauthenticated, `PublicRoute` redirects authenticated users to `/dashboard`.

- `components/HistoryPanel.tsx` (already covered), `components/DevHub.tsx`: Developer-focused informational UI showing architecture tips and scaling notes — not core runtime logic but helpful for contributors.

Contexts and pages

- `contexts/AuthContext.tsx`: React auth context. On app init it checks `localStorage` for `satyakavach_token`, calls `/api/auth/me` to verify token and populate `user` state, provides `signIn`, `signUp`, `signOut` methods that call server endpoints and persist token to `localStorage`. Exposes `useAuth()` helper for components.

- `pages/Home.tsx`: Main protected dashboard page. Contains `InputForm` (or Analyzer), shows `AnalyzingOverlay` when running, and displays `ResultsCard` on success. Manages app-level state for `status: idle|analyzing|result`, handles `handleAnalyze` to call `apiService.analyzeText`, and provides history panel integration and auth sign-out.

- `pages/Landing.tsx`: Public marketing/landing page with hero, features and CTA. Uses `FloatingParticles` and links to `/signup`.

- `pages/Login.tsx` and `pages/Signup.tsx`: Auth pages providing UI for login and account creation. Call `useAuth().signIn` / `signUp` and navigate to `/dashboard` on success; show errors and loading states.

- `pages/HistoryView.tsx`: Dedicated page to view a single historical analysis by `id`. Fetches via `apiService.getHistoryResult`, displays `ResultsCard`, and includes navigation back to dashboard.

Other utilities and assets

- `assistant.html`: Standalone static HTML file providing a small speech assistant demo for quick manual testing outside the React app. Implements Web Speech API usage and immediate feedback.

- `.gitignore`: Git ignore rules (node_modules, .env, build outputs).

- `package-lock.json` (and duplicate listed): npm lockfile(s) that pin exact dependency versions used in the project; not source but important for reproducible installs.

Notes / relationships

- Client communicates with server endpoints under `VITE_API_URL` + `/api/*` via `services/apiService.ts`. Server routes in `server.ts` adapt Express to Vercel-style handlers in `api/*`.

- Gemini usage is encapsulated: server-side calls live in `api/services/geminiService.ts` (secure, uses `GEMINI_API_KEY`), while the client calls go through `services/geminiService.ts` -> `apiService` to avoid exposing keys.

- Supabase has both client (`lib/supabase.ts`) and server (`api/lib/supabaseServer.ts`) initializations; server uses `SUPABASE_SERVICE_ROLE_KEY` and `ws` transport for appropriate privileges, while client uses anon key for public usage.

If you want a different output format (CSV, JSON, or a shorter executive text file), tell me which format to write instead.
