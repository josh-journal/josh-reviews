# Pilot workflow for editors

During the pilot, JOSH reviews are run **by hand** in this repository. The steps
mirror the JOSS editorial process so that an editorial bot can take them over
later. The policies applied are pilot drafts: see the
[editorial workflow](https://josh-journal.github.io/josh/editorial_workflow.html),
[editor guidelines](https://josh-journal.github.io/josh/editing.html) and
[review framework](https://josh-journal.github.io/josh/review_criteria.html).

**Pilot scope:** hardware metapapers only.

## 1. Receive the submission (private)

The author sends, through the interest form or by email to
`contact@josh-journal.online`: repository URL, branch with `paper.md` (if not
the default), version tag, and any conflicts of interest. Personal data and
conflicts stay in the private editorial log, never in public issues.

## 2. Pre-review

1. Open a new issue with the **[Editors only] Pre-review** template. Fill in
   the header; keep the HTML comment markers around each value.
2. Complete the screening checklist in the issue. If the submission is out of
   scope or incomplete, explain why, label it `rejected` or ask for completion,
   and close the issue when appropriate.
3. Assign the handling editor (yourself or another editor without conflicts):
   replace `Pending` in the **Editor** line and assign the issue.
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
4. Each reviewer posts their own copy of the
   [reviewer checklist](.buffy/templates/reviewer_checklist.md) as a comment.
   Link both comments in the **Checklists** section of the issue body.

## 4. During the review

- Encourage reviewers to open detailed problems as issues in the submitted
  repository and link them in the review thread.
- Check progress every one to two weeks. Expected duration: 4–6 weeks.
- Escalate safety, ethics, integrity or legal concerns privately.

## 5. Revision and decision

1. When both checklists are complete, synthesise the reviews: consensus,
   disagreements, mandatory revisions and claims that need qualification. Do
   not decide by vote.
2. Post the [post-review checklist](.buffy/templates/post-review_checklist.md)
   and wait for the authors' final release and Zenodo DOI.
3. Update **Version** and **Archive** in the issue header.
4. Post the decision with reasons. On acceptance, post the
   [goodbye message](.buffy/templates/goodbye.md), label `accepted` and close.
   On rejection, label `rejected`, explain and close.

## 6. Pilot record (private)

For each submission, record in the private editorial log: date of every stage,
editor and reviewer hours, evidence level reached by each reviewer, build
status, checklist items that caused confusion, and problems found. This feeds
the pilot report.

## Labels

| Label | Use |
|---|---|
| `pre-review` / `review` | Stage of the issue |
| `pilot` | All pilot submissions |
| `hardware-metapaper` | Contribution type |
| `waitlisted` | Waiting for an editor or reviewers |
| `paused` | Review paused at the authors' request |
| `accepted` / `rejected` | Final decision |
| `electronics`, `mechanical`, `instrumentation`, `robotics`, `embedded-firmware`, `3d-printing`, `education` | Technical area |

Create them with `scripts/create-labels.sh` (requires the GitHub CLI).
