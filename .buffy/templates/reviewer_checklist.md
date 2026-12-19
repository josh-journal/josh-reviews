## Review checklist for @{{sender}}

<!-- Mark an item that does not apply as checked and add "(N/A: reason)". -->

### Conduct, conflicts and AI

- [ ] I confirm that I have read the [JOSH conflict of interest policy](https://josh-journal.github.io/josh/about/conflicts-of-interest.html) and that I have no conflict with reviewing this work, or that I have disclosed any potential conflict privately to the editor and it has been cleared.
- [ ] I confirm that I read and will adhere to the [JOSH code of conduct](https://josh-journal.github.io/josh/about/code-of-conduct.html).
- [ ] I confirm that all evaluative judgements in this review are my own. Any AI assistance (e.g. grammar) is non-substantive and I will disclose it at the end of my review ([AI policy](https://josh-journal.github.io/josh/about/ethics.html#ai-assisted-work)).

### General checks

- [ ] **Repository:** Are the design sources and documentation available at [{{target-repository}}]({{target-repository}}), and is the reviewed version identified?
- [ ] **Licences:** Are licences stated separately for hardware design files, firmware/software, documentation and data, as applicable? Are third-party components and restrictions identified?
- [ ] **Contribution and authorship:** Has the submitting author ({{author-handle}}) made major contributions to the hardware? Does the author list seem appropriate and complete?
- [ ] **Scope and need:** Is there a clear research or research-infrastructure need, and a substantive benefit beyond cost reduction alone ([scope](https://josh-journal.github.io/josh/about/aims-and-scope.html))?
- [ ] **Development history:** Has the repository been public for at least six months, with evidence of relevant development (revisions, releases, test or build records)?

### 1. Can it be understood? (documentation and design)

- [ ] **Documentation:** Do the README and documentation explain the purpose, functionality, architecture and intended users clearly enough for someone outside the project?
- [ ] **Editable sources:** Are editable design files provided (schematics, PCB, CAD), not only images or PDFs? Are the tools and versions identified?
- [ ] **Design rationale:** Are the key design decisions, trade-offs and interfaces explained, not only shown?

### 2. Can it be rebuilt?

- [ ] **Manufacturing outputs:** Are fabrication files provided where applicable (Gerbers, drill files, STL/STEP, drawings, fabrication notes)?
- [ ] **Bill of materials:** Is there a complete, versioned BOM with quantities, manufacturer part numbers or equivalent sourcing, and alternatives for hard-to-source parts?
- [ ] **Build instructions:** Are the assembly and commissioning instructions adequate? Are required tools, skills, facilities, cost and time disclosed?
- [ ] **Firmware and software:** Where applicable, can the firmware and software be built and installed from the documented sources, dependencies and instructions?

**Rebuildability judgement** (keep one): `could be rebuilt as documented` / `could be rebuilt with difficulties` / `could not be rebuilt from the repository`
Main obstacles, if any:

### 3. Does it work as claimed?

- [ ] **Validation:** Are the functional and performance claims supported by documented test methods, equipment, conditions and results (raw or processed data where appropriate)?
- [ ] **Calibration and uncertainty:** Where relevant, are calibration and measurement uncertainty addressed?
- [ ] **Unbuilt designs:** If the hardware has not been built, are the claims limited to what analysis or simulation supports, without implying measured performance? (If built, check this item.)

### 4. Can it be reused?

- [ ] **Safety and limitations:** Are hazards, safe operation, operating limits, failure modes and maintenance described, proportionate to the intended use?
- [ ] **Release and archive:** Is the reviewed release identified, and is there a plan to archive the final release with a DOI?

### Evidence level and build status

Tick what **you** did (one or more):

- [ ] **Inspected:** I examined design files, documentation, calculations or data.
- [ ] **Executed/tested:** I ran software, simulations or defined tests, or witnessed a test.
- [ ] **Independently reproduced:** I built or assembled the hardware and evaluated it.

Build status reported for the reviewed version: `not yet built` / `built by the authors` / `built independently` (keep the ones that apply, with evidence).

### Hardware paper

- [ ] **Summary and need:** Does the paper explain the hardware, its research application and intended users to a non-specialist?
- [ ] **State of the field:** Does it compare with existing open and commercial alternatives and acknowledge prior designs?
- [ ] **Design and implementation:** Does it describe the design, resources and build status with enough substance to assess the contribution, rather than only pointing to the repository?
- [ ] **Validation and limitations:** Does it separate measured results from predictions and state limitations and safety considerations?
- [ ] **Declarations:** Does it include availability and licensing, author contributions, conflicts of interest and material AI use?
- [ ] **Quality of writing:** Is the paper clearly written and within 750–3,000 words?
- [ ] **References:** Is the reference list complete, using the proper [citation syntax](https://pandoc.org/MANUAL.html#extension-citations)?

### Recommendation

Recommendation: `accept` / `minor revisions` / `major revisions` / `reject`, with the main reasons and your confidence (low / medium / high). List mandatory revisions separately from suggestions.
