# TypeScript_PulseBoard-Analytics-Suite

**Project:** PulseBoard Analytics Suite  
**Language:** TypeScript  
**Branch:** `TypeScript_FE_V16_BE_V24`  
**Frontend version:** 16  
**Backend version:** 24

## Reference URLs

- `frontend_url`: https://github.com/augustogoulart/awesome-typescript-backends
- `backend_url`: https://dushkin.tech/posts/bun_and_deno_js_runtimes/
- Frontend component: PulseBoard Dashboard (Remix)
- Backend component: PulseBoard Metrics API (Hono)

## Layout

- `frontend_typescript/` — frontend service
- `backend_typescript/` — backend API

## How to run (backend → frontend pipeline)

1. Start the backend in `backend_typescript/` (see that module's README / start script).
2. Start the frontend in `frontend_typescript/`.
3. Confirm the frontend successfully receives data from the backend endpoint.

## Tools

Each module has `run_tools.ps1` / `run_tools.sh` that invokes the Scenario 2 tool set and writes artifacts under `tool-output/`. Failures abort with the tool name — they do not silently skip.

Tools for this language (20):
- cccc (verified: 5)
- debtmap (verified: 4)
- reson (verified: UNRESOLVED)
- oxlint (verified: N/A (language/runtime-version agnostic))
- Bearer CLI (verified: 4)
- CVE Lite CLI (verified: 4)
- license-checker-rseidelsohn (verified: 18)
- @sigstore/cli (verified: 4)
- @nodesecure/cli (verified: 4)
- monocart-coverage-reports (verified: 14)
- oxc-coverage-instrument (verified: 7.0.2)
- mewt (verified: UNRESOLVED)
- TraceGraph (@tracegraph/trace-js) (verified: 1.6.1)
- diff-cover (verified: 18)
- ts-unused-exports (verified: 4)
- red-dragon + oxc-coverage-instrument (verified: UNRESOLVED)
- Opengrep (verified: N/A (language/runtime-version agnostic))
- red-dragon (verified: UNRESOLVED)
- git-hot (verified: N/A (language/runtime-version agnostic))
- covgate (verified: UNRESOLVED)
