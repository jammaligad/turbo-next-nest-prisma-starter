FROM node:20-alpine AS base
WORKDIR /workspace
ENV CI=true

FROM base AS deps
COPY package.json package-lock.json turbo.json ./
COPY apps/api/package.json apps/api/package.json
COPY apps/web/package.json apps/web/package.json
COPY apps/docs/package.json apps/docs/package.json
COPY packages/db/package.json packages/db/package.json
COPY packages/ui/package.json packages/ui/package.json
COPY packages/eslint-config/package.json packages/eslint-config/package.json
COPY packages/typescript-config/package.json packages/typescript-config/package.json
RUN npm ci

FROM deps AS dev
COPY . .
EXPOSE 4000
CMD ["npm", "run", "-w", "api", "dev"]

FROM deps AS build
COPY . .
RUN npm run -w @repo/db build
RUN npm run db:generate
RUN npm run -w api build

FROM node:20-alpine AS production
WORKDIR /workspace
ENV NODE_ENV=production
COPY --from=build /workspace /workspace
EXPOSE 4000
CMD ["npm", "run", "-w", "api", "start:prod"]
