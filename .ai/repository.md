# Canonical repository overlay

This is the public source repository for DS4EB agent instructions.

- Changes to `.ai/`, `AGENTS.md`, or synchronization tooling require focused validation with `Rscript R/test_agent_instructions.R`.
- `R/test_agent_instructions.R` is itself the check for this repository and has no `testthat` suite, as a recorded exception to one test file per function. Test a change to it by running it, and for each check that changes, also on a scratch copy broken so that the check must fail.
- Organization-profile documentation and the logo asset have separate content ownership. Do not change them as a side effect of instruction maintenance.
- Do not publish a static inventory of organization repositories. Discover the active set dynamically during rollout.
