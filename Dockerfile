FROM node:22-alpine

WORKDIR /richard

COPY package*.json ./
RUN npm ci

EXPOSE 3000

COPY . .

CMD ["node", "server.js"]