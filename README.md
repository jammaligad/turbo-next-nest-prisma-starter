# Turborepo Fullstack Starter Template

Template repository for a fullstack monorepo with:

- `apps/web`: Next.js frontend
- `apps/api`: NestJS backend
- `packages/db`: Prisma schema + client
- `docker-compose` dev and production-like workflows

## Create a new project from this template

1. Use this repository as a template in GitHub (recommended), or clone it.
2. Rename project identifiers as needed (`package.json` name, app titles, ports).
3. Copy env template:

```sh
cp .env.docker.example .env.docker
```

## Quick start (Docker, recommended)

Start infrastructure and services:

```sh
npm run docker:dev:init
```

Then define your own Prisma schema/migrations before building features.

Open:

- Web: [http://localhost:3000](http://localhost:3000)
- API: [http://localhost:4000/health](http://localhost:4000/health)

## Common commands

```sh
npm run docker:dev:up
npm run docker:dev:down
npm run docker:dev:logs
npm run docker:dev:reset
npm run docker:dev:migrate
npm run docker:dev:psql
```

## Define your own database

This template intentionally ships without a domain schema/migration/seed.

1. Edit `packages/db/prisma/schema.prisma` with your own models.
2. Create your first migration:

```sh
npm run db:migrate -- --name init
```

3. (Optional) Add seed data:
   - create `packages/db/prisma/seed.ts`
   - add script in `packages/db/package.json`:

```json
"db:seed": "tsx prisma/seed.ts"
```

   - optionally add root helper script in `package.json`:

```json
"db:seed": "npm run -w @repo/db db:seed"
```

4. Regenerate Prisma client after schema changes:

```sh
npm run db:generate
```

## Non-Docker workflow

```sh
npm install
npm run db:generate
npm run dev
```

## Production-like compose flow

```sh
cp .env.docker.example .env.docker
npm run docker:prod:up
```

This runs migrations (`db:deploy`) before the API starts.
