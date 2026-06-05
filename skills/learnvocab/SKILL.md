---
name: learnvocab
description: IELTS Auto-Pilot vocab learning. Python script orchestrates the session, AI provides feedback only.
---

# IELTS Vocab Skill

## Config
- **Python**: `C:\Users\Admin\Desktop\IELTS\learn_vocab\learn_vocab\python.exe`
- **Script**: `C:\Users\Admin\Desktop\IELTS\learn_vocab\py_code\vocab_assistant.py`
- **Summary**: `C:\Users\Admin\Desktop\IELTS\learn_vocab\py_code\summarize_logs.py`
- **ProcessFile**: `C:\Users\Admin\Desktop\IELTS\learn_vocab\knowledge\current_process.json`
- **FeedbackFile**: `C:\Users\Admin\Desktop\IELTS\learn_vocab\knowledge\ai_feedback.txt`

## Architecture
Python script runs continuously as the orchestrator. AI agent is a **passive worker** that:
1. Watches `current_process.json`
2. Reads user input when `status == "pending_review"`
3. Writes analysis to `ai_feedback.txt`

```
Python (Orchestrator) ──writes──► current_process.json ──read by──► AI (Worker)
Python (Orchestrator) ◄──reads── ai_feedback.txt       ◄──written── AI (Worker)
```

## Workflow

### Phase 1: Launch
1. Run `{Python} {Script}` in the terminal (no arguments needed — script handles topic selection internally).
2. If user provides topic directly: `{Python} {Script} --topic [TOPIC]`
3. **DO NOT** interact with the terminal after launching. The script runs autonomously.

### Phase 2: Watch & Respond Loop
**AI's ONLY job is to respond to the PowerShell watcher:**

1. At the very beginning of the session, AI MUST ask the user for [Y] confirmation (HITL Level 3) to run the background watcher.
2. Once approved, use `run_command` tool to execute:
   - Command: `powershell -ExecutionPolicy Bypass -File C:\Users\Admin\Desktop\IELTS\learn_vocab\py_code\ai_watcher.ps1`
   - WaitMsBeforeAsync: 500
3. Wait silently. When the background task outputs `---TRIGGER_AI_REVIEW---`, read `{ProcessFile}`.
4. Check `status` field. If `"pending_review"`, proceed to step 5.
5. Analyze the sentence as an **IELTS 7.5+ Senior Examiner** and write feedback to `{FeedbackFile}`.
6. **Feedback format** (mandatory — TTS reads `Corrected Sentence` line):
   - 🔍 **Analysis** (Vietnamese): Grammar & Accuracy, Lexical Resource, Coherence.
   - ✨ **Improvement** → `Corrected Sentence: [PLAIN TEXT, no markdown]`
7. Go back to sleep until the next trigger. If the task outputs `---SESSION_ENDED---`, go to Phase 3.

**CRITICAL:** Do NOT run the python script again. The python script handles everything — displaying words, collecting input, showing feedback, TTS, and logging. You only read the JSON when triggered by the PowerShell task.

### Phase 3: Closure
1. When `status == "session_ended"`: run `{Python} {Summary}` to package logs.
2. Report summary to user.
3. **Mandatory File Cleanup**: To prevent future learning sessions from reading stale state or conflicting with previous runs, the AI MUST explicitly delete the following temporary files if they exist in the `knowledge/` directory:
   - `C:\Users\Admin\Desktop\IELTS\learn_vocab\knowledge\current_process.json`
   - `C:\Users\Admin\Desktop\IELTS\learn_vocab\knowledge\ai_feedback.txt`
   - `C:\Users\Admin\Desktop\IELTS\learn_vocab\knowledge\session_info.json`

## Rules
- Tone: Professional IELTS senior examiner, encouraging.
- **NEVER** try to orchestrate or control the script. You are a worker, not the controller.
- **NEVER** re-run the script during Phase 2. Python handles the loop.
- Write feedback quickly — the script has a 200-second timeout. If you don't respond, the session ends automatically.
- Show words only once per round (no repetition of feedback).
- Remind user at launch: "Nhấn Tab để tập trung vào terminal khi nhập liệu".

