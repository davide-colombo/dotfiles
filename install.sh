#!/usr/bin/env bash
set -euo pipefail

OS_NAME="$(uname -s)"
case "${OS_NAME}" in
  Darwin|Linux) ;;
  *)
    echo "Unsupported OS: ${OS_NAME}. This installer supports macOS and Linux only."
    exit 1
    ;;
esac

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTDIR="${HOME}/dotfiles"
ZDOTDIR="${DOTDIR}/zsh"
BACKUP_DIR="${HOME}/.dotfiles_backup"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"

if [[ "${REPO_ROOT}" != "${DOTDIR}" ]]; then
  echo "Warning: repository is at '${REPO_ROOT}', but zshenv expects '${DOTDIR}'."
fi

declare -a LINKED_SUMMARY=()
declare -a BACKUP_SUMMARY=()
declare -a SKIP_SUMMARY=()

record_linked() {
  LINKED_SUMMARY+=("$1 -> $2")
}

record_backup() {
  BACKUP_SUMMARY+=("$1 -> $2")
}

record_skip() {
  SKIP_SUMMARY+=("$1")
}

same_path() {
  local src="$1"
  local target="$2"
  [[ "$(cd "$(dirname "${src}")" && pwd -P)/$(basename "${src}")" == "$(cd "$(dirname "${target}")" && pwd -P)/$(basename "${target}")" ]]
}

link_file() {
  local src_rel="$1"
  local target="$2"
  local optional="${3:-false}"
  local src="${REPO_ROOT}/${src_rel}"

  if [[ ! -e "${src}" ]]; then
    if [[ "${optional}" == "true" ]]; then
      record_skip "missing optional source: ${src_rel}"
      return 0
    fi
    echo "Missing required source file: ${src_rel}"
    exit 1
  fi

  mkdir -p "$(dirname "${target}")"

  if [[ -e "${target}" || -L "${target}" ]]; then
    if [[ -L "${target}" && "$(readlink "${target}")" == "${src}" ]]; then
      record_skip "already linked: ${target}"
      return 0
    fi

    if same_path "${src}" "${target}"; then
      record_skip "already in place: ${target}"
      return 0
    fi

    mkdir -p "${BACKUP_DIR}"
    local backup_path="${BACKUP_DIR}/$(basename "${target}").${TIMESTAMP}"
    mv "${target}" "${backup_path}"
    record_backup "${target}" "${backup_path}"
  fi

  if same_path "${src}" "${target}"; then
    record_skip "already in place: ${target}"
    return 0
  fi

  ln -s "${src}" "${target}"
  record_linked "${target}" "${src}"
}

# Core shell dotfiles
link_file "zsh/.zshrc" "${HOME}/.zshrc"
link_file "zsh/.zprofile" "${HOME}/.zprofile"
link_file "zsh/zshenv" "${HOME}/.zshenv"

# Files sourced by zsh/.zshrc using ${ZDOTDIR}/...
link_file "zsh/zoptions" "${ZDOTDIR}/zoptions"
link_file "zsh/zaliases" "${ZDOTDIR}/zaliases"
link_file "zsh/zffs" "${ZDOTDIR}/zffs"
link_file "zsh/zfgit" "${ZDOTDIR}/zfgit"
link_file "zsh/zfssh" "${ZDOTDIR}/zfssh"
link_file "zsh/zloadenv" "${ZDOTDIR}/zloadenv"
link_file "zsh/zpath" "${ZDOTDIR}/zpath"

# Editor/tool configs
link_file "vim/.vimrc" "${HOME}/.vimrc"
link_file "nano/nanorc" "${HOME}/.config/nano/nanorc"
link_file "starship/starship.toml" "${HOME}/.config/starship.toml"
link_file "bat/batconfig" "${HOME}/.config/bat/config"
link_file "dircolors/database" "${HOME}/.dircolors"

# Ghostty: one config file, XDG location. On macOS also remove/merge
# ~/Library/Application Support/com.mitchellh.ghostty/config.ghostty if present,
# because that location is loaded too and takes precedence.
link_file "ghostty/config.ghostty" "${HOME}/.config/ghostty/config.ghostty"

# Optional local git config (gitignored in repo)
link_file "git/gitconfig" "${HOME}/.gitconfig" true

echo
echo "Linked:"
if [[ ${#LINKED_SUMMARY[@]} -eq 0 ]]; then
  echo "  (none)"
else
  for item in "${LINKED_SUMMARY[@]}"; do
    echo "  ${item}"
  done
fi

echo
echo "Backed up:"
if [[ ${#BACKUP_SUMMARY[@]} -eq 0 ]]; then
  echo "  (none)"
else
  for item in "${BACKUP_SUMMARY[@]}"; do
    echo "  ${item}"
  done
fi

echo
echo "Skipped:"
if [[ ${#SKIP_SUMMARY[@]} -eq 0 ]]; then
  echo "  (none)"
else
  for item in "${SKIP_SUMMARY[@]}"; do
    echo "  ${item}"
  done
fi
