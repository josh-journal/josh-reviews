# Pilot workflow for editors

During the pilot, editors open the review issues in this repository by hand and
the editorial bot, `@josh-editorialbot`, handles the routine steps (see
[bot commands](#bot-commands)). The steps mirror the JOSS editorial process. The policies applied are published in the JOSH documentation: see the
[editorial workflow](https://josh-journal.github.io/josh/editors/workflow.html),
[editor guidelines](https://josh-journal.github.io/josh/editors/index.html) and
[review framework](https://josh-journal.github.io/josh/reviewers/review-criteria.html).

**Pilot scope:** one article type, the hardware paper ([template](https://josh-journal.github.io/josh/authors/paper-template.html)). The review answers four questions: can the hardware be understood, rebuilt, shown to work as claimed and reused?

## 1. Receive the submission (private)

The author sends, through the interest form or by email to
`contact@josh-journal.online`: repository URL, branch with `paper.md` (if not
the default), version tag, and any conflicts of interest. Personal data and
conflicts stay in the private editorial log, never in public issues.
Confidential matters follow the [confidential channel](https://josh-journal.github.io/josh/about/conflicts-of-interest.html#confidential-channel).

## 2. Pre-review

1. Open a new issue with the **[Editors only] Pre-review** template. Fill in
   the header; keep the HTML comment markers around each value. When the
   issue is opened, the bot checks the references and posts the draft PDF
   links (it reads `paper.md` from the **Paper path** line).
2. Complete the screening checklist in the issue. If the submission is out of
   scope or incomplete, explain why, label it `rejected` or ask for completion,
   and close the issue when appropriate (`@josh-editorialbot reject`).
3. Assign the handling editor (yourself or another editor without conflicts):
   `@josh-editorialbot assign @handle as editor`.
4. Recruit **at least two independent reviewers** with complementary coverage:
   design/fabrication, methods and evidence, research application and, if
   needed, safety. Invite them privately or by mentioning them in the issue.
   Each reviewer confirms availability and discloses conflicts **privately**.
5. Record the coverage and any gaps in the private log.

## 3. Start the review

1. Open a new issue with the **[Editors only] Review** template and fill in the
   header, reviewers and the pre-review issue number.
2. Post in the pre-review issue: `Review started in #NUMBER`, then close it.
3. Agree with the reviewers on proportionate checks: what can be inspected,
   executed or tested, and whether any physical build is realistic.
4. Each reviewer comments `@josh-editorialbot generate my checklist`; the bot
   turns the comment into their
   [reviewer checklist](.buffy/templates/reviewer_checklist.md) and links it in
   the **Checklists** section of the issue body.

## 4. During the review

- Encourage reviewers to open detailed problems as issues in the submitted
  repository and link them in the review thread.
- Check progress every one to two weeks. Expected duration: 4–6 weeks.
- Escalate safety, ethics, integrity or legal concerns privately.

## 5. Revision and decision

1. When both checklists are complete, synthesise the reviews: consensus,
   disagreements, mandatory revisions and claims that need qualification, and
   both reviewers' **rebuildability judgements** and evidence levels. Do not
   decide by vote.
2. Post the [post-review checklist](.buffy/templates/post-review_checklist.md)
   and wait for the authors' final release and Zenodo DOI.
3. Update the header: `@josh-editorialbot set v1.2.0 as version` and
   `@josh-editorialbot set 10.5281/zenodo.NNN as archive`.
4. Post the decision with reasons. On acceptance, comment
   `@josh-editorialbot accept` (it requires two reviewers in the header; the bot
   posts the [goodbye message](.buffy/templates/goodbye.md) and labels the
   issue `accepted`), then close the issue. On rejection, explain and comment
   `@josh-editorialbot reject`, which labels and closes the issue.

## 6. Pilot record (private)

For each submission, record in the private editorial log: date of every stage,
editor and reviewer hours, evidence level reached by each reviewer, build
status, rebuildability judgements, checklist items that caused confusion, and
problems found. This feeds
the pilot report.

## Bot commands

Only members of the `editorial-board` team can run editor commands.
`@josh-editorialbot help` lists them all.

| Command | Who | Effect |
|---|---|---|
| `assign @handle as editor` / `remove editor` | editors | Sets the **Editor** line and assigns the issue |
| `add @handle as reviewer` / `remove @handle from reviewers` | editors | Updates **Reviewers** (an editor must be assigned first) |
| `generate my checklist` | reviewers | Replaces the comment with the reviewer checklist |
| `generate pdf` | anyone | Compiles the draft PDF in `josh-papers` and posts the links |
| `check references` | anyone | Checks the DOIs in `paper.bib` |
| `set VALUE as version` / `archive` / `branch` / `paper-path` | editors | Updates the issue header |
| `waitlist`, `pause review`, `resume review` | editors | Status labels |
| `remind @handle in 2 weeks` | editors, reviewers | Reminder in the thread |
| `accept` / `reject` | editors | Decision (see section 5) |
| `list editors`, `code of conduct` | anyone | Information |

Any issue whose title does not start with `[PRE REVIEW]` or `[REVIEW]` is
closed by the bot with the [close message](.buffy/templates/close.md).

## Labels

| Label | Use |
|---|---|
| `pre-review` / `review` | Stage of the issue |
| `pilot` | All pilot submissions |
| `waitlisted` | Waiting for an editor or reviewers |
| `paused` | Review paused at the authors' request |
| `accepted` / `rejected` | Final decision |
| `electronics`, `mechanical`, `instrumentation`, `robotics`, `embedded-firmware`, `3d-printing`, `education` | Technical area |

Create them with `scripts/create-labels.sh` (requires the GitHub CLI).
