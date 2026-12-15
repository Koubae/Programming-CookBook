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


# ---------------------------------
#   Creating a change
# --------------------------------
# Scaffold the change folder (empty artifacts)
# OR let the agent do it: the propose skill wraps this + generates
# proposal.md, design.md, tasks.md, and delta specs in one step.
# Trigger: "/openspec-propose ..." or just ask the agent to propose a change.
openspec new change add-new-feature-xyz --description "New Feature XYZ epic"

# ---------------------------------
#   Creating a change
# --------------------------------
# Where am I? — artifact completion status for the change
openspec status --change add-new-feature-xyz
openspec status --change add-new-feature-xyz --json        # machine-readable
# Read the change
openspec show add-new-feature-xyz                          # markdown view
openspec show add-new-feature-xyz --deltas-only            # just spec deltas
openspec show add-new-feature-xyz --diff                   # per-requirement diffs


# What should the agent do next? — enriched instructions for apply/archive
openspec instructions apply --change add-new-feature-xyz
openspec instructions apply --change add-new-feature-xyz --json
openspec instructions archive --change add-new-feature-xyz

# Validate before committing
openspec validate add-new-feature-xyz
openspec validate --changes        # all active changes
openspec validate --all            # changes + specs
 
# Health check / working context
openspec doctor
openspec context                   # prints the agent brief for this root

# Merge delta specs into openspec/specs/ and archive the change
openspec archive add-new-feature-xyz
openspec archive add-new-feature-xyz --yes        # non-interactive
openspec archive add-new-feature-xyz --skip-specs # doc/tooling-only changes

# Pre-commit check: archived changes must have all tasks completed
openspec validate --archived

# 1. openspec-explore         (optional — clarify questions for their slice)
# 2. openspec-update-change   (expand THEIR tasks.md rows + deepen design.md/proposal for their ticket)
# 3. openspec-apply-change    (implement the tasks, check them off)
# 4. openspec-sync-specs      (optional — only if they want deltas merged early; usually skip)
# 5. openspec-archive-change  (NOT per-ticket — once, after ALL epic tickets land)


# Step 1 (optional): Explore the idea before committing to artifacts
#   Talk to the agent. No files are created. Use this to think through
#   open questions, clarify scope, or investigate the codebase.
openspec-explore "add-new-feature-xyz on-demand simple flow"
 
# Step 2: Propose the change — creates everything in one shot
#   The agent runs `openspec new change <name>` internally, then generates:
#     proposal.md   — why + what + capabilities
#     design.md     — how (architecture decisions)
#     specs/        — delta specs per capability (behavioral requirements)
#     tasks.md      — implementation task list
openspec-propose "add-new-feature-xyz: on-demand WoL for device-sense-service"

# New developer — picking up their Jira ticket
# Step 1: Read the current state of the change
openspec status --change add-add-new-feature-xyz          # CLI — no skill for this
openspec show add-add-new-feature-xyz                     # CLI — read the artifacts

# Step 2 (optional): Explore before touching anything
#   Think through their slice — questions about the DB schema, proxy rules, etc.
openspec-explore "how should wol_operations table handle row claiming?"

# Step 3: Update the change artifacts for their ticket
#   Deepens THEIR tasks in tasks.md, adds DB schema detail to design.md,
#   refines their slice of proposal.md if needed. Keeps artifacts coherent.
#   Does NOT edit code — planning only.
openspec-update-change "expand task 1.2 (ADP-12354) with wol_operations schema details"

# Step 4: Implement their tasks
#   The agent reads tasks.md, works through unchecked items, checks them off.
openspec-apply-change "apply add-add-new-feature-xyz"

# Step 5: Validate before pushing
openspec validate add-add-new-feature-xyz                 # CLI — no skill for this


# CLI fallback (when no skill applies or for scripting)

openspec status --change add-new-feature-xyz           # what's done/pending
openspec show add-new-feature-xyz                        # read artifacts
openspec instructions apply --change add-new-feature-xyz  # what apply will do
openspec validate add-new-feature-xyz                    # before pushing
openspec archive add-new-feature-xyz                      # only at epic end