#!/usr/bin/env bash
# Runs go test in every folder that has Go tests.
set -e
cd "$(dirname "$0")"
for d in lab1 lab2 lab3 lab4 lab6 lab7 bonus1 bonus2; do
  echo "== $d"
  (cd "$d" && go test -count=1 ./...)
done
