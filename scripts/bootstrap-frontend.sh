#!/usr/bin/env bash
set -euo pipefail

if [ -d frontend ] && [ -f frontend/package.json ]; then
  echo "frontend ya existe"
  exit 0
fi

npm create vite@latest frontend -- --template react
cd frontend
npm install
