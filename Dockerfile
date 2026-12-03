FROM node:24-alpine AS build

RUN npm install --global pnpm@10.4.1

WORKDIR /app
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm build

FROM rtsp/lighttpd AS prod

COPY --from=build /app/dist /var/www/html