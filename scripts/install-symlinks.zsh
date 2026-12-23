#!/usr/bin/env zsh
basedir="$(dirname $(dirname $0))"
for dir in $basedir/skills/*
do
  local target="$(cd $(dirname $dir) && pwd)/$(basename $dir)"
  ln -sf "$target" "$HOME/.agents/skills/$(basename $dir)"
done
