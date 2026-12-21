#!/bin/sh
set -eu

# Only this public setting belongs in the browser. Restrict its syntax to
# URL paths and origins before embedding it in a quoted JavaScript string.
case "$APP_API_URL" in
    ''|*[!a-zA-Z0-9:/._~-]*) echo 'Invalid APP_API_URL' >&2; exit 1 ;;
esac
case "$API_UPSTREAM" in
    ''|*[!a-zA-Z0-9:/._-]*) echo 'Invalid API_UPSTREAM' >&2; exit 1 ;;
esac
printf 'window.__APP_CONFIG__ = {"APP_API_URL":"%s"};\n' "$APP_API_URL" > /usr/share/nginx/html/runtime-config.js
