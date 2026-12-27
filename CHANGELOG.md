# Changelog

## [0.10.0] - 2026-12-21

### Added

- `client.consent.decisions.discover`: a flow's `wallet_proof` says what is asked and why. Beside `credential_types` and `claim_names` it carries `ask` (`identity`, `over_18` or `over_21`), `sentence` (`text` and `language`: why it is asked, in the organisation's own words) and `ecosystems` (where it may be answered). `credential_types` is now every type of credential that answers the ask for the application today: any one of them answers, and the list can change without a new version of the flow.
- A signer requirement of `client.agree.agreements.propose` and `send_for_signature` that a wallet answers is `method: "wallet"` with a `declaration` (`ask`, `sentences`, `language`, `ecosystems`, and optionally `ask_version`, `ground`, `channels`). A requirement written with a credential format's method, or with `credential_types`, `claims` or `trusted_issuers`, is refused with the code `signer_requirement_query_retired`.

### Changed

- Vendored corpus refreshed: the flow disclosures of a flow that asks for a wallet proof, and every recording under the published description's new digest.

## [0.9.0] - 2026-12-21

### Added

- The right to withdraw from a contract. `client.agree.agreements.send_for_signature` takes `right_of_withdrawal` beside each signer, and `send_existing_for_signature` takes `rights_of_withdrawal`, a list by the signer's `reference`: whether it applies, what the contract is about and for how many days, or why it does not apply. It becomes part of the terms the signer signs. The result gives each signer's `right_of_withdrawal`, with the address (`url`) where they withdraw. The answer is required for every signer: without it a sending is refused with the code `right_of_withdrawal_missing`, as an `Overturo::InvalidRequestError` (422), or as an `Overturo::Error` with `http_status` 409 when `send_existing_for_signature` leaves a signer of the agreement unanswered.
- `client.agree.agreements.record_delivery(id, reference, delivered_on:)`: the day a signer's goods were delivered, from which their days to withdraw are counted. The signer is told by email.
- `client.agree.agreements.retrieve(id)` answers `took_effect_at` and `withdrawn_at`, and for each signer `right_of_withdrawal` and, for your own agreements, `withdrawals`.
- A signer of `send_for_signature` may carry `birth_date` and `frame_signing`, which the interface already took.

### Changed

- Vendored corpus refreshed: the new recordings, the two sending calls' recordings with each signer's answer, and every recording under the published description's new digest.

## [0.8.0] - 2026-12-05

### Added

