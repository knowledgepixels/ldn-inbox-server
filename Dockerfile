FROM node:26.13.1-alpine3.24

ENV NODE_ENV=production

WORKDIR /app

COPY .env-docker ./.env

COPY ecosystem.config.js-example ./ecosystem.config.js

COPY package.json yarn.lock ./

RUN npm install -g yarn@1.22.22 pm2@7.1.2 && yarn install --frozen-lockfile --ignore-engines

COPY . .

EXPOSE 8000

CMD [ "pm2-runtime" , "start", "ecosystem.config.js" ]