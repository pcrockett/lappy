#!/usr/bin/env blarg

targets=(
  root-bash-configured
  environment-configured
  local-bin-dir-created
  mirrorlist-sorted
  pacman-deps-installed
  fish/main
  login-shell-configured
  man-db-enabled
  man-pages-installed
  fzf-installed
  direnv-configured
  sudo-configured
  net-tools-installed
  updater-installed
  sysctl-configured
)

depends_on "${targets[@]}"
