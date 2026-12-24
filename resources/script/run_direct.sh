#!/usr/bin/env bash
# Limit proxy, resolver and mirror changes to the requested process tree.
set -euo pipefail

usage='Usage: bash run_direct.sh [--dns] [--tuna] [--] COMMAND [ARG ...]'
if [[ "${1:-}" == --help || "${1:-}" == -h ]]; then
  printf '%s\n' "$usage"
  cat <<'HELP'
Run COMMAND from the current directory without proxy environment variables.
By default, keep the existing resolver and package sources.
  --dns   Use bwrap with 223.5.5.5 and 223.6.6.6 for this process tree.
          Unless specified by the project, retry with this after DNS failures.
  --tuna  Use Tsinghua PyPI for pip and the adjacent condarc for Conda.
          Specify an official source if a required build is unavailable.
  --      End wrapper options. The two options above can be combined.
Example: bash run_direct.sh --dns /path/to/python -m pip install PACKAGE
HELP
  exit 0
fi

direct_env=(
  env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u FTP_PROXY
  -u http_proxy -u https_proxy -u all_proxy -u ftp_proxy
  -u SOCKS_PROXY -u SOCKS5_PROXY -u socks_proxy -u socks5_proxy
  'NO_PROXY=*' 'no_proxy=*'
)
use_dns=false
while (( $# )); do
  case "$1" in
    --dns)
      use_dns=true
      ;;
    --tuna)
      script_dir="$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")"
      direct_env+=(
        'PIP_INDEX_URL=https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple'
        "CONDARC=$script_dir/condarc"
      )
      ;;
    --)
      shift
      break
      ;;
    *)
      break
      ;;
  esac
  shift
done

if (( $# == 0 )); then
  printf '%s\n' "$usage" >&2
  exit 2
fi
if [[ "$use_dns" == false ]]; then
  exec "${direct_env[@]}" "$@"
fi

resolver_file="$(mktemp "${TMPDIR:-/tmp}/direct-resolv.XXXXXX")"
trap 'rm -f -- "$resolver_file"' EXIT
printf '%s\n' \
  'nameserver 223.5.5.5' \
  'nameserver 223.6.6.6' \
  'options timeout:3 attempts:2' > "$resolver_file"

bwrap --die-with-parent --bind / / \
  --ro-bind "$resolver_file" "$(readlink -f /etc/resolv.conf)" \
  --dev-bind /dev /dev --proc /proc --chdir "$PWD" \
  -- "${direct_env[@]}" "$@"
