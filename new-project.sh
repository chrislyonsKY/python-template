#!/usr/bin/env bash
# =============================================================================
# new-project.sh — chrislyonsKY Python Project Initializer
#
# Usage:
#   ./new-project.sh
#
# Interactively prompts for project details, then:
#   1. Creates a new project directory from this template
#   2. Replaces all {{placeholders}} throughout the repo
#   3. Renames the src/{{package_name}}/ directory to the real package name
#   4. Initializes a git repo with an initial commit
#   5. Prints next steps
#
# Requirements: bash 4+, git, sed, find
# =============================================================================

set -euo pipefail

# ── Colors ───────────────────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
RESET='\033[0m'

# ── Template root (directory containing this script) ─────────────────────────
TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ── Helpers ───────────────────────────────────────────────────────────────────
print_header() {
    echo ""
    echo -e "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo -e "${CYAN}${BOLD}  chrislyonsKY — New Python Project${RESET}"
    echo -e "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo ""
}

prompt() {
    local var_name="$1"
    local prompt_text="$2"
    local default="${3:-}"
    local value

    if [[ -n "$default" ]]; then
        read -rp "$(echo -e "${BOLD}${prompt_text}${RESET} [${YELLOW}${default}${RESET}]: ")" value
        value="${value:-$default}"
    else
        while true; do
            read -rp "$(echo -e "${BOLD}${prompt_text}${RESET}: ")" value
            [[ -n "$value" ]] && break
            echo -e "${RED}  ✗ Required. Please enter a value.${RESET}"
        done
    fi

    printf -v "$var_name" '%s' "$value"
}

to_snake_case() {
    echo "$1" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/_/g' | sed 's/__*/_/g' | sed 's/^_//;s/_$//'
}

to_kebab_case() {
    echo "$1" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | sed 's/^-//;s/-$//'
}

to_pascal_case() {
    echo "$1" | sed 's/[-_]/ /g' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) substr($i,2)} 1' | sed 's/ //g'
}

to_upper_snake() {
    echo "$1" | tr '[:lower:]' '[:upper:]' | sed 's/[^A-Z0-9]/_/g'
}

# ── Collect inputs ────────────────────────────────────────────────────────────
print_header

echo -e "Answer a few questions to initialize your project.\n"

prompt PROJECT_DISPLAY_NAME   "Project display name (e.g. 'AbovePy')"
prompt ONE_LINE_DESC          "One-line description"
prompt PYTHON_VERSION         "Minimum Python version" "3.11"
prompt KEY_FRAMEWORKS         "Key frameworks/deps (for CLAUDE.md header, e.g. 'httpx · rasterio · pystac-client')"
prompt SCOPE_DESCRIPTION      "Scope in one phrase (for CONTRIBUTING.md, e.g. 'focused data access library')"
prompt AUTHOR_EMAIL           "Author email" "chris.lyons@ky.gov"

# Derive all naming variants
PACKAGE_NAME="$(to_snake_case "$PROJECT_DISPLAY_NAME")"
REPO_NAME="$(to_kebab_case "$PROJECT_DISPLAY_NAME")"
PASCAL_NAME="$(to_pascal_case "$PROJECT_DISPLAY_NAME")"
UPPER_SNAKE="$(to_upper_snake "$PACKAGE_NAME")"
PYTHON_VERSION_NODOT="${PYTHON_VERSION//./}"

# ── Confirmation ──────────────────────────────────────────────────────────────
echo ""
echo -e "${CYAN}${BOLD}── Derived values ──────────────────────────────${RESET}"
echo -e "  Display name  : ${BOLD}${PROJECT_DISPLAY_NAME}${RESET}"
echo -e "  Package name  : ${YELLOW}${PACKAGE_NAME}${RESET}   (import name)"
echo -e "  Repo name     : ${YELLOW}${REPO_NAME}${RESET}       (GitHub repo slug)"
echo -e "  Class prefix  : ${YELLOW}${PASCAL_NAME}${RESET}     (exception classes, etc.)"
echo -e "  Env var prefix: ${YELLOW}${UPPER_SNAKE}${RESET}     (env vars)"
echo -e "  Python min    : ${YELLOW}${PYTHON_VERSION}${RESET}"
echo ""

read -rp "$(echo -e "${BOLD}Create project '${REPO_NAME}'? [y/N]: ${RESET}")" confirm
if [[ "${confirm,,}" != "y" ]]; then
    echo "Aborted."
    exit 0
fi

# ── Destination directory ─────────────────────────────────────────────────────
DEST_DIR="$(dirname "$TEMPLATE_DIR")/${REPO_NAME}"

if [[ -d "$DEST_DIR" ]]; then
    echo -e "${RED}Error: Directory '$DEST_DIR' already exists.${RESET}"
    exit 1
