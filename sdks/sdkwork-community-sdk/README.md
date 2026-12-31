# sdkwork-community-sdk

Domain: communication
Capability: community
Package type: sdk-family
Status: standardized

This README is the SDKWork module entrypoint for `sdkwork-community-sdk`. The machine-readable component contract is `specs/component.spec.json`; canonical standards are under `../../../sdkwork-specs/`.

## Public API

- `.`

## Required SDK Surface

- None declared in `specs/component.spec.json`.

## Configuration

Configuration keys, runtime entrypoints, and integration contracts are declared in `specs/component.spec.json`. Shared modules must receive configuration through typed bootstrap or service boundaries rather than reading host-local environment state directly.

## SaaS/Private/Local Behavior

This component follows the deployment and runtime rules referenced by its `canonicalSpecs` entries. SaaS, private, and local behavior must stay compatible with the relevant SDKWork specs before implementation changes are made.

## Security

Do not add secrets, live tokens, manual auth headers, or app-local credential handling to this module. Protected API and SDK access must use the generated SDK or approved service boundary declared in the component contract.

## Extension Points

Extension points are limited to public exports, runtime entrypoints, SDK clients, events, and config keys declared in `specs/component.spec.json`.

## Verification

- `node tools/community_sdk_generate.mjs --check`
- `node sdks/sdkwork-community-sdk/bin/generate-sdk.mjs`

## Owner And Status

Owner and lifecycle status are tracked in `specs/component.spec.json`. Update that contract before changing public integration behavior.

<!-- sdkwork:sdk-docs:start -->
<!-- sdkwork-docs:hash=624968fe850d151603d999e10a7285b5c60b7ec585af14660d84971ba9a1b078 template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork Community Open API SDK |
| SDK family | `sdkwork-community-sdk` |
| SDK owner | `sdkwork-community` |
| API authority | `sdkwork-community-open-api` |
| Surface | `open-api` |
| API prefix | `/community/v3/api` |
| Protocol | `http-openapi` |
| Auth | anonymous |
| Primary client | `see generated README` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `community.categories.public` | `list` | `GET /community/v3/api/categories` | anonymous | `community.categories.public.list` | Community categories.public.list |
| `community.feed.public` | `list` | `GET /community/v3/api/feed` | anonymous | `community.feed.public.list` | Community feed.public.list (deprecated: use the standard feeds stream system) |
| `community.entries.public` | `retrieve` | `GET /community/v3/api/entries/{entryId}` | anonymous | `community.entries.public.retrieve` | Community entries.public.retrieve |
| `community.entries.publicBySlug` | `retrieve` | `GET /community/v3/api/entries/by_slug/{slug}` | anonymous | `community.entries.publicBySlug.retrieve` | Community entries.publicBySlug.retrieve |

### Language Packages

| Language | Package | Install | Workspace | Status |
| --- | --- | --- | --- | --- |
| TypeScript | `@sdkwork/community-sdk` | `npm install @sdkwork/community-sdk` | `sdkwork-community-sdk-typescript` | materialized |

### Dependency SDKs

No dependency SDKs declared (`sdkDependencies: []`).

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [community-sdk-integration/SKILL.md](skills/community-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))
- Generated language READMEs: `sdkwork-community-sdk-typescript/generated/server-openapi/README.md`

### Regenerate And Verify

Run from the repository root:

```bash
node sdks/sdkwork-community-sdk/bin/generate-sdk.mjs
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
