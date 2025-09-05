#!/bin/bash
i=1
for dir in */; do
  if [ -d "$dir" ] && [ "$dir" != ".git/" ]; then
    newname="homework$i"
    echo "Перемещаю $dir → $newname"
    mv "$dir" "$newname"
    i=$((i+1))
  fi
done
