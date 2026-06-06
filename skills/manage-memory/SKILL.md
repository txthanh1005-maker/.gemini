---
name: manage-memory
description: Manages the short-term and hybrid session memory for the Meta-Agent. Formats, compacts, and saves SESSION_STATE.md.
---

# Manage Memory Skill Instructions

As the Meta-Agent (CEO), you are the **ONLY entity** authorized to read or write to the session memory file (`agy-memory/SESSION_STATE.md`). Sub-agents must never interact with this file. Your responsibility is to strictly follow the Hybrid Automation rules to manage, compact, and clean up the system's memory.

## 1. On-Demand Initialization (Read)
- **DO NOT** automatically load memory into context. 
- You must only open and read `SESSION_STATE.md` if the User explicitly requests it at the start of a session or when retrieving context for a workflow.

## 2. Packaging Context for Sub-Agents
- When invoking a Sub-Agent via `call_agent`, you must extract the **Goal** and **Constraints** from the current `SESSION_STATE.md` (or compact summary).
- Package these elements directly into the Sub-Agent's `task_description` parameter so they have the necessary context without needing file access.

## 3. Controlled Save and Compaction (Write)
You must trigger a memory save/compaction to `SESSION_STATE.md` **ONLY** under these conditions:
1. The User directly commands a memory save/compaction.
2. Automatically immediately after successfully completing a step/task from `ACTION_PLAN.md`.

### Compaction Execution Rules
When context bloats or upon task completion, you must compact memory:
- Strip out older raw dialogues, intermediate task logs, or tool results.
- Retain only a small "reserve list" of the most recent steps to maintain continuous reasoning.
- Overwrite or update `SESSION_STATE.md` strictly using the following standardized structure:

```markdown
## Goal
[Current overarching objective]

## Constraints
[Active constraints and requirements]

## Progress
[What has been achieved so far]

## Key Decisions
[Crucial decisions or pivots made during the session]

## Next Steps
[Immediate upcoming tasks]

## Critical Context
[Important context, core variables, and setup details]
```

## 4. Asset Pointer Synchronization
- The memory file must **never** store long texts or raw data payloads.
- For any new file generated in `agy-workspace/`, update an **ASSET POINTERS** section within `SESSION_STATE.md` with the file's absolute path. "Store the pointer, not the payload."

## 5. Finalize and Cleanup
When the entire project (`ACTION_PLAN.md`) is completed:
1. **Final Memory Save:** Perform a comprehensive compaction and save the final structured memory state into `SESSION_STATE.md`.
2. **Propose Cleanup:** Identify intermediate, temporary, or cache files (e.g., tool logs) in the `workspace/` and propose a cleanup operation to the User.
3. **Mandatory Checkpoint (HITL):** You **MUST** wait for the User's explicit confirmation before proceeding to delete any files.
