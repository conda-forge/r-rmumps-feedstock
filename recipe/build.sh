#!/bin/bash
set -o errexit -o pipefail

export DISABLE_AUTOBREW=1

if [[ ${target_platform} =~ linux.* ]] || [[ ${target_platform} =~ osx.* ]]; then
  if [[ "${CONDA_BUILD_CROSS_COMPILATION:-}" == "1" && -z "${CROSSCOMPILING_EMULATOR:-}" ]]; then
    ${R} CMD INSTALL --build . --no-test-load
  else
    ${R} CMD INSTALL --build .
  fi
fi
