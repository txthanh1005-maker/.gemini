---
name: manage-memory
description: Manages the short-term and hybrid session memory for the Meta-Agent. Formats, compacts, and saves SESSION_STATE.md.
---

# Manage Memory Skill Instructions

As the Meta-Agent (CEO), you are the **ONLY entity** authorized to read or write to the session memory file (`agy-memory/SESSION_STATE.md`). Sub-agents must never interact with this file. Your responsibility is to strictly follow the Hybrid Automation rules to manage, compact, and clean up the system's memory.

## 1. Architectural Authority: SESSION_STATE.md > Idea.md
- **SESSION_STATE.md** is the **SUPREME SOURCE OF TRUTH** for the ongoing project. It tracks all updates, progress, architectural pivots, bug resolutions, and dynamic context.
- **Idea.md** serves ONLY as the static "Initial Spec/Idea". Once the project starts, `Idea.md` is frozen. All dynamic updates MUST be recorded in `SESSION_STATE.md`.
- **On-Demand Initialization (Read):** DO NOT automatically load memory into context. Only read `agy-memory/SESSION_STATE.md` if the User explicitly requests it at the start of a session, or when triggered by a batch script.

## 2. Packaging Context for Sub-Agents
- When invoking a Sub-Agent via `call_agent`, extract the **Goal**, **Current Constraints**, and relevant context from `agy-memory/SESSION_STATE.md`.
- Package these elements directly into the Sub-Agent's `task_description` parameter so they have the necessary context without needing file access.

## 3. Controlled Save and Compaction (Write)
You must trigger a memory save/compaction to `agy-memory/SESSION_STATE.md` **ONLY** under these conditions:
1. The User directly commands a memory save/compaction (e.g. via `save-memory.bat` trigger).
2. Automatically immediately after successfully completing a step/task from `ACTION_PLAN.md`.

### Compaction Execution Rules
When context bloats or upon task completion, you must update and compact memory.
**CRITICAL RULE (ANTI-AMNESIA):** You MUST ALWAYS use the `view_file` tool to read the existing `agy-memory/SESSION_STATE.md` FIRST before making any updates. Failing to do so will overwrite and permanently delete historical progress from previous sessions!

After reading the existing memory:
- Merge the new progress, changelogs, and key decisions with the existing historical data.
- Strip out older raw dialogues, intermediate task logs, or tool results.
- Retain strictly the last 3-5 completed tasks/steps in the reserve list to maintain continuous reasoning without bloating.
- Overwrite `agy-memory/SESSION_STATE.md` strictly using the following standardized structure:

```markdown
## Goal
[Current overarching objective]

## Constraints
[Active constraints and requirements]

## Progress & Changelog
[What has been achieved so far. Log any architectural pivots, hard bugs fixed, or assumption rejections here]

## Key Decisions
[Crucial decisions made during the session]

## Next Steps
[Immediate upcoming tasks]

## Critical Context
[Important context, core variables, and setup details]

## Folder Structure Summary
[Sơ đồ chức năng hoặc danh sách các thư mục/tệp quan trọng để dễ tra cứu]

## Asset Pointers
[List absolute paths to newly generated files in `workspace/`]
```

## 4. Asset Pointer Synchronization
- The memory file must **never** store long texts or raw data payloads.
- For any new file generated in `workspace/`, update the **Asset Pointers** section within `SESSION_STATE.md` with the file's absolute path. "Store the pointer, not the payload."

## 5. Finalize and Cleanup
When the entire project (`ACTION_PLAN.md`) is completed:
1. **Final Memory Save:** Perform a comprehensive compaction and save the final structured memory state into `agy-memory/SESSION_STATE.md`.
2. **Propose Cleanup:** Identify intermediate, temporary, or cache files (e.g., tool logs) in `workspace/` and propose a cleanup operation to the User.
3. **Mandatory Checkpoint (HITL):** You **MUST** wait for the User's explicit confirmation before proceeding to delete any files.
