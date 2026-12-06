#!/usr/bin/env blarg

depends_on logged-in

satisfied_if() {
  bw unlock --check
}

apply() {
  bw_unlock
}