fi

echo ""
echo -e "${CYAN}Creating project at: ${BOLD}${DEST_DIR}${RESET}"

# ── Copy template ──────────────────────────────────────────────────────────────
cp -r "$TEMPLATE_DIR" "$DEST_DIR"

# Remove this script from the new project (it's a meta-tool, not part of the project)
rm -f "$DEST_DIR/new-project.sh"

# Remove the template-level .git if it exists (shouldn't, but safety net)
rm -rf "$DEST_DIR/.git"

# ── Rename src/{{package_name}}/ → src/<real_package>/ ───────────────────────
TEMPLATE_PKG_DIR="$DEST_DIR/src/{{package_name}}"
REAL_PKG_DIR="$DEST_DIR/src/${PACKAGE_NAME}"

if [[ -d "$TEMPLATE_PKG_DIR" ]]; then
    mv "$TEMPLATE_PKG_DIR" "$REAL_PKG_DIR"
fi

# ── Sed replacement function ──────────────────────────────────────────────────
# Cross-platform: use gsed on macOS if available, fall back to sed
SED_CMD="sed"
if command -v gsed &>/dev/null; then
    SED_CMD="gsed"
fi

replace_in_file() {
    local file="$1"
    # All placeholder substitutions in one pass
    $SED_CMD -i \
        -e "s|{{ProjectName}}|${PASCAL_NAME}|g" \
        -e "s|{{project-name}}|${REPO_NAME}|g" \
        -e "s|{{package-name}}|${REPO_NAME}|g" \
        -e "s|{{package_name}}|${PACKAGE_NAME}|g" \
        -e "s|{{repo-name}}|${REPO_NAME}|g" \
        -e "s|{{PROJECT_NAME}}|${PROJECT_DISPLAY_NAME}|g" \
        -e "s|{{ONE_LINE_DESCRIPTION}}|${ONE_LINE_DESC}|g" \
        -e "s|{{PYTHON_VERSION_NODOT}}|${PYTHON_VERSION_NODOT}|g" \
        -e "s|{{PYTHON_VERSION}}|${PYTHON_VERSION}|g" \
        -e "s|{{KEY_FRAMEWORKS}}|${KEY_FRAMEWORKS}|g" \
        -e "s|{{PACKAGE_NAME}}|${UPPER_SNAKE}|g" \
        -e "s|{{SCOPE_DESCRIPTION}}|${SCOPE_DESCRIPTION}|g" \
        -e "s|chris\.lyons@ky\.gov|${AUTHOR_EMAIL}|g" \
        "$file"
}

# ── Walk all text files and apply replacements ────────────────────────────────
echo -e "  Replacing placeholders..."

while IFS= read -r -d '' file; do
    # Skip binary files, images, git internals
    if file "$file" | grep -qE 'text|empty'; then
        replace_in_file "$file"
    fi
done < <(find "$DEST_DIR" \
    -not -path "*/.git/*" \
    -not -name "*.png" \
    -not -name "*.jpg" \
    -not -name "*.gif" \
    -not -name "*.ico" \
    -not -name "*.woff*" \
    -not -name "*.ttf" \
    -type f \
    -print0)

# ── Initialize git repo ───────────────────────────────────────────────────────
echo -e "  Initializing git repository..."
cd "$DEST_DIR"
git init -q
git add .
git commit -q -m "chore: initialize ${REPO_NAME} from chrislyonsKY template"

# ── Done ──────────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo -e "${GREEN}${BOLD}  ✓ Project created: ${REPO_NAME}${RESET}"
echo -e "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""
echo -e "${BOLD}Next steps:${RESET}"
echo ""
echo -e "  ${CYAN}1.${RESET} cd ${REPO_NAME}"
echo -e "  ${CYAN}2.${RESET} pip install -e '.[dev]'"
echo -e "  ${CYAN}3.${RESET} Fill in TODOs in CLAUDE.md, ai-dev/spec.md, ai-dev/architecture.md"
echo -e "  ${CYAN}4.${RESET} Update pyproject.toml dependencies for your project"
echo -e "  ${CYAN}5.${RESET} Create GitHub repo: gh repo create chrislyonsKY/${REPO_NAME} --public"
echo -e "  ${CYAN}6.${RESET} git remote add origin git@github.com:chrislyonsKY/${REPO_NAME}.git"
echo -e "  ${CYAN}7.${RESET} git push -u origin main"
echo ""
echo -e "${YELLOW}TODOs remaining in your new project:${RESET}"
grep -rn "TODO" "$DEST_DIR" \
    --include="*.md" --include="*.toml" --include="*.py" --include="*.yml" \
    --exclude-dir=".git" \
    -l 2>/dev/null | sed "s|${DEST_DIR}/|  • |" || true
echo ""
