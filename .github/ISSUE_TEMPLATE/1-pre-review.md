---
name: "[Editors only] Pre-review"
about: Opened by a JOSH editor after a submission passes the initial screening.
title: "[PRE REVIEW]: TITLE OF THE SUBMISSION"
labels: ["pre-review", "hardware-metapaper", "pilot"]
---

<!-- EDITORS: replace every UPPER-CASE placeholder. Keep the HTML comment
     markers around each value: the editorial bot reads them later. Never add email addresses, conflict
     details or other personal or confidential information. -->

**Submitting author:** <!--author-handle-->@GITHUB_HANDLE<!--end-author-handle--> (<a href="https://orcid.org/ORCID_ID">AUTHOR NAME</a>)
**Repository:** <!--target-repository-->https://github.com/OWNER/REPOSITORY<!--end-target-repository-->
**Branch with paper.md** (empty if default branch): <!--branch--><!--end-branch-->
**Paper path:** <!--paper-path-->paper.md<!--end-paper-path-->
**Version:** <!--version-->VERSION_TAG<!--end-version-->
**Contribution type:** <!--contribution-type-->hardware-metapaper<!--end-contribution-type-->
**Editor:** <!--editor-->Pending<!--end-editor-->
**Reviewers:** <!--reviewers-list-->Pending<!--end-reviewers-list-->
**Managing EiC:** EIC NAME

## Screening (editor)

- [ ] **Scope:** hardware relevant to research or research infrastructure, with a benefit beyond cost reduction ([scope](https://josh-journal.github.io/josh/scope.html)).
- [ ] **Public maturity:** the repository has been public for at least six months, with evidence of relevant activity.
- [ ] **Openness:** editable design sources and licences for hardware, firmware/software, documentation and data are present.
- [ ] **Minimum documentation:** BOM, build or assembly instructions, test evidence and safety/limitations statement are present or their absence is justified.
- [ ] **Manuscript:** `paper.md` and `paper.bib` follow the [hardware metapaper template](https://josh-journal.github.io/josh/templates/hardware-metapaper.html) and are within 750–3,000 words.
- [ ] **Risk profile:** no safety-critical aspect that the pilot cannot review responsibly.

Screening outcome: PENDING (proceed / return for completion / out of scope, with reasons).

## Author instructions

Thank you for taking part in the JOSH pilot, @GITHUB_HANDLE. This issue is used to screen your submission and to find reviewers. If you have suggestions for potential reviewers, mention them here **without** tagging them with an @. Please keep this thread public and professional; send anything confidential to `contact@josh-journal.online`.

## Editor instructions

Follow the [pilot workflow](https://github.com/josh-journal/josh-reviews/blob/main/PILOT_WORKFLOW.md). Type `@josh-editorialbot help` for the bot commands; when this issue is opened the bot checks the references and generates the draft PDF. Record each reviewer's coverage (design/fabrication, methods and evidence, research application, specialist safety) and confirm conflicts of interest privately before assigning them.
