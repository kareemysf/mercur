FROM oven/bun:1 AS base
WORKDIR /app

COPY . .

RUN bun install --frozen-lockfile
RUN bun run --cwd packages/api build

ENV NODE_ENV=production
EXPOSE 8080

CMD ["sh", "-c", "bunx --cwd packages/api medusa db:migrate && PORT=8080 bun run --cwd packages/api start"]
