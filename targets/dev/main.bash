#!/usr/bin/env blarg

targets=(
  yaml-language-server-installed
  delta-installed
  copier-installed
  yamllint-installed
  just-installed
  android-tools-installed
  yamlfmt-installed
  deno-installed
)

depends_on "${targets[@]}"
