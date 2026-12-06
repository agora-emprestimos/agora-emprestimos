FROM node:24-alpine
WORKDIR /app
COPY server.js ./
COPY public ./public
RUN mkdir -p data/uploads
ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000
VOLUME ["/app/data"]
CMD ["node", "server.js"]
