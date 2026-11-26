#!/usr/bin/env bash
# Start the CloudStack UI dev server on node1.
# Usage:  ./dev-start.sh
# Then open:  http://10.64.64.11:5050/
set -euo pipefail

cd "$(dirname "$0")"

# Load nvm + Node 18
export NVM_DIR="$HOME/.nvm"
# shellcheck disable=SC1091
. "$NVM_DIR/nvm.sh"
nvm use 18 >/dev/null

# Node 18 ships OpenSSL 3, which the old webpack 4 in vue-cli 4.5 can't use
# without --openssl-legacy-provider (otherwise: ERR_OSSL_EVP_UNSUPPORTED).
# --max-http-header-size: CloudStack sends large cookies; the default limit
# makes the dev server reject real requests with HTTP 431 (empty menu).
export NODE_OPTIONS="--openssl-legacy-provider --max-http-header-size=131072"

# API target + host settings come from .env.local (CS_URL=https://10.64.64.40)
exec npx vue-cli-service serve --host 0.0.0.0 --port 5050
