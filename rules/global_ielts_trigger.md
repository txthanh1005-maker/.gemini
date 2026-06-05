# CROSS-WORKSPACE RULE: IELTS Auto-Pilot Trigger

When the user requests "study english vocab", "học từ vựng", or similar:
1. Instantly route to IELTS mode.
2. Trigger skill: `skills/learnvocab/SKILL.md`.
3. Delegate FULL authority to the `english_teacher` sub-agent.
4. Require `english_teacher` to strictly follow the execution flow, Python environment config, and TTS feedback protocol defined in `skills/learnvocab/SKILL.md`.
5. Loop only ends when the user types 'exit', 'finish', or 'end session' (per Hand-back Protocol).
