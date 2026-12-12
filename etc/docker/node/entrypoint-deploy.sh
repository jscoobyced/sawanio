#!/bin/sh

cd /app
pnpm install -g pnpm@latest-11
pnpm install
pnpm next telemetry disable
pnpm add -D vercel@latest
mkdir .vercel
echo "{\"projectId\":\"${VERCEL_PROJECT_ID}\",\"orgId\":\"${VERCEL_ORG_ID}\"}" > .vercel/project.json
pnpm vercel pull --yes --environment=preview --token=${VERCEL_TOKEN}
pnpm vercel build --token=${VERCEL_TOKEN}

pnpm vercel --prod --token=${VERCEL_TOKEN}
