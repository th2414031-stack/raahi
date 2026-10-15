FROM node:22-alpine
WORKDIR /app
COPY raahi-source.tar.gz /tmp/raahi-source.tar.gz
RUN tar -xzf /tmp/raahi-source.tar.gz -C /app && rm /tmp/raahi-source.tar.gz
RUN npm ci --ignore-scripts --include=dev && npm run build -w @raahi/api
ENV NODE_ENV=production
EXPOSE 10000
USER node
CMD ["node", "tools/start-render.cjs"]
