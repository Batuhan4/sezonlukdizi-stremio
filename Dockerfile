# SezonlukDizi Stremio addon.
# node:22-slim carries full ICU (needed for windows-1254 decoding); deps are
# installed at build time so the container starts with just `node`.
FROM node:22-slim
WORKDIR /app
COPY package*.json ./
# Supply-chain guard (house rule, ~/CLAUDE.md): hold packages 3 days so a bad or
# compromised release can be caught by the ecosystem before a rebuild adopts it.
# Set as ENV, not a per-command flag, so an install line added later cannot miss
# it — and so npm/npx invoked at RUNTIME inside the container is guarded too.
# (npm ci resolves from the lockfile, so this is a guard for future edits.)
ENV NPM_CONFIG_MIN_RELEASE_AGE=3
RUN npm ci --omit=dev
COPY . .
ENV NODE_ENV=production
CMD ["node", "addon.js"]
