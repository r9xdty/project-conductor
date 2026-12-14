#!/usr/bin/env bash
# Self-contained demo: builds a throwaway HOME with 60 fake skills and runs a full
# project-conductor session. It never touches your real skills.
# Record it:  vhs docs/demo.tape      (or: asciinema rec -c scripts/demo.sh)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
export CONDUCTOR_HOME="$WORK/home" CLAUDE_CONFIG_DIR="$WORK/home/.claude"
mkdir -p "$WORK/home/.claude/skills" "$WORK/home/.codex" "$WORK/app"
git -C "$WORK/app" init -q

skill() { mkdir -p "$WORK/home/.claude/skills/$1"; printf -- '---\nname: %s\ndescription: %s\n---\n' "$1" "$2" > "$WORK/home/.claude/skills/$1/SKILL.md"; }
skill brainstorming "Explore intent, requirements and design before building anything."
skill writing-plans "Write a step-by-step implementation plan before touching code."
skill fastapi-pro "Build FastAPI REST backends with async SQLAlchemy, Pydantic models and Postgres migrations."
skill postgres-tuning "Design Postgres schemas, indexes and queries; explain plans and fix slow queries."
skill react-ui "Build React components with Tailwind, accessible markup and responsive layouts."
skill playwright-e2e "Write and debug end-to-end browser tests with Playwright."
skill docker-deploy "Containerize apps with Docker and deploy them with CI pipelines."
for i in $(seq 1 53); do
  skill "extra-skill-$i" "Example library skill number $i with a typical one-paragraph description that every agent session would otherwise load into context, even when the project never needs it."
done

C() { echo; echo "\$ project-conductor $*"; node "$ROOT/bin/conductor.js" --project "$WORK/app" "$@"; sleep "${DEMO_PAUSE:-1}"; }
cd "$WORK/app"
C status
C ingest | sed -n '1,7p;$p'
C ingest --apply | sed -n '1,3p;$p'
C measure
C set-phase backend --order 0 --goal "API and database" --skills fastapi-pro,postgres-tuning --pool docker-deploy --scanned
C set-phase frontend --order 1 --goal "UI" --skills react-ui,playwright-e2e --scanned
C phase backend
C measure
C phase frontend
echo; echo "\$ ls .claude/skills"; ls "$WORK/app/.claude/skills"
C doctor
C off
C restore
