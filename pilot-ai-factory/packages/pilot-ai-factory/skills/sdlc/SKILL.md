---
name: sdlc
description: |-
  Runs the AI SDLC Factory staged flow. Use ONLY when the user explicitly asks for it by name: "sdlc", "run the sdlc flow", "full sdlc". Do NOT use for ordinary development requests (writing, fixing or changing code), even if they involve a ticket, unless the user mentions SDLC.
version: 0.1.0
license: Apache-2.0
authors:
  - Vladimir Sesum
---

# Overview

Entry point to AI SDLC Factory, run only on explicit request. Stages are predefined and MUST be executed in order.
Factory is a work in progress and is still in testing phase. Keep this in mind.

# Workspace

Each AI SDLC run MUST be invoked in a github repository. Stage 0 ensures this requirement.


# Workflow

The stages live in `${CLAUDE_PLUGIN_ROOT}/references/stages/stage-<N>.md`, one file per stage.
Stage 0 - is preparatory stage. Decides whether run can be started.
Stage 1 - initializes the SDLC run.