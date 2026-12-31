# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [96959a5] - 2026-12-31 15:49:14 IST

- **Progression**: `4119876` --> `b33b827` --> `96959a5`
- **Old Commit Hash**: `4119876`
- **New Commit Hash**: `96959a5`
- **Timestamp (IST)**: `2026-12-31 15:49:14 IST`
- **Commit Message**: `feat(tasks): manage task petals`

### Progression Summary
Added project-specific task boards with forms to create and edit task titles, descriptions, and deadlines.
Persisted task changes with the associated project and kept its progress totals synchronized.
Added tests for task editing, persistence, project navigation, and older project records.

### Keylogger Report
The newest log is 2026-12-31__15-03-26.log in setup/keylogger/Windows/logs/ (4,855 bytes).
Only its filename and size were checked; its contents were not read.
No comparison between the log contents and this task-management change is claimed.
Unrelated keylogger changes remain outside this commit.

---

## [4119876] - 2026-12-31 15:43:38 IST

- **Progression**: `1a6b14f` --> `bcf8d70` --> `4119876`
- **Old Commit Hash**: `1a6b14f`
- **New Commit Hash**: `4119876`
- **Timestamp (IST)**: `2026-12-31 15:43:38 IST`
- **Commit Message**: `feat(projects): create flower project board`

### Progression Summary
Refined the Projects page into a botanical project board.
Project cards now clearly label and display titles, descriptions, team members, statuses, and deadlines.
Updated the project creation test to verify team-member and deadline labels.

### Keylogger Report
The newest log is 2026-12-31__15-03-26.log in setup/keylogger/Windows/logs/ (4,013 bytes).
Only its filename and size were checked; its contents were not read.
No comparison between the log contents and this project-board change is claimed.
Unrelated keylogger changes remain outside this commit.

---

## [1a6b14f] - 2026-12-31 15:34:25 IST

- **Progression**: `8f43733` --> `264d69b` --> `1a6b14f`
- **Old Commit Hash**: `8f43733`
- **New Commit Hash**: `1a6b14f`
- **Timestamp (IST)**: `2026-12-31 15:34:25 IST`
- **Commit Message**: `feat(projects): add  project creation`

### Progression Summary
Added a project creation form for title, description, team member names, and a required due date.
Persisted projects and linked team, student, and deadline records locally with SharedPreferences.
Added creation, duplicate prevention, reload, and existing navigation/widget tests.

### Keylogger Report
The newest log is 2026-12-31__15-03-26.log in setup/keylogger/Windows/logs/ (3,544 bytes).
Only its filename and size were checked; its contents were not read.
No comparison between the log contents and this project-management change is claimed.
Unrelated keylogger changes remain outside this commit.

---

## [8f43733] - 2026-12-31 15:26:33 IST

- **Progression**: `ed310d2` --> `1264f4f` --> `8f43733`
- **Old Commit Hash**: `ed310d2`
- **New Commit Hash**: `8f43733`
- **Timestamp (IST)**: `2026-12-31 15:26:33 IST`
- **Commit Message**: `feat(models): create project data modles`

### Progression Summary
Added student, team, project, task, deadline, and progress model types for the student workspace.
Added map serialization and enum values to support typed offline storage integration.
Validated progress counts and added round-trip and edge-case model tests.

### Keylogger Report
The newest log is 2026-12-31__15-03-26.log in setup/keylogger/Windows/logs/ (2,964 bytes).
Only its filename and size were checked; its contents were not read.
No comparison between the log contents and this model change is claimed.
Unrelated keylogger changes remain outside this commit.

---

## [ed310d2] - 2026-12-31 15:20:45 IST

- **Progression**: `9a3597a` --> `38d5c09` --> `ed310d2`
- **Old Commit Hash**: `9a3597a`
- **New Commit Hash**: `ed310d2`
- **Timestamp (IST)**: `2026-12-31 15:20:45 IST`
- **Commit Message**: `feat(dashboard): add student work overview`

### Progression Summary
Replaced the rainwater landing screen with a student workspace dashboard.
Added a student work summary, active project progress cards, upcoming deadlines, and recent tasks.
Kept calculator access in the dashboard and added widget coverage for its summary sections.

### Keylogger Report
The newest log is 2026-12-31__15-03-26.log in setup/keylogger/Windows/logs/ (1,781 bytes).
Only its filename and size were checked; its contents were not read.
No comparison between the log contents and this dashboard change is claimed.
Unrelated keylogger changes remain outside this commit.

---

## [9a3597a] - 2026-12-31 15:14:00 IST

- **Progression**: `19d9067` --> `c3fa07c` --> `9a3597a`
- **Old Commit Hash**: `19d9067`
- **New Commit Hash**: `9a3597a`
- **Timestamp (IST)**: `2026-12-31 15:14:00 IST`
- **Commit Message**: `feat(navigation): create student dashboard`

### Progression Summary
Added bottom navigation for Dashboard, Projects, Team, Alerts, and Profile.
Implemented destination screens and retained access to the calculator from the dashboard.
Added widget coverage for the navigation labels and switching between destinations.

### Keylogger Report
The newest log is 2026-12-31__15-03-26.log in setup/keylogger/Windows/logs/ (1,349 bytes).
Only its filename and size were checked; its contents were not read.
No comparison between the log contents and this navigation change is claimed.
Unrelated keylogger changes remain outside this commit.

---

## [19d9067] - 2026-12-31 15:06:43 IST

- **Progression**: `dd6ddf1` --> `19d9067`
- **Old Commit Hash**: `dd6ddf1`
- **New Commit Hash**: `19d9067`
- **Timestamp (IST)**: `2026-12-31 15:06:43 IST`
- **Commit Message**: `feat(theme): create design system`

### Progression Summary
Created a botanical light and dark theme with forest, sage, moss, blossom, and parchment colors.
Added consistent typography, card, button, input, navigation, and surface styling.
Expanded the Guide screen into a visible design-system component reference.

### Keylogger Report
The newest log was 2026-12-31__15-03-26.log in setup/keylogger/Windows/logs/.
It was 806 bytes and corresponded to the design-system checkpoint.
The staged keylogger snapshot was excluded from the source commit.
No keylogger log contents were reproduced in this changelog entry.

---

## [00ca1a3] - 2026-12-31 14:39:29 IST

- **Progression**: `0adc16f` --> `00ca1a3`
- **Old Commit Hash**: `0adc16f`
- **New Commit Hash**: `00ca1a3`
- **Timestamp (IST)**: `2026-12-31 14:39:29 IST`
- **Commit Message**: `feat(core): initialize project petal`

### Progression Summary
Initialized the Project Petal source additions across the Flutter models, screens, widgets, and Android entry point.
Updated the package dependency lock for the staged application setup.
Added three timestamped Windows keylogger logs to the repository at this checkpoint.

### Keylogger Report
The newest log was 2026-12-31__14-11-44.log in setup/keylogger/Windows/logs/.
Its timestamp is newer than the primary checkpoint and the file was 700 bytes.
The staged keylogger snapshot matched the commit workflow's log collection step.
No keylogger log contents were reproduced in this changelog entry.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
