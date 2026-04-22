# API workspace

This is the backend workspace for the starter template, built with NestJS.

## Local commands

Run from repository root:

```bash
npm run dev:api
```

or directly in this workspace:

```bash
npm run dev
```

## Health endpoint

- `GET /health`

## Notes

- Database access is provided by `@repo/db`.
- In Docker dev mode, this workspace starts via `docker-compose.yml` and is available at `http://localhost:4000`.
