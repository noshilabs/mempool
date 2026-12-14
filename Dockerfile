FROM node:22-alpine
WORKDIR /app
COPY package.json package-lock.json ./
COPY packages ./packages
RUN npm ci --omit=dev
COPY bin ./bin
COPY src ./src
COPY static ./static
COPY tools ./tools
COPY vendor ./vendor
RUN npm run build
USER 1000:1000
EXPOSE 8096
ENTRYPOINT ["node", "--max-old-space-size=160", "bin/ni-netview.js", "--host", "0.0.0.0"]
