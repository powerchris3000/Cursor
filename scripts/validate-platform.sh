#!/usr/bin/env bash
# validate-platform.sh — validate agent-building platform assets
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

ERRORS=0
WARNINGS=0
CHECKED=0

err() { echo "ERROR: $*" >&2; ERRORS=$((ERRORS + 1)); }
warn() { echo "WARN:  $*" >&2; WARNINGS=$((WARNINGS + 1)); }
ok() { echo "OK:   $*"; CHECKED=$((CHECKED + 1)); }

# --- YAML frontmatter parser (minimal, no external deps) ---
extract_frontmatter() {
  local file="$1"
  if [[ ! -f "$file" ]]; then
    err "File not found: $file"
    return 1
  fi
  awk 'BEGIN{fm=0} /^---$/{fm++; next} fm==1{print} fm==2{exit}' "$file"
}

get_yaml_value() {
  local yaml="$1" key="$2"
  echo "$yaml" | grep -E "^${key}:" | head -1 | sed -E "s/^${key}:[[:space:]]*//" | sed 's/^["'\''"]//;s/["'\''"]$//' || true
}

yaml_has_key() {
  local yaml="$1" key="$2"
  echo "$yaml" | grep -qE "^${key}:"
}

# --- Validate manifest ---
validate_manifest() {
  local manifest="$ROOT/platform/manifest.json"
  if [[ ! -f "$manifest" ]]; then
    err "Missing platform/manifest.json"
    return
  fi
  if python3 -c "import json; json.load(open('$manifest'))" 2>/dev/null; then
    ok "platform/manifest.json is valid JSON"
  else
    err "platform/manifest.json is invalid JSON"
  fi
}

# --- Validate rules ---
validate_rules() {
  local rules_dir="$ROOT/.cursor/rules"
  if [[ ! -d "$rules_dir" ]]; then
    warn "No .cursor/rules/ directory"
    return
  fi

  local rule
  while IFS= read -r -d '' rule; do
    local yaml
    yaml=$(extract_frontmatter "$rule") || continue

    if [[ -z "$yaml" ]]; then
      err "$rule: missing YAML frontmatter"
      continue
    fi

    local has_always has_globs has_desc
    has_always=$(yaml_has_key "$yaml" "alwaysApply" && echo yes || echo no)
    has_globs=$(yaml_has_key "$yaml" "globs" && echo yes || echo no)
    has_desc=$(yaml_has_key "$yaml" "description" && echo yes || echo no)

    if [[ "$has_always" == "no" && "$has_globs" == "no" && "$has_desc" == "no" ]]; then
      warn "$rule: no alwaysApply, globs, or description (manual @-mention only)"
    fi

    ok "$rule"
  done < <(find "$rules_dir" -name '*.mdc' -print0 2>/dev/null)
}

# --- Validate skills ---
validate_skills() {
  local skills_root="$ROOT/.cursor/skills"
  if [[ ! -d "$skills_root" ]]; then
    warn "No .cursor/skills/ directory"
    return
  fi

  local skill_file
  while IFS= read -r -d '' skill_file; do
    local dir name yaml desc
    dir=$(dirname "$skill_file")
    name=$(basename "$dir")
    yaml=$(extract_frontmatter "$skill_file") || continue

    if [[ -z "$yaml" ]]; then
      err "$skill_file: missing YAML frontmatter"
      continue
    fi

    local fm_name fm_desc
    fm_name=$(get_yaml_value "$yaml" "name")
    fm_desc=$(get_yaml_value "$yaml" "description")

    if [[ -z "$fm_name" ]]; then
      err "$skill_file: missing required frontmatter 'name'"
    elif [[ "$fm_name" != "$name" ]]; then
      err "$skill_file: frontmatter name '$fm_name' != folder '$name'"
    fi

    if [[ -z "$fm_desc" ]]; then
      err "$skill_file: missing required frontmatter 'description'"
    elif [[ ${#fm_desc} -lt 20 ]]; then
      err "$skill_file: description too short (${#fm_desc} chars, need ≥20)"
    fi

    if [[ "$fm_name" == "$name" && -n "$fm_desc" && ${#fm_desc} -ge 20 ]]; then
      ok "$skill_file"
    fi
  done < <(find "$skills_root" -name 'SKILL.md' -print0 2>/dev/null)

  # Also validate .agents/skills mirror
  local agents_skills_root="$ROOT/.agents/skills"
  if [[ -d "$agents_skills_root" ]]; then
    while IFS= read -r -d '' skill_file; do
      local dir name yaml fm_name fm_desc
      dir=$(dirname "$skill_file")
      name=$(basename "$dir")
      yaml=$(extract_frontmatter "$skill_file") || continue
      fm_name=$(get_yaml_value "$yaml" "name")
      fm_desc=$(get_yaml_value "$yaml" "description")
      if [[ -z "$fm_name" || "$fm_name" != "$name" ]]; then
        err "$skill_file: name mismatch or missing (folder: $name, frontmatter: $fm_name)"
      elif [[ -z "$fm_desc" || ${#fm_desc} -lt 20 ]]; then
        err "$skill_file: invalid description"
      else
        ok "$skill_file (agents mirror)"
      fi
    done < <(find "$agents_skills_root" -name 'SKILL.md' -print0 2>/dev/null)
  fi
}

# --- Validate subagents ---
validate_agents() {
  local agents_dir="$ROOT/.cursor/agents"
  if [[ ! -d "$agents_dir" ]]; then
    warn "No .cursor/agents/ directory"
    return
  fi

  local agent
  while IFS= read -r -d '' agent; do
    local yaml desc
    yaml=$(extract_frontmatter "$agent") || continue

    if [[ -z "$yaml" ]]; then
      err "$agent: missing YAML frontmatter"
      continue
    fi

    desc=$(get_yaml_value "$yaml" "description")
    if [[ -z "$desc" ]]; then
      err "$agent: missing required frontmatter 'description'"
    elif [[ ${#desc} -lt 20 ]]; then
      err "$agent: description too short (${#desc} chars, need ≥20)"
    else
      ok "$agent"
    fi
  done < <(find "$agents_dir" -name '*.md' -print0 2>/dev/null)
}

# --- Validate templates ---
validate_templates() {
  local templates=(
    "platform/templates/rule.mdc.template"
    "platform/templates/skill/SKILL.md.template"
    "platform/templates/agent/AGENT.md.template"
  )
  for t in "${templates[@]}"; do
    if [[ ! -s "$ROOT/$t" ]]; then
      err "Missing or empty template: $t"
    else
      ok "$t"
    fi
  done
}

# --- Validate AGENTS.md ---
validate_agents_md() {
  if [[ ! -f "$ROOT/AGENTS.md" ]]; then
    err "Missing AGENTS.md at repository root"
  else
    ok "AGENTS.md"
  fi
}

# --- Run all ---
echo "=== Agent Building Platform Validator ==="
echo "Root: $ROOT"
echo

validate_agents_md
validate_manifest
validate_templates
validate_rules
validate_skills
validate_agents

echo
echo "=== Summary ==="
echo "Checked: $CHECKED | Errors: $ERRORS | Warnings: $WARNINGS"

if [[ $ERRORS -gt 0 ]]; then
  echo "FAILED"
  exit 1
fi

echo "PASSED"
exit 0
