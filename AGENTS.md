# Working on the React client

Read the parent guide and any more specific project guidance. Keep the product's supported languages and API contract when replacing the demo. Check the origin before pushing a generated product.

## Feature boundaries

- Keep routes, providers and page composition under `src/app`. Put queries, DTOs, query keys, behavior, components and tests in `src/features/<feature>`.
- Use the feature's own public entry points from the app. A feature must not import another feature or the app. Put reusable UI in `src/components` and infrastructure in `src/lib`. Shared modules cannot depend on the app or a feature. ESLint discovers feature directories automatically.
- Use the shared HTTP client and TanStack Query for server state. Configure the API origin through the existing environment mechanism. No credentials in browser bundles or Git.

## Change and verify behavior

- Start from the backend contract and a failing user-facing test. Cover loading, empty, successful and failed states with Vitest, Testing Library and MSW. Use accessible names, labels and keyboard controls. Verify the built UI in the parent's Playwright journey.
- Use the project's Tolgee dictionaries. Keep the wire values independent of display labels. Exercise the real locale loader in a second language so fallback text cannot hide broken imports. Keep translations for all supported languages in sync.
- For protected edits, keep the ETag returned by the API and send it as `If-Match` on section PATCH requests. On 412 retain unsaved input and offer a refresh or comparison. Use stable ProblemDetails codes for error handling.
- With Node.js 24, run `npm ci`, `npm run lint`, `npm test -- --run` and `npm run build`. Report actual results and any checks that could not run.
