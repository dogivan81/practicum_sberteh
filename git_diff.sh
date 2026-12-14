#!/bin/bash
set -e

repo=$1
branch1=$2
branch2=$3

git check-ref-format "refs/heads/$branch1"
git check-ref-format "refs/heads/$branch2"

tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT

git init -q "$tmp"
git -C "$tmp" fetch -q --no-tags -- "$repo" \
    "refs/heads/$branch1:refs/heads/first" \
    "refs/heads/$branch2:refs/heads/second"

git -C "$tmp" diff --name-status --no-renames first second > "$tmp/changes"

report="diff_report_${branch1//\//_}_vs_${branch2//\//_}.txt"

{
    echo "Репозиторий: $repo"
    echo "Ветка 1: $branch1"
    echo "Ветка 2: $branch2"
    echo "Дата генерации: $(date '+%Y-%m-%d %H:%M:%S')"
    echo
    echo "Список измененных файлов:"

    awk '
        { print; count[$1]++ }
        END {
            print "\nСтатистика:"
            print "Всего измененных файлов: " NR
            print "Добавлено (A): " count["A"]+0
            print "Удалено (D): " count["D"]+0
            print "Изменено (M): " count["M"]+0
        }
    ' "$tmp/changes"
} > "$report"
