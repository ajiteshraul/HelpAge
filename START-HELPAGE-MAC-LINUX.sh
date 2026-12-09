#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
node -e "const v=process.versions.node.split('.').map(Number);if(v[0]<22||(v[0]===22&&v[1]<13)){console.error('Node.js 22.13 or newer is required. Current: '+process.versions.node);process.exit(1)}"
exec node --no-warnings server.js
