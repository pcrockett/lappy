#!/usr/bin/env blarg

REPO_PATH="${CONFIG_DIR}/vibe/config.toml"
SYSTEM_PATH=~/.vibe/config.toml

satisfied_if() {
  test_symlink "${REPO_PATH}" "${SYSTEM_PATH}"
}

apply() {
  rm -rf "${SYSTEM_PATH}"
  mkdir -p "$(dirname "${SYSTEM_PATH}")"
  ln --symbolic "${REPO_PATH}" "${SYSTEM_PATH}"
}
