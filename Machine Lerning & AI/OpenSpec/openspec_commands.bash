# ---------------------------------
#   Initialize in current repo
# ---------------------------------

# Check version
# 1. Check CLI version and available init options
which openspec
openspec --version          # -> 1.13.2
openspec init --help        # shows tool ids: claude, devin, agents, etc.
 
# 2. Initialize in the repo root
cd /home/fb/workspace/services/device-sense-service
openspec init --tools claude,devin,agents
openspec init --tools claude,devin,agents --no-animation

# to update
openspec update                        # refresh generated files after CLI upgrades

# Other useful variants:
openspec init                          # interactive tool picker
openspec init --tools none             # openspec/ structure only, no tool files
openspec init --scope project --tools claude   # v2-style project-scope skills (keep in repo)
openspec init --tools all              # set up every supported tool

# https://openspec.dev/docs/setup#install-the-skills-once-for-every-project
# Install the skills once for every project
# New projects use the skills on your machine. To add a tool later, run:
openspec init --scope global --tools claude
