#!/bin/sh

sort input | uniq -c | sort -n | head -3 | awk 'BEGIN { p = 1 } { p *= $2 } END { print p }'
