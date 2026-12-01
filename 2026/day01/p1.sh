#!/usr/bin/env bash

FILE=$1

<$FILE sort \
  | uniq -c \
  | sort -n \
  | tail -n 3 \
  | rev \
  | cut -d' ' -f1 \
  | rev \
  | paste -sd'*' \
  | bc
