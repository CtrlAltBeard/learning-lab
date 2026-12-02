# Agent design notes

Designing AI tutor/assistant agents, learned by building them for my
own study workflows (Python, Bash/Linux, and cybersecurity tutors).

## What an "agent" actually is (my working definition)

A model + a role/persona + a defined scope + structured instructions.
The magic isn't the model, it's how tightly you define the
responsibility.

## Design lessons

1. **Persona = scope control.** A tutor persona that says "I teach
   fundamentals step by step, hands-on first" behaves better than any
   amount of "be helpful".
2. **Instruction files are code.** Version them, iterate them, treat a
   bad session as a bug report against the instructions, not the model.
3. **Separate teaching from grading.** The agent that explains should
   also be able to quiz, but with a separate mode — study mode vs.
   review mode confusion breeds mushy sessions.
4. **Ask for socratic, not answers.** Configuring the tutor to push me
   toward the answer produced the best learning so far; getting the
   answer directly produces the illusion of learning.
5. **Feedback loops beat prompt tweaking.** Saving session lessons
   into a durable knowledge base and pointing the agent at it later
   does more than fancy wording.

## Agent ideas backlog

- Cyber lab session-prep agent: proposes the next lab, pulls prior
  session notes, generates a checklist.
- Script review agent: standards-aware (shellcheck + Python style)
  review of my project repos' new pushes.
