#!/usr/bin/env blarg

targets=(
  mitmproxy-installed
  doggo-installed
)

depends_on "${targets[@]}"
