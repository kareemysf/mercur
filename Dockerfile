FROM oven/bun:1 AS base
WORKDIR /app

COPY . .

RUN bun install --frozen-lockfile
RUN bun run --cwd packages/cli build
RUN bun run --cwd packages/dashboard-sdk build
RUN bun run --cwd packages/types build
RUN bun run --cwd packages/core build
RUN bun run --cwd packages/plugins/stripe-connector build
RUN bun run --cwd apps/api build

ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=8080
EXPOSE 8080

CMD ["sh", "-c", "PORT=8080 HOST=0.0.0.0 bun run --cwd apps/api start"]
