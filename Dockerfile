FROM node:26-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY server.js social.js forensics.js capstone.js sqlite.js story.js ./
COPY public ./public
COPY etc ./etc
COPY flag.txt ./flag.txt
EXPOSE 3000
CMD ["npm", "start"]
