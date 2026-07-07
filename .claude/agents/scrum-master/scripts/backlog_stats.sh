#!/bin/bash
################################################################################
# backlog_stats.sh — recompute totals from PRODUCT_BACKLOG.md's index table
#
# Prints: story count, epic count, total points, breakdown by priority (MoSCoW)
# and by epic. Use after any grooming/planning edit to keep the summary line
# at the top of PRODUCT_BACKLOG.md accurate — this script is read-only, it
# does not edit the file for you.
#
# Usage: ./backlog_stats.sh [path/to/PRODUCT_BACKLOG.md]
################################################################################

set -uo pipefail

FILE="${1:-PRODUCT_BACKLOG.md}"

if [ ! -f "$FILE" ]; then
    echo "✗ File not found: $FILE"
    exit 1
fi

# Index table rows: | ID | Title | Epic | Priority | Points | Status |
ROWS=$(grep -E '^\| CS-[0-9]+ \|' "$FILE")

STORY_COUNT=$(echo "$ROWS" | wc -l | tr -d ' ')
EPIC_COUNT=$(echo "$ROWS" | awk -F'|' '{gsub(/^ | $/,"",$4); print $4}' | sort -u | wc -l | tr -d ' ')
TOTAL_POINTS=$(echo "$ROWS" | awk -F'|' '{gsub(/ /,"",$6); sum+=$6} END{print sum}')

echo "=== Backlog Totals ==="
echo "Stories: $STORY_COUNT"
echo "Epics:   $EPIC_COUNT"
echo "Points:  $TOTAL_POINTS"
echo ""

echo "=== By Priority (MoSCoW) ==="
echo "$ROWS" | awk -F'|' '{
    gsub(/ /,"",$5); prio=$5
    gsub(/ /,"",$6); pts=$6
    count[prio]++; points[prio]+=pts
} END {
    for (p in count) printf "%-8s stories=%-4d points=%d\n", p, count[p], points[p]
}' | sort

echo ""
echo "=== By Epic ==="
echo "$ROWS" | awk -F'|' '{
    gsub(/^ | $/,"",$4); epic=$4
    gsub(/ /,"",$6); pts=$6
    count[epic]++; points[epic]+=pts
} END {
    for (e in count) printf "%-40s stories=%-4d points=%d\n", e, count[e], points[e]
}' | sort

echo ""
echo "=== By Status ==="
echo "$ROWS" | awk -F'|' '{
    gsub(/^ | $/,"",$7); status=$7
    count[status]++
} END {
    for (s in count) printf "%-15s stories=%d\n", s, count[s]
}' | sort

echo ""
echo "Paste the Stories/Epics/Points line above into the top of $FILE if it has drifted."
