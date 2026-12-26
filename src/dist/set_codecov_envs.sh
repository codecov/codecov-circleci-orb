#!/usr/bin/env bash

touch ./codecov_envs
chmod u+x ./codecov_envs
echo "#!/usr/bin/env bash" > ./codecov_envs

export CODECOV_CLEANUP="${CODECOV_CLEANUP:-}"
export CODECOV_CLI_TYPE="${CODECOV_CLI_TYPE:-}"
export CODECOV_COMMAND="${CODECOV_COMMAND:-}"
export CODECOV_DOWNLOAD_DIR="${CODECOV_DOWNLOAD_DIR:-}"
export CODECOV_FAIL_ON_ERROR="${CODECOV_FAIL_ON_ERROR:-}"
export CODECOV_FILENAME="${CODECOV_FILENAME:-}"
export CODECOV_OS="${CODECOV_OS:-}"
export CODECOV_RUN_CMD="${CODECOV_RUN_CMD:-}"
export CODECOV_URL="${CODECOV_URL:-}"
export CODECOV_VERSION="${CODECOV_VERSION:-}"
export CODECOV_WRAPPER_VERSION="${CODECOV_WRAPPER_VERSION:-}"
export CODECOV_EXTENSION_VERSION=6.2.0

env | grep -i "CODECOV_" | grep -iv "CODECOV_TOKEN" | sed -e 's/^/export /' >> ./codecov_envs
cat ./codecov_envs
