#!/bin/bash
################################################################################
# validate_backlog.sh — sanity-check PRODUCT_BACKLOG.md structural consistency
#
# Checks:
#   1. Every ID in the index table has a matching "#### CS-N: ..." story section
#   2. Every story section has a matching row in the index table
#   3. No duplicate IDs in either the index table or the story sections
#   4. Every Points value (index table + story sections) is a valid Fibonacci
#      number from the set {1,2,3,5,8,13}
#
# Usage: ./validate_backlog.sh [path/to/PRODUCT_BACKLOG.md]
# Exit code: 0 if clean, 1 if any issue found.
################################################################################

set -uo pipefail

FILE="${1:-PRODUCT_BACKLOG.md}"
VALID_POINTS="1 2 3 5 8 13"

if [ ! -f "$FILE" ]; then
    echo "✗ File not found: $FILE"
    exit 1
fi

STATUS=0

is_valid_point() {
    local p="$1"
    for v in $VALID_POINTS; do
        [ "$p" = "$v" ] && return 0
    done
    return 1
}

# --- Extract IDs + points from the index table (rows starting with "| CS-") ---
INDEX_IDS=$(grep -E '^\| CS-[0-9]+ \|' "$FILE" | awk -F'|' '{gsub(/ /,"",$2); print $2}')
INDEX_POINTS=$(grep -E '^\| CS-[0-9]+ \|' "$FILE" | awk -F'|' '{gsub(/ /,"",$6); print $2":"$6}')

# --- Extract IDs from story section headers ("#### CS-N: Title") ---
SECTION_IDS=$(grep -oE '^#### CS-[0-9]+' "$FILE" | sed -E 's/^#### //')

# --- Extract points from story section detail lines ("**Points:** N") ---
SECTION_POINTS=$(awk '
    /^#### CS-[0-9]+/ { match($0, /CS-[0-9]+/); id = substr($0, RSTART, RLENGTH) }
    /\*\*Points:\*\*/ {
        match($0, /\*\*Points:\*\* [0-9]+/)
        val = substr($0, RSTART, RLENGTH)
        gsub(/[^0-9]/, "", val)
        print id ":" val
    }
' "$FILE")

echo "→ Checking index/section ID consistency"
MISSING_SECTIONS=$(comm -23 <(echo "$INDEX_IDS" | sort -u) <(echo "$SECTION_IDS" | sort -u))
MISSING_INDEX=$(comm -13 <(echo "$INDEX_IDS" | sort -u) <(echo "$SECTION_IDS" | sort -u))

if [ -n "$MISSING_SECTIONS" ]; then
    echo "✗ IDs in index table with no story section:"
    echo "$MISSING_SECTIONS" | sed 's/^/    /'
    STATUS=1
fi

if [ -n "$MISSING_INDEX" ]; then
    echo "✗ Story sections with no index table row:"
    echo "$MISSING_INDEX" | sed 's/^/    /'
    STATUS=1
fi

echo "→ Checking for duplicate IDs"
DUP_INDEX=$(echo "$INDEX_IDS" | sort | uniq -d)
DUP_SECTIONS=$(echo "$SECTION_IDS" | sort | uniq -d)

if [ -n "$DUP_INDEX" ]; then
    echo "✗ Duplicate IDs in index table:"
    echo "$DUP_INDEX" | sed 's/^/    /'
    STATUS=1
fi

if [ -n "$DUP_SECTIONS" ]; then
    echo "✗ Duplicate story sections:"
    echo "$DUP_SECTIONS" | sed 's/^/    /'
    STATUS=1
fi

echo "→ Checking Fibonacci point values"
while IFS=: read -r id pts; do
    [ -z "$id" ] && continue
    if ! is_valid_point "$pts"; then
        echo "✗ $id: index-table points '$pts' is not a valid Fibonacci value ($VALID_POINTS)"
        STATUS=1
    fi
done <<< "$INDEX_POINTS"

while IFS=: read -r id pts; do
    [ -z "$id" ] && continue
    if ! is_valid_point "$pts"; then
        echo "✗ $id: story-section points '$pts' is not a valid Fibonacci value ($VALID_POINTS)"
        STATUS=1
    fi
done <<< "$SECTION_POINTS"

echo "→ Checking index vs. section points agree per ID"
while IFS=: read -r id ipts; do
    [ -z "$id" ] && continue
    spts=$(echo "$SECTION_POINTS" | awk -F: -v i="$id" '$1==i{print $2}')
    if [ -n "$spts" ] && [ "$ipts" != "$spts" ]; then
        echo "✗ $id: index table says $ipts points, story section says $spts points"
        STATUS=1
    fi
done <<< "$INDEX_POINTS"

if [ "$STATUS" -eq 0 ]; then
    echo "✓ Backlog structure is consistent"
else
    echo "✗ Backlog has consistency issues — fix before reporting completion"
fi

exit "$STATUS"
