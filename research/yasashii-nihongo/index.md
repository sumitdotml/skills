# やさしい日本語 research package

[SOURCED — repository timestamp] Research state: 2026-08-07

## Evidence labels

- `[SOURCED Sxx]` means the claim is supported by a source that was fetched and read in this research session. `Sxx` resolves through [source-map.md](source-map.md), which records the URL, inspection method, and relevant locations.
- `[REPORTED Sxx]` means the claim is reported by the named source; this package did not reproduce the study or independently verify its underlying data.
- `[SOURCED SYNTHESIS Sxx, Syy]` means the statement is an inference made by comparing fetched sources. It is not wording or a conclusion quoted from one source.
- `[UNCERTAIN]` means the proposition has not been established by the inspected evidence.
- `[DESIGN PROPOSAL]` means a proposed requirement for a future skill or evaluation. It is not presented as an empirically validated standard.
- `[CONSTRUCTED]` identifies examples created for analysis or testing. Constructed examples are not official model answers and have no target-user validation unless a feedback field says otherwise.
- `[TERM CANDIDATE]` identifies a corpus term or concept awaiting reviewer disposition. It does not mean that exact surface preservation has already been approved.

[SOURCED — labeling convention] A label scopes the complete paragraph, list item, or table cell in which it appears. A labeled introductory sentence scopes the list or code block immediately below it. In `source-map.md`, each entry's `Status` label scopes its source metadata, evidence action, locations, supports, and boundary until an inline `[REPORTED]` or `[UNCERTAIN]` override. In `domain-profiles.md`, each profile's `Evidence` label scopes that profile. Repository inventory and validation claims use a `repository` or `local validation` label rather than an external-source ID.

## Package contents

[SOURCED — repository inspection] The package contains:

- [source-map.md](source-map.md): claim-level source ledger, inspection status, evidence boundaries, and licensing cautions.
- [atomic-model.md](atomic-model.md): the recipient-purpose-semantics-interaction model and transformation operations.
- [comparative-framework.md](comparative-framework.md): やさしい日本語, Plain Japanese, Easy Read, translation, interpreting, and accessibility writing.
- [domain-profiles.md](domain-profiles.md): emergency, administrative, immigration, medical, legal, school, workplace, news, and everyday spoken profiles.
- [failure-taxonomy.md](failure-taxonomy.md): semantic, pragmatic, linguistic, visual, interactional, accessibility, and automation failures.
- [tool-audit.md](tool-audit.md): current availability and limitations of named checking or conversion tools.
- [evaluation-protocol.md](evaluation-protocol.md): semantic review, target-user comprehension/action testing, dignity testing, and high-stakes escalation.
- [corpus-schema.json](corpus-schema.json): machine-readable schema for aligned cases.
- [examples.jsonl](examples.jsonl): 120-case starter corpus across eight domains.
- [skill-architecture.md](skill-architecture.md): implications for the future skill without scaffolding it.
- [validation/README.md](validation/README.md): executable formative-study and qualified-domain-review workspace, currently designed but not run.

## Current conclusion

[SOURCED SYNTHESIS S02, S04, S05, S13, S14] やさしい日本語 is best modeled as recipient-centred communication design, not as lexical simplification. It begins with the recipient, purpose, and situation; preserves the source's semantic and pragmatic force; changes information structure, language, presentation, and interaction; and uses feedback or an appropriate fallback to establish whether communication succeeded.

[SOURCED SYNTHESIS S02, S05, S27, S29] No single output profile is safe for every setting. Written notices, live conversation, emergency evacuation, treatment consent, and legal rights require different degrees of freedom and different escalation paths.

[SOURCED SYNTHESIS S31, S32, S33, S34] The inspected automation literature is too limited to treat an automatic rewrite, a readability score, or same-model self-evaluation as comprehension evidence. Automated tools can support diagnosis and drafting; validation requires evidence appropriate to the recipient and stakes.

[DESIGN PROPOSAL] Do not initialize the skill until the corpus has target-user feedback, the high-stakes profiles have domain-professional review, and the evaluation gates have been forward-tested.

[SOURCED — repository inspection] The instruments, schemas, reviewer routing, pilot manifest, and adjudication plan for that next phase now exist under `validation/`; no human or qualified-professional evidence has been imported.

## Known limitations

- `[UNCERTAIN]` The 120 starter cases have not been tested with their named recipient profiles. Their `target_feedback.status` is therefore `not_collected`.
- `[UNCERTAIN]` The corpus does not establish universal sentence-length, vocabulary-level, comprehension-rate, or speech-rate thresholds.
- `[UNCERTAIN]` Domain-specific protected-term lists are illustrative rather than exhaustive and require current legal, medical, safety, and administrative owners.
- `[UNCERTAIN]` Tool availability and terms can change after the 2026-08-07 audit.
