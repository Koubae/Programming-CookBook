# OpenSpec 



Relevant docs:

-   Main documentation: <https://openspec.dev/>
-   Quickstart: <https://openspec.dev/docs/quickstart>
-   CLI reference: <https://openspec.dev/docs/cli>
-   `spec-driven` schema used by this repo: <https://openspec.dev/docs/schemas/spec-driven>
-   GitHub repository: <https://github.com/Fission-AI/openspec>

### Video Tutorial

* [Beginner's Guide to Spec-Driven Development (SDD) With OpenSpec](https://www.youtube.com/watch?v=9MImID9o8MQ&t=383s)



# Docs

-   **`openspec/specs/`** = the **current accepted specification** of the system: “how the service is expected to behave now.”
-   **`openspec/changes/`** = **proposed or in-progress changes** to that specification: “what we want to change, why, how, and what implementation work is needed.”



## Folder Structure

In practice: **read `specs/` to understand current behavior; read active `changes/` to understand what is being planned or built next.**


### `openspec/specs/`


This folder contains the **main, authoritative specs**, grouped by capability.

Each capability has a `spec.md` file describing requirements and scenarios. 

These files represent the behavior that has been accepted into the system’s baseline specification.

---- 


###  `openspec/changes/`

This folder contains **change proposals**. Each subfolder is one logical change, for example:

A change folder usually contains:

-   `proposal.md` — why the change exists and what will change
-   `design.md` — implementation design, decisions, risks, trade-offs
-   `tasks.md` — implementation checklist
-   `specs/<capability>/spec.md` — the **delta spec**: requirements this change adds, modifies, or removes
-   `.openspec.yaml` — OpenSpec metadata
  

lifecycle is:

```bash
idea
  ↓
openspec/changes/my-change/       proposal + design + delta specs + tasks
  ↓ implementation/review
openspec archive
  ↓
openspec/specs/                   updated current truth
openspec/changes/archive/...      historical record

```

## Terminology

* Spec-Driven Development (SDD)
* Capabilit: A self-contained area of system behavior (like user-auth) described in its own living spec file, `openspec/specs/<capability>/spec`.md.
* artifact: One of the documents created inside a change folder to plan and describe that change.
  The default workflow produces four artifacts, in order: `proposal → specs → design → tasks`.
  Example of artifacts: `proposal, specs, design, tasks`