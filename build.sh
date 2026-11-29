#!/bin/sh
# Vercel build step: write config.js from environment variables so the same repo works locally and deployed.
#   API_BASE   backend URL, for example https://your-backend.example.com (no trailing slash)
#   LOGOS      true to show logo files from logos/ (default false)
#   API_TOKEN  only if the backend sets API_TOKEN (visible to anyone who opens the page)
cat > config.js <<EOT
window.FG_CONFIG = {
  API_BASE: "${API_BASE:-}",
  LOGOS: ${LOGOS:-false},
  API_TOKEN: "${API_TOKEN:-}"
};
EOT
echo "config.js written (API_BASE=${API_BASE:-<not set>})"
