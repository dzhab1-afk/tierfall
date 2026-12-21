FROM node:22-alpine
WORKDIR /app
RUN apk add --no-cache unzip
COPY Tierfall-website.zip /app/
RUN unzip Tierfall-website.zip
WORKDIR /app/tierfall
EXPOSE 3000
CMD ["node", "server.js"]
