# Post-review checklist for editor and authors

## Author tasks after the review is complete

- Double-check the authors and affiliations (including ORCIDs) in `paper.md`.
- Make a release of the hardware repository with the changes from the review and post the version tag here. This is the version recorded for the pilot review.
- Archive that release on Zenodo (or an equivalent repository with version-specific DOIs) and post the DOI here.
- **Make sure the title and author list in the archive match the paper.**
- **Make sure the licences listed in the archive match those in the repository** (hardware, firmware/software, documentation, data).
- Reviewers who wish to be credited add their name and ORCID through a pull request to `paper.md`; please do not add them yourself.

## Editor tasks before the decision

- [ ] Both reviewers' checklists are complete, and each states the evidence level reached (inspected / executed/tested / independently reproduced).
- [ ] Mandatory revisions are resolved or explicitly waived with a documented reason.
- [ ] The build status (not yet built / built by the authors / built independently) is recorded with evidence.
- [ ] The draft PDF renders correctly and the references are checked.
- [ ] The text has been read and comments or corrections offered to the authors.
- [ ] The title, author list, version tag and licences are correct in the archived release.
- [ ] Archive DOI and version are recorded in the review issue header.
- [ ] Decision posted with reasons (accept / reject), and the pilot data (dates, effort, checklist issues) recorded in the editor's private log.
