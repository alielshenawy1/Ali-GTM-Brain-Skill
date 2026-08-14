# Go-to-Market Brain, agent entry point

This repository packages one skill. It is not a go-to-market itself, it is the thing that builds and maintains one.

If you are an agent working in a project that needs go-to-market work done, read
`skills/go-to-market-brain/SKILL.md` first and follow its procedure. It routes to three modes:

- **BUILD**, turn source material (dashboards, decks, strategy docs) into a governed context repository.
- **UPDATE**, take a signal from a lead, customer, competitor, or a periodic snapshot, triage it, and route it to the right ledger.
- **OPERATE**, produce, check, and ship an asset against a brain that already exists.

Load the reference file that `SKILL.md` names for the mode you are in rather than improvising the method.

Cursor users: run `install.sh --cursor` to generate `.cursor/rules/go-to-market-brain.mdc`.
