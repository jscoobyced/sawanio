#!/bin/sh

cd /app

pnpm install -g pnpm@latest-11
pnpm install
pnpm next telemetry disable
pnpm dev
