FROM oven/bun:1 AS base
WORKDIR /app

COPY package.json bun.lock* ./
COPY apps ./apps
COPY packages ./packages

RUN bun install --frozen-lockfile
RUN bun run --cwd apps/api build

ENV NODE_ENV=production
EXPOSE 8080

CMD ["sh", "-c", "bunx --cwd apps/api medusa db:migrate && PORT=8080 bun run --cwd apps/api start"]
