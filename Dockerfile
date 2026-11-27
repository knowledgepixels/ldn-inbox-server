FROM node:22.23.5-alpine3.24

ENV NODE_ENV=production

WORKDIR /app

COPY .env-docker ./.env

COPY ecosystem.config.js-example ./ecosystem.config.js

COPY package.json yarn.lock ./

RUN yarn install --frozen-lockfile && npm install -g pm2@7.1.2

COPY . .

EXPOSE 8000

CMD [ "pm2-runtime" , "start", "ecosystem.config.js" ]