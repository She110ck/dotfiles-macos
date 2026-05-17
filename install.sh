#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
CONFIG_HOME="${HOME}/.config"

if [[ -L "${CONFIG_HOME}" ]]; then
  current="$(readlink "${CONFIG_HOME}")"
  if [[ "${current}" != "${DOTFILES}" ]]; then
    echo "warning: ${CONFIG_HOME} already points to ${current}" >&2
  fi
elif [[ -d "${CONFIG_HOME}" ]]; then
  echo "error: ${CONFIG_HOME} is a directory. Move its contents into ${DOTFILES} first." >&2
  exit 1
fi

ln -sfn "${DOTFILES}" "${CONFIG_HOME}"
echo "linked ${CONFIG_HOME} -> ${DOTFILES}"

ln -sf "${CONFIG_HOME}/zsh/.zshenv" "${HOME}/.zshenv"
echo "linked ${HOME}/.zshenv -> ${CONFIG_HOME}/zsh/.zshenv"
