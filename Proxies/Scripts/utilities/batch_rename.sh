#!/bin/bash
# Batch Rename Utility for The Official Monsters
# Renames files with consistent naming convention

usage() {
    echo "Usage: $0 [-d directory] [-p prefix] [-e extension]"
    echo ""
    echo "Options:"
    echo "  -d    Directory containing files to rename"
    echo "  -p    Prefix for new filenames (e.g., 'Bubbles_intro')"
    echo "  -e    File extension to target (e.g., 'mp4', 'jpg')"
    echo ""
    echo "Examples:"
    echo "  $0 -d ./renders -p Episode_01_POP -e mp4"
    echo "  $0 -d ./images -p Grimothy_ref -e jpg"
    echo ""
    echo "Note: Files will be renamed as: prefix_001.ext, prefix_002.ext, etc."
    echo "      A preview will be shown before actual renaming"
    exit 1
}

# Parse arguments
while getopts "d:p:e:h" opt; do
    case $opt in
        d) DIRECTORY="$OPTARG" ;;
        p) PREFIX="$OPTARG" ;;
        e) EXTENSION="$OPTARG" ;;
        h) usage ;;
        *) usage ;;
    esac
done

# Check required arguments
if [ -z "$DIRECTORY" ] || [ -z "$PREFIX" ] || [ -z "$EXTENSION" ]; then
    echo "Error: All options (-d, -p, -e) are required"
    usage
fi

# Check if directory exists
if [ ! -d "$DIRECTORY" ]; then
    echo "Error: Directory '$DIRECTORY' not found"
    exit 1
fi

# Find files with specified extension
cd "$DIRECTORY" || exit 1
FILES=(*.${EXTENSION})

# Check if any files found
if [ ${#FILES[@]} -eq 0 ] || [ ! -e "${FILES[0]}" ]; then
    echo "No .$EXTENSION files found in $DIRECTORY"
    exit 1
fi

echo "Found ${#FILES[@]} .$EXTENSION files"
echo ""
echo "Preview of renaming:"
echo "-------------------"

# Preview renaming
COUNTER=1
for FILE in "${FILES[@]}"; do
    NEW_NAME=$(printf "%s_%03d.%s" "$PREFIX" "$COUNTER" "$EXTENSION")
    echo "$FILE -> $NEW_NAME"
    ((COUNTER++))
done

echo ""
read -p "Proceed with renaming? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ] && [ "$CONFIRM" != "Y" ]; then
    echo "Renaming cancelled"
    exit 0
fi

# Perform actual renaming
echo ""
echo "Renaming files..."
COUNTER=1
for FILE in "${FILES[@]}"; do
    NEW_NAME=$(printf "%s_%03d.%s" "$PREFIX" "$COUNTER" "$EXTENSION")
    mv "$FILE" "$NEW_NAME"
    echo "Renamed: $NEW_NAME"
    ((COUNTER++))
done

echo ""
echo "Renaming complete! ${#FILES[@]} files renamed"
