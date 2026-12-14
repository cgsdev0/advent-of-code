#!/usr/bin/env bash

. ../../misc/vardump

FILE="$1"

declare -A lut
letters=roygbv
order=rvbgyo
for ((i=0;i<6;++i)); do
  for ((j=0;j<6;++j)); do
    a=${letters:i:1}
    b=${letters:j:1}
    if ((j > i)); then
      c=$((j-i))
    else
      c=$((6 + (j-i)))
    fi
    lut[$a$b]=$c
  done
done

part1() {
  local D=0
  local c p=r
  while read -n1 c; do
    [[ -z "$c" ]] && continue
    ((D+=${lut[$p$c]}))
    p=$c
  done
  echo $D
}

while read -n1 c; do
  [[ -z "$c" ]] && continue
  echo "$c"
done < "$FILE" \
  | tr rvbgyo abcdef \
  | sort \
  | tr abcdef rvbgyo \
  | part1