- `client.agree.agreements.send_for_signature(...)`: make an agreement and send it for signature in one call. It takes the title, the text and key terms, its language and whole translations, the signers by address (each with their name, both parts or neither), what each signer proves before signing (`signer_requirements`), a deadline and a quorum among the signers. Each signer is emailed the way to sign, with your brand, unless you pass `tell_signers: false`. The result lists each signer asked with their reference (open it from your page with the browser SDK's `signing.open`) and the address where they sign. Your server's credential only: an application's key, or an account's token with `application_id`.
- `client.agree.agreements.send_existing_for_signature(id, ...)`: send an agreement your organisation already made. A signer already asked is not asked again (`already_asked`).

### Changed

- Vendored corpus refreshed: the two sending calls' recordings, and every recording under the published description's new digest.

## [0.7.5] - 2026-12-01

### Fixed

- `client.protect.data_requests`: `list` returned an empty list, and `create` and `retrieve` returned the response's envelope instead of the request. They now read the keys the API answers with (`dsar_request`, `dsar_requests`).

### Changed

- `Decisions#discover` documents `wallet_proof`: what a flow asks a person to prove from their wallet before the consent (the credential types and the claim names asked for). Present only for a flow that asks for such a proof; a flow that does is walked on its hosted page, not in an embedded frame. The response already carries it. No API change.
- The README describes Overturo as the trust conductor.
- Vendored corpus refreshed: the flow disclosures of a flow that asks for a wallet proof, and the recordings of the platform's later changes.
- The development lockfile takes addressable 2.10.0 (a test dependency, through webmock); the gem's own dependencies are unchanged.

## [0.7.4] - 2026-11-22

### Changed

- The discovery result's application carries `label_color` beside `primary_color`: the label colour (white or near-black) that reads on the brand colour, for a button an integrator draws in it. The response already carries it. Vendored corpus refreshed. No API change.

## [0.7.3] - 2026-11-21

### Changed

- `Decisions#discover` documents `languages`: the languages a flow can be shown in, each named in itself; a requested locale selects among them. The response already carries it. Vendored corpus refreshed. No API change.

## [0.7.2] - 2026-11-15

### Changed

- The release workflow exchanges its identity token for the push credential itself and names the RubyGems.org account that owns the gem, which the registry requires before a pending trusted publisher may create a new gem. No API change; 0.7.1 was never on the registry.

## [0.7.1] - 2026-10-26

### Changed

- The public repository carries its own release workflow and publishes to RubyGems with a trusted publisher. Vendored fixtures refreshed. No API change.

## [0.7.0] - 2026-10-15

### Added

- `client.consent.consent_records` — consents captured outside Overturo's surfaces: `create` (capture and commit in one call, idempotent on your key), `retrieve`, `import` (consents you already hold, up to 5000 rows per batch, with `dry_run:` and `send_receipts:`), `import_status` and `status` (the per-purpose status for a subject, by `email:` or `external_id:`). Every test runs against recordings the real API produced.
- `client.consent.decisions.authorize(token, subject:, suppress_receipt:)` — commit the capture token your own form received, with the application credential; a publishable key cannot commit.

### Changed

- Vendored corpus refreshed to the shared corpus 1.0.5.

## [0.6.0] - 2026-10-10

### Added

- `client.connect.meeting_consents` — meetings as the unit of record for the Meetings solution: `create` (title, start, duration, platform, platform meeting id; answers the meeting-named consent link), `list`, `retrieve`, `update` (rename / reschedule), `participants` (each person's decision per purpose) and `cancel`. Every test runs against recordings the real API produced.

## [0.5.4] - 2026-10-09

### Changed

- Vendored discovery corpus refreshed to the shared corpus 1.0.3: the canonical flow's `care_reminders` purpose now runs on legitimate interest with the opt-out (right to object) mechanism, and its choices step is titled "Your Choices"; the discovery test follows. Tests only — the published package is unchanged.

## [0.5.3] - 2026-09-12

### Changed

- The README links the public documentation and the rendered API reference at overturo.com/developers; the vendored API response corpus is re-recorded against the published document, whose operations now list the SDKs that reach them (`x-overturo-sdks`).
- The discovery spec reads a vendored copy of the shared discovery fixture (`spec/fixtures/discovery/`) when the shared corpus is not present, so the published gem's suite is self-contained.

## [0.5.2] - 2026-09-11

### Fixed

- `delegations` now reads the `delegation_grant` / `delegation_grants` response keys the API actually returns; every delegation call previously came back as the raw envelope.
- `webhooks` now reads the `webhook_subscription` / `webhook_subscriptions` response keys, for the same reason.
- Errors read the API's `{error: {code, message}}` envelope: `error_code` is the code (it was the whole envelope) and the message is `code: message`.
- `accounts.list` now reads the bare collection the accounts API renders (it came back empty before).
- `nested_resource` no longer derives the generated `list_*` method name from the response key (`list_method:` sets it explicitly), so the public method names are unchanged.

## [0.5.1] - 2026-09-11

### Changed

- Source comments and this changelog describe behaviour only: planning references, section marks, and notes about earlier server behaviour were removed. A consent-session test fixture now uses the public `flow_id` key.

## [0.5.0] - 2026-09-11

### Changed

- **Licence: Apache-2.0** (was MIT, a scaffold default). One outbound licence for every Overturo SDK — explicit patent grant, trademark exclusion, and contribution terms.

## [0.4.2] - 2026-09-11

### Changed

- Copyright holder in LICENSE and README is Overturo Geneva Association (the steward of the open-source libraries); 0.4.1 named a company by mistake.

## [0.4.1] - 2026-09-11

### Changed

- Repository, homepage, and issue-tracker metadata point at the public source mirror under https://github.com/overturo; a LICENSE file now ships with the package.
- README License section corrected: the gem is MIT-licensed (as the gemspec has always declared); the earlier "Proprietary" line was wrong.

## [0.4.0] - 2026-08-15

### Added — pre-flight disclosure discovery

- **`client.consent.decisions.discover(flow_id, publishable_key:, locale: nil)`**
  — fetch what a consent flow would ask a person (purposes, fields, steps, the
  action label, expiry, application branding) BEFORE any session exists, in
  public vocabulary and the requested locale. The publishable key is an
  embed-safe, per-application credential passed explicitly per call (this
  endpoint ignores the client's bearer token). An unknown / foreign /
  non-consent flow raises `Overturo::NotFoundError`.
- **`HttpClient#get`** now accepts a `headers:` keyword (for the
  `X-Publishable-Key` header).
- Cross-language parity is gated by the shared corpus at
  `lib/sdk/shared/conformance/discovery/flow_disclosures.json`.

## [0.3.0] - 2026-08-06

### Added — authority record client methods

- **`client.delegate_ns.authorization_receipts.retrieve(id, flavor:)`** —
  the durable authorization record (`audit:verify` scope). Canonical
  unwraps like every resource read; `signed`/`dpv` return the portable
  document as a plain Hash. Typed flavor refusals surface via the new
  `Overturo::Error#error_code`.
- **`client.delegate_ns.disclosure_receipts.create(...)`** — the
  operator-declared disclosure mint (`disclosures:write` scope), closed
  payload `flow_id` / `agent_id` / `disclosed_at` / `locale`.
- **`Overturo::Error#error_code`** — the machine code from a structured
  error body, across both authority 422 shapes.

### Compatibility

- Additive, no break. The gem stays dependency-free: signed-record
  verification in Ruby remains the interop guide's recipe, gated by the
  shared corpus (the server's own verifier is the Ruby leg).

## [0.2.0] - 2026-06-26

### Added — cross-border compliance capabilities

- **`comply.transfer_register`** — read the cross-border transfer register
  (`list`), each entry carrying its lawful basis, adequacy verdict, and country
  pair; export the signed, verifiable evidence package (`evidence_package`).
- **`comply.residency_posture`** — read your per-country residency posture and
  assurance status (`get`); export the signed Proof of Residency
  (`evidence_package`).
- **`connect.portability`** — application-scoped data portability (Art. 20):
  `formats`, `confirm_export`, `confirm_import`, each taking the application id
  as its first argument. (The self-service access DSAR is a web-only export and
  is not part of the API surface.)
- **`comply.clean_rooms`** compute-to-data: `run_query` / `queries` / `query`.
  A result carries its privacy parameters (`k_anonymity_met`,
  `noise_parameters`) and a first-class `suppressed` flag + `suppression_reason`
  — a full k-anonymity suppression is surfaced honestly, never a silent empty.

Country and assurance metadata ride the response objects (residency posture
`assurance`; transfer entries' basis / adequacy / country pair).

### Notes

- This SDK does not declare a jurisdiction bound (it has no agent-authorization
  surface) — but a jurisdiction refusal is surfaced via the existing
  `OAPDenied#failed_bound == "jurisdiction_bounds"`, distinct from a
  transport-level refusal.
- First changelog for this SDK. Additive minor; no breaking changes.
