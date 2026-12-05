#!/usr/bin/env blarg

REPO_CONFIG_DIR="${CONFIG_DIR}/sysctl"
SYSTEM_CONFIG_DIR=/etc/sysctl.d

satisfied_if() {
  for_each_conf_file files_are_same
}

apply() {
  for_each_conf_file as_root install --mode=u=rw,g=r,o=r
}

for_each_conf_file() {
  readarray -d '' conf_files < <(get_conf_files)
  for file in "${conf_files[@]}"; do
    name="$(basename "${file}")"
    "$@" "${file}" "${SYSTEM_CONFIG_DIR}/${name}"
  done
}

get_conf_files() {
  find "${REPO_CONFIG_DIR}" -maxdepth 1 -mindepth 1 -type f -name "*.conf" -print0 \
    | sort --zero-terminated
}
