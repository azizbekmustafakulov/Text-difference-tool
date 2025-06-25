# Stage 1: Build
FROM node:18-alpine

WORKDIR /app

COPY ./ ./

RUN npm install

RUN npm run build

CMD [ "npm", "run", "serve" ]

EXPOSE 4173