# Template Setup Checklist

Use this checklist right after creating a new project from this template.

## 1) Project identity

- [ ] Rename project in root `package.json` (`name` field).
- [ ] Update app titles/metadata:
  - [ ] `apps/web/app/layout.tsx` metadata title/description
  - [ ] `apps/web/app/page.tsx` landing content
- [ ] Replace placeholder text in `README.md` with your project name/context.

## 2) Environment and ports

- [ ] Copy env template:
  - [ ] `cp .env.docker.example .env.docker`
- [ ] Set DB credentials/DB name in `.env.docker`.
- [ ] Set API and web ports if defaults conflict.
- [ ] Set `NEXT_PUBLIC_API_URL` and `CORS_ORIGIN` for your local setup.

## 3) Database setup (required)

- [ ] Define your Prisma schema in `packages/db/prisma/schema.prisma`.
- [ ] Generate first migration:
  - [ ] `npm run db:migrate -- --name init`
- [ ] Generate client:
  - [ ] `npm run db:generate`

## 4) Optional seed setup

If you want seed data:

- [ ] Create `packages/db/prisma/seed.ts`.
- [ ] Add to `packages/db/package.json`:
  - [ ] `"db:seed": "tsx prisma/seed.ts"`
- [ ] Add root helper script in `package.json`:
  - [ ] `"db:seed": "npm run -w @repo/db db:seed"`

## 5) Run locally (Docker)

- [ ] Start stack:
  - [ ] `npm run docker:dev:init`
- [ ] Verify web:
  - [ ] `http://localhost:3000`
- [ ] Verify API:
  - [ ] `http://localhost:4000/health`

## 6) Quality checks

- [ ] `npm run check-types`
- [ ] `npm run lint`
- [ ] `npm run build`

## 7) Production-like verification

- [ ] `cp .env.docker.example .env.docker`
- [ ] `npm run docker:prod:up`
- [ ] Confirm migration runs before API startup.
- [ ] `npm run docker:prod:down`

## 8) Repository hygiene before first commit

- [ ] Ensure no real secrets are committed.
- [ ] Ensure placeholder/seed domain data is removed or replaced.
- [ ] Confirm root `README.md` reflects your project.
- [ ] Confirm Docker commands in docs match your final setup.
