FROM node:22-slim
ARG VERSION
WORKDIR /app
COPY versions/$VERSION/ ./
RUN npm ci --ignore-scripts --no-audit --no-fund
COPY server.js verbier.json ./
COPY verbier/recording.json ./verbier/recording.json
COPY site ./site
RUN mkdir /data && chown node:node /data
USER node
EXPOSE 3000
CMD ["node", "server.js"]
