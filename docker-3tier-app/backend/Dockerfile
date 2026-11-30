FROM node:20-alpine

ENV NODE_ENV=production
WORKDIR /code

COPY package.json package-lock.json .npmrc ./
RUN npm ci --omit=dev

COPY . .

ENV PORT=80
EXPOSE 80

HEALTHCHECK --interval=30s CMD node healthcheck.js

CMD ["node", "src/index.js"]
