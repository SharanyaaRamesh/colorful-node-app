# FROM nginx
# EXPOSE 80
# COPY index.html /usr/share/nginx/html
# CMD ["nginx", "-g", "daemon off;"]

FROM node:18-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 5000

CMD ["npm","start"]