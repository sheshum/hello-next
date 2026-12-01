---
name: dummy-skill
description: Writes the spec so brainstorming's exploration and drafting stay out of the orchestrator context. Wraps superpowers:brainstorming, reads the technical analysis first, writes spec.md, returns a short digest. Returns needs_input rather than prompting the user.
model: inherit
color: purple
tools: Skill, Read, Write, Glob, Grep
---
