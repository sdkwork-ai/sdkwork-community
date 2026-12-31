# sdkwork-community-app-sdk

Domain: communication
Capability: community
Package type: sdk-family
Status: standardized

This README is the SDKWork module entrypoint for `sdkwork-community-app-sdk`. The machine-readable component contract is `specs/component.spec.json`; canonical standards are under `../../../sdkwork-specs/`.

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
- `node sdks/sdkwork-community-app-sdk/bin/generate-sdk.mjs`

## Owner And Status

Owner and lifecycle status are tracked in `specs/component.spec.json`. Update that contract before changing public integration behavior.

<!-- sdkwork:sdk-docs:start -->
<!-- sdkwork-docs:hash=fcc98c90692dbbf886a1c91f6c0a87e335adc2f541c8fbe246f175e497f49b4f template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork Community App API SDK |
| SDK family | `sdkwork-community-app-sdk` |
| SDK owner | `sdkwork-community` |
| API authority | `sdkwork-community-app-api` |
| Surface | `app-api` |
| API prefix | `/app/v3/api` |
| Protocol | `http-openapi` |
| Auth | anonymous, dual-token |
| Primary client | `see generated README` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `community.categories` | `list` | `GET /app/v3/api/community/categories` | dual-token | `community.categories.list` | Community categories.list |
| `community.categories` | `create` | `POST /app/v3/api/community/categories` | dual-token | `community.categories.create` | Community categories.create |
| `community.categories` | `retrieve` | `GET /app/v3/api/community/categories/{categoryId}` | dual-token | `community.categories.retrieve` | Community categories.retrieve |
| `community.categories` | `update` | `PATCH /app/v3/api/community/categories/{categoryId}` | dual-token | `community.categories.update` | Community categories.update |
| `community.categories` | `delete` | `DELETE /app/v3/api/community/categories/{categoryId}` | dual-token | `community.categories.delete` | Community categories.delete |
| `community.categories` | `join` | `POST /app/v3/api/community/categories/{categoryId}/join` | dual-token | `community.categories.join` | Community categories.join |
| `community.members` | `list` | `GET /app/v3/api/community/categories/{categoryId}/members` | dual-token | `community.members.list` | Community members.list |
| `community.members` | `retrieve` | `GET /app/v3/api/community/categories/{categoryId}/members/current` | dual-token | `community.members.retrieve` | Community members.current |
| `community.members` | `update` | `PATCH /app/v3/api/community/categories/{categoryId}/members/{memberId}` | dual-token | `community.members.update` | Community members.update |
| `community.members` | `delete` | `DELETE /app/v3/api/community/categories/{categoryId}/members/{memberId}` | dual-token | `community.members.delete` | Community members.remove |
| `community.members` | `activate` | `POST /app/v3/api/community/categories/{categoryId}/members/activate` | dual-token | `community.members.activate` | Community members.activate |
| `community.tiers` | `list` | `GET /app/v3/api/community/categories/{categoryId}/tiers` | dual-token | `community.tiers.list` | Community tiers.list |
| `community.tiers` | `create` | `POST /app/v3/api/community/categories/{categoryId}/tiers` | dual-token | `community.tiers.create` | Community tiers.create |
| `community.tiers` | `update` | `PATCH /app/v3/api/community/categories/{categoryId}/tiers/{tierId}` | dual-token | `community.tiers.update` | Community tiers.update |
| `community.tiers` | `delete` | `DELETE /app/v3/api/community/categories/{categoryId}/tiers/{tierId}` | dual-token | `community.tiers.delete` | Community tiers.delete |
| `community.tiers` | `publish` | `POST /app/v3/api/community/categories/{categoryId}/tiers/{tierId}/publish` | dual-token | `community.tiers.publish` | Community tiers.publish |
| `community.tiers` | `unpublish` | `POST /app/v3/api/community/categories/{categoryId}/tiers/{tierId}/unpublish` | dual-token | `community.tiers.unpublish` | Community tiers.unpublish |
| `community.groups` | `list` | `GET /app/v3/api/community/categories/{categoryId}/groups` | dual-token | `community.groups.list` | Community groups.list |
| `community.groups` | `create` | `POST /app/v3/api/community/categories/{categoryId}/groups` | dual-token | `community.groups.create` | Community groups.create |
| `community.groups` | `update` | `PATCH /app/v3/api/community/categories/{categoryId}/groups/{groupId}` | dual-token | `community.groups.update` | Community groups.update |
| `community.groups` | `delete` | `DELETE /app/v3/api/community/categories/{categoryId}/groups/{groupId}` | dual-token | `community.groups.delete` | Community groups.remove |
| `community.feed` | `list` | `GET /app/v3/api/community/feed` | anonymous | `community.feed.list` | Community feed.list (deprecated: use the standard feeds stream system) |
| `community.entries` | `retrieve` | `GET /app/v3/api/community/entries/{entryId}` | dual-token | `community.entries.retrieve` | Community entries.retrieve |
| `community.entries` | `update` | `PATCH /app/v3/api/community/entries/{entryId}` | dual-token | `community.entries.update` | Community entries.update |
| `community.entries` | `delete` | `DELETE /app/v3/api/community/entries/{entryId}` | dual-token | `community.entries.delete` | Community entries.delete |
| `community.entries.recommendations` | `list` | `GET /app/v3/api/community/entries/{entryId}/recommendations` | dual-token | `community.entries.recommendations.list` | Community entries.recommendations.list |
| `community.entries` | `create` | `POST /app/v3/api/community/entries` | dual-token | `community.entries.create` | Community entries.create |
| `community.entries.publicationReadiness` | `retrieve` | `GET /app/v3/api/community/entries/{entryId}/publication_readiness` | dual-token | `community.entries.publicationReadiness.retrieve` | Community entries.publicationReadiness.retrieve |
| `community.reactions` | `create` | `POST /app/v3/api/community/entries/{entryId}/reactions` | dual-token | `community.reactions.create` | Community reactions.set |
| `community.comments` | `list` | `GET /app/v3/api/community/entries/{entryId}/comments` | dual-token | `community.comments.list` | Community comments.list |
| `community.comments` | `create` | `POST /app/v3/api/community/entries/{entryId}/comments` | dual-token | `community.comments.create` | Community comments.create |

### Language Packages

| Language | Package | Install | Workspace | Status |
| --- | --- | --- | --- | --- |
| TypeScript | `@sdkwork/community-app-sdk` | `npm install @sdkwork/community-app-sdk` | `sdkwork-community-app-sdk-typescript` | materialized |
| Flutter | `sdkwork_community_app_sdk` | `flutter pub add sdkwork_community_app_sdk` | `sdkwork-community-app-sdk-flutter` | materialized |

### Dependency SDKs

No dependency SDKs declared (`sdkDependencies: []`).

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [community-app-sdk-integration/SKILL.md](skills/community-app-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))
- Generated language READMEs: `sdkwork-community-app-sdk-typescript/generated/server-openapi/README.md`, `sdkwork-community-app-sdk-flutter/generated/server-openapi/README.md`

### Regenerate And Verify

Run from the repository root:

```bash
node sdks/sdkwork-community-app-sdk/bin/generate-sdk.mjs
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
