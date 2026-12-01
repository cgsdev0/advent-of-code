#!/usr/bin/env bash

F=$1
<$F sort|uniq -c|sort -n|head -n3|cut -d\  -f8|paste -sd\*|bc
