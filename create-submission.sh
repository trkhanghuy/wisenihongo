#!/bin/bash

# ==============================================================================
# WiseQuiz Project Submission Packaging Script
# ==============================================================================
# This script creates a clean zip file of the project for submission,
# excluding unnecessary files like node_modules, .git, build artifacts, etc.
# ==============================================================================

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
PROJECT_NAME="wisequiz"
OUTPUT_FILE="${PROJECT_NAME}-submission.zip"
TEMP_DIR="/tmp/${PROJECT_NAME}-submission-temp"

# ==============================================================================
# Functions
# ==============================================================================

print_header() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  📦 WiseQuiz Submission Packager${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

print_step() {
    echo -e "${GREEN}▶${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC}  $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

# ==============================================================================
# Main Script
# ==============================================================================

print_header

# Step 1: Check dependencies
print_step "Checking dependencies..."
if ! command -v zip &> /dev/null; then
    print_error "'zip' command not found. Please install it first."
    exit 1
fi
print_success "Dependencies OK"
echo ""

# Step 2: Remove old zip if exists
if [ -f "$OUTPUT_FILE" ]; then
    print_step "Removing old submission file..."
    rm -f "$OUTPUT_FILE"
    print_success "Old file removed"
    echo ""
fi

# Step 3: Create zip excluding unnecessary files
print_step "Creating submission package..."
echo ""
print_warning "This may take a few moments..."
echo ""

zip -r "$OUTPUT_FILE" . \
    -x "*.git/*" \
    -x "*node_modules/*" \
    -x "*.next/*" \
    -x "*dist/*" \
    -x "*build/*" \
    -x "*target/*" \
    -x "*.turbo/*" \
    -x "*.cache/*" \
    -x "*tmp/*" \
    -x "*temp/*" \
    -x "*.log" \
    -x "*hs_err_*.log" \
    -x "*.DS_Store" \
    -x "*.env.local" \
    -x "*.vscode/*" \
    -x "*.idea/*" \
    -x "*.github/*" \
    -x "*coverage/*" \
    -x "*.nyc_output/*" \
    -x "*__pycache__/*" \
    -x "*.pytest_cache/*" \
    -x "*node_modules" \
    > /dev/null 2>&1

echo ""
print_success "Package created successfully!"
echo ""

# Step 4: Show file information
print_step "Package Information:"
echo ""
FILE_SIZE=$(du -h "$OUTPUT_FILE" | cut -f1)
FILE_COUNT=$(unzip -l "$OUTPUT_FILE" 2>/dev/null | tail -1 | awk '{print $2}')

echo -e "  📄 File name:   ${GREEN}$OUTPUT_FILE${NC}"
echo -e "  📊 File size:   ${GREEN}$FILE_SIZE${NC}"
echo -e "  📦 Total files: ${GREEN}$FILE_COUNT${NC}"
echo ""

# Step 5: Verify important files are included
print_step "Verifying important files..."
REQUIRED_FILES=(
    "README.md"
    "SETUP.md"
    "package.json"
    "apps/nextjs/"
    "wisequiz/"
)

MISSING_FILES=0
for file in "${REQUIRED_FILES[@]}"; do
    if unzip -l "$OUTPUT_FILE" 2>/dev/null | grep -q "$file"; then
        echo -e "  ${GREEN}✓${NC} $file"
    else
        echo -e "  ${RED}✗${NC} $file ${RED}(MISSING!)${NC}"
        MISSING_FILES=$((MISSING_FILES + 1))
    fi
done
echo ""

if [ $MISSING_FILES -gt 0 ]; then
    print_warning "$MISSING_FILES important file(s) are missing!"
    echo ""
fi

# Step 6: Show summary
print_step "Summary:"
echo ""
echo -e "  📦 Submission file created: ${GREEN}$OUTPUT_FILE${NC}"
echo -e "  📂 Location: ${BLUE}$(pwd)/${OUTPUT_FILE}${NC}"
echo ""

# Step 7: Preview some contents
print_step "Preview (first 15 items):"
echo ""
unzip -l "$OUTPUT_FILE" 2>/dev/null | head -17 | tail -15
echo "  ..."
echo ""

# Step 8: Final checklist
print_step "Checklist Before Submission:"
echo ""
echo "  [ ] README.md contains project overview"
echo "  [ ] SETUP.md has installation instructions"
echo "  [ ] No .env.local (contains secrets)"
echo "  [ ] No node_modules (too large)"
echo "  [ ] No .git (version control history)"
echo "  [ ] File size is reasonable (< 50MB)"
echo ""

# Final message
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  ✨ Packaging Complete!${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  Next steps:"
echo -e "  1. Verify the zip file: ${YELLOW}unzip -l $OUTPUT_FILE${NC}"
echo -e "  2. Test extraction: ${YELLOW}unzip $OUTPUT_FILE -d test-extract${NC}"
echo -e "  3. Submit: ${YELLOW}$OUTPUT_FILE${NC}"
echo ""
print_success "Done! 🎉"
echo ""
