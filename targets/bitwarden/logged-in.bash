#!/usr/bin/env blarg

depends_on cli-installed yubikey/fztotp-installed

satisfied_if() {
  bw login --check
}

apply() {
  bw login </dev/tty
}
