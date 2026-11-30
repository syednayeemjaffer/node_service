FROM node:27.0.0-alpha.0.2.0-trixie-slim

WORKDIR /app

COPY  package*.json ./
RUN npm install

COPY . .

EXPOSE 3001

CMD [ "npm","start" ]