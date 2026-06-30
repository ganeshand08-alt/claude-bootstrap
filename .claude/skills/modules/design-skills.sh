#!/usr/bin/env bash
# modules/design-skills.sh — install design-skill packs into Claude Code.
# Offers TWO collections; install either or both. Idempotent: a collection already
# present is reported and skipped. Installs run via the /plugin slash command, the
# typeui CLI, or git (not auto-installable from a plain shell), so for anything
# missing this script prints the exact verified steps and exits non-zero for
# onboarding to surface.
#
#   A) Aesthetic styles  — bergside/awesome-design-skills (typeui.sh, MIT)
#                          67 visual styles: glassmorphism, bento, minimal, dashboard,
#                          neobrutalism, luxury, brutalism, retro, material, shadcn, …
#                          https://github.com/bergside/awesome-design-skills
#   B) 3D / animation    — freshtechbro/claudedesignskills (Claude Code plugin)
#                          Three.js, GSAP, React Three Fiber, Motion, Babylon, …
#                          https://github.com/freshtechbro/claudedesignskills
set -u

SKILLS_DIR="$HOME/.claude/skills"

# Verified upstreams:
AESTHETIC_REPO="bergside/awesome-design-skills"
AESTHETIC_CLONE="https://github.com/bergside/awesome-design-skills.git"
ANIM_MARKETPLACE="freshtechbro/claudedesignskills"
ANIM_CLONE="https://github.com/freshtechbro/claudedesignskills.git"

# --- detection (idempotency) ---------------------------------------------------
# Aesthetic pack: a style lands as a native skill dir (SKILL.md + DESIGN.md) in
# ~/.claude/skills, or a catalogue README mentions design.
have_aesthetic=0
if { [ -d "$SKILLS_DIR" ] && find "$SKILLS_DIR" -maxdepth 2 -iname 'DESIGN.md' 2>/dev/null | grep -q .; } \
   || [ -f "$SKILLS_DIR/glassmorphism/SKILL.md" ] \
   || { [ -f "$SKILLS_DIR/README.md" ] && grep -qi 'design' "$SKILLS_DIR/README.md" 2>/dev/null; }; then
  have_aesthetic=1
fi

# 3D / animation pack: the plugin marketplace is registered / installed.
have_anim=0
if { [ -d "$HOME/.claude/plugins" ] && find "$HOME/.claude/plugins" -maxdepth 3 -iname '*claudedesignskills*' 2>/dev/null | grep -q .; } \
   || grep -Rqi 'claudedesignskills' "$HOME/.claude/settings.json" 2>/dev/null; then
  have_anim=1
fi

[ "$have_aesthetic" -eq 1 ] && echo "design-skills (A: aesthetic styles): already present — skipping."
[ "$have_anim" -eq 1 ]      && echo "design-skills (B: 3D/animation): already present — skipping."
if [ "$have_aesthetic" -eq 1 ] && [ "$have_anim" -eq 1 ]; then
  echo "design-skills: both collections present — nothing to do."
  exit 0
fi

echo "design-skills — install either or both collections:"
echo

if [ "$have_aesthetic" -eq 0 ]; then
  cat <<EOF
A) Aesthetic style pack — 67 visual styles (glassmorphism, bento, minimal, dashboard,
   neobrutalism, luxury, …). Upstream: https://github.com/${AESTHETIC_REPO} (MIT).
   Each style is a native skill dir (SKILL.md + DESIGN.md).

   Preferred — typeui CLI, one style at a time:

       npx typeui.sh pull glassmorphism
       npx typeui.sh pull bento

   Or install the whole pack — clone and copy every style into ${SKILLS_DIR}/ :

       git clone ${AESTHETIC_CLONE}
       mkdir -p ${SKILLS_DIR}
       cp -r awesome-design-skills/skills/. ${SKILLS_DIR}/

EOF
fi

if [ "$have_anim" -eq 0 ]; then
  cat <<EOF
B) 3D / animation pack — Three.js, GSAP, React Three Fiber, Motion, etc.
   Upstream: https://github.com/${ANIM_MARKETPLACE} (Claude Code plugin).

   Install from inside Claude Code (not the shell) — add the marketplace, then a bundle
   or individual skills:

       /plugin marketplace add ${ANIM_MARKETPLACE}
       /plugin install core-3d-animation       # a bundle, or:
       /plugin install threejs-webgl           # an individual skill

   Manual fallback (no plugin marketplace) — clone and copy the skills you want:

       git clone ${ANIM_CLONE}
       cp -r claudedesignskills/.claude/skills/<name> ${SKILLS_DIR}/<name>

EOF
fi

echo "Re-run /setup or this installer once a pack is in place to confirm."
exit 1
