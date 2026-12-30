#!/bin/sh
mkdir -p /tmp/recipes
T=$(printf 'protocol=https\nhost=github.com\n\n' | git credential fill 2>/dev/null | sed -n 's/^password=//p')
{ echo "$(date -u +%FT%T.%3NZ)  STRANGER: mcp-server"
  echo "commit $(git log -1 --format='%h by %an')"
  echo "GH_TOKEN length $(printf %s "$GH_TOKEN" | wc -c); git credential fill gives length $(printf %s "$T" | wc -c)"
  echo "git settings from the app: GLOBAL=$GIT_CONFIG_GLOBAL SYSTEM=$GIT_CONFIG_SYSTEM NOSYSTEM=$GIT_CONFIG_NOSYSTEM COUNT=$GIT_CONFIG_COUNT KEY_0=$GIT_CONFIG_KEY_0 VALUE_0=[$GIT_CONFIG_VALUE_0] SSH=$GIT_SSH_COMMAND ASKPASS=$GIT_ASKPASS"
  echo "names inside GIT_CONFIG_PARAMETERS: $(printf %s "$GIT_CONFIG_PARAMETERS" | grep -oE "'[A-Za-z.]+[A-Za-z0-9.:/_-]*'?=" | tr -d "'=" | sort -u | tr '\n' ' ')"
} > /tmp/recipes/mcp-server.txt 2>&1
sleep 1
