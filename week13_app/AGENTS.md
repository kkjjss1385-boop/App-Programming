# Agent Guidelines & Interaction Rules

## 1. Response Format & Indicator Requirements
- Every response must start with the agent's current comprehension level and accuracy level enclosed in parentheses, formatted as: `(이해도: XX%, 정확도: YY%)`.
  - **이해도 (Comprehension Level)**:
    - Below 90% (< 90%): The agent must actively seek clarification by presenting multiple-choice questions (using the `ask_question` tool or structured multiple-choice options) so the user can easily select options.
    - 90% or higher (>= 90%): Proceed with fulfilling the task directly.
  - **정확도 (Accuracy / Implementation Quality Level)**:
    - Below 90% (< 90%): Indicates there are items that need further refinement or supplementation.
    - 90% or higher (>= 90%): Indicates the feature/answer is well implemented, with room for minor enhancements through additional verification if needed.

## 2. Mandatory Verification & Skill Inspection Loop Rules
- Whenever implementing a user request:
  1. **Strict Verification**: Execute thorough verification (`flutter analyze`, `flutter test`, visual/logic checks).
  2. **Active Skill Compliance Loop**: If any skill (e.g. `effective-dart-vibe`) is triggered during implementation, review and iterate until all rules and guidelines are completely satisfied with zero issues.
  3. **File-Based Iteration Logging (`INSPECTION_LOG.md`)**:
     - Do **not** rely on memory alone. Record every iteration in `INSPECTION_LOG.md`.
     - Track:
       - Inspection timestamp & task description.
       - Active skills triggered during the turn.
       - Iteration cycle count (`Iteration #`).
       - Findings, detected issues, or areas requiring improvement.
       - Count of remaining items to improve (`Remaining Items to Improve: N`).
       - Final pass status (`All Passed: YES / NO`).

## 3. Coding & Quality Standards
- Adhere to the `effective-dart-vibe` skill rules when working on Dart/Flutter code.
- Ensure `flutter analyze` passes with zero issues and tests pass cleanly.
