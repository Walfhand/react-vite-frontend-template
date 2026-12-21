# React Vite Frontend Template

A React 19 and TypeScript starter with Vite, React Router, React Query, Tailwind CSS, and Vitest. Organize pages and shared components around feature folders in `src/features`.

## Start development

Choose **Use this template** on GitHub, clone your new repository, and run these commands with Node.js 24.

```sh
cp .env.example .env
npm ci
npm run dev -- --host 127.0.0.1
```

Open [the development server](http://127.0.0.1:3000). Set `VITE_API_URL` in `.env` to point to your API. The default points to the [modular monolith backend](https://github.com/Walfhand/dotnet-modular-monolith-template).

## Build and test

```sh
npm run build
npm run lint
npm test -- --run
```

Nginx serves the compiled frontend on port 3000 and responds at `/healthz`. By default the browser uses `APP_API_URL=/api/v1`. Nginx forwards `/api` requests to `API_UPSTREAM=http://api:8080` on the Compose network, preserving the path. Set these variables at startup to change the public API base path or the internal upstream origin. Only `APP_API_URL` is published to the browser.

On pull requests, CI runs the client checks and builds the image locally. A push to `main` repeats the checks and publishes a Linux AMD64 image to `ghcr.io/<owner>/<repository>:sha-<full-commit>`. Give the parent repository read access to that package for release testing.

For the frontend, backend, and PostgreSQL in one Docker Compose setup, use the [full-stack template](https://github.com/Walfhand/dotnet-react-fullstack-template).
