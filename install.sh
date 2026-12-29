#!/bin/sh
# Installs mobile design and build skills from their authors' own repos.
set -e
add() { repo=$1; shift; npx -y skills add "$repo" --skill "$@" -g -a claude-code -a codex -y </dev/null; }

# Design
add ceorkm/mobile-app-ui-design mobile-app-ui-design
add wshobson/agents mobile-ios-design
add CarlosZiegler/apple-hig-skills '*'
add dylantarre/animation-principles mobile-touch
add miqdadbadjuber/anti-slop antislop-layoutmobile

# Build (includes all of Emil Kowalski's skills)
add vercel-labs/agent-skills vercel-react-native-skills
add emilkowalski/skills '*'

# Expo (Claude Code plugin)
if command -v claude >/dev/null; then
  claude plugin install expo@claude-plugins-official
fi
