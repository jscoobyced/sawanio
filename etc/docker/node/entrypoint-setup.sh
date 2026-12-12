#!/bin/sh

cd /app
mkdir -p node_modules .next
npm install -g pnpm@latest-11
pnpm install
pnpm next telemetry disable
