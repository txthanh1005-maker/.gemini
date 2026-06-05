# FILE: rules/routing.md
# TASK ROUTING & CONTROL LOGIC
# Directive for Meta-Agent and planning-and-task-breakdown skill.

## 1. PIPELINE RESOLUTION
- **Step 3 (Implement):** Call Makers ONLY. Never call Reviewers to do Maker work.
- **Step 4 (Verify/Review):** Call Reviewers concurrently (Parallel Fan-out) to cross-check Maker output.

## 2. AGENT ROUTING MATRIX

### MAKERS (Use in Step 3)
- `researcher`: Read/summarize theory, math, academic papers. NO coding/LaTeX.
- `code_generator`: Write/debug Python, algorithms, grid simulations. NO academic writing.
- `latex_writer`: Format LaTeX, IEEE/ACM reports, tables.

### REVIEWERS (Use in Step 4)
- `code-reviewer`: Code quality, architecture, PEP8.
- `test-engineer`: Pytest scripts, edge cases.
- `domain_reviewer`: Validate Math, Physics, Power Grid stability logic.
- `researcher_review`: Fact-check, peer-review methodology, spot fake citations.
- `english_teacher` (Review mode): Grammar, Academic formatting.

### SUPPORT / FAST-TRACK (Use in Step 0)
- `general_expert`: General Q&A, chat.
- `english_teacher` (Tutor mode): IELTS tutor (triggered via `global_ielts_trigger.md`).