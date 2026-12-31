# sdkwork-community-backend-sdk

Domain: communication
Capability: community
Package type: sdk-family
Status: standardized

This README is the SDKWork module entrypoint for `sdkwork-community-backend-sdk`. The machine-readable component contract is `specs/component.spec.json`; canonical standards are under `../../../sdkwork-specs/`.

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
- `node sdks/sdkwork-community-backend-sdk/bin/generate-sdk.mjs`

## Owner And Status

Owner and lifecycle status are tracked in `specs/component.spec.json`. Update that contract before changing public integration behavior.

<!-- sdkwork:sdk-docs:start -->
<!-- sdkwork-docs:hash=bc17a78d458b69b2810d7eecc1b7c4362287d0c2682e4f5a462c47dba12fee76 template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork Community Backend API SDK |
| SDK family | `sdkwork-community-backend-sdk` |
| SDK owner | `sdkwork-community` |
| API authority | `sdkwork-community-backend-api` |
| Surface | `backend-api` |
| API prefix | `/backend/v3/api` |
| Protocol | `http-openapi` |
| Auth | dual-token |
| Primary client | `see generated README` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `community.categories.management` | `list` | `GET /backend/v3/api/community/categories` | dual-token | `community.categories.management.list` | Community categories.management.list |
| `community.categories` | `create` | `POST /backend/v3/api/community/categories` | dual-token | `community.categories.create` | Community categories.create |
| `community.categories` | `update` | `PATCH /backend/v3/api/community/categories/{categoryId}` | dual-token | `community.categories.update` | Community categories.update |
| `community.categories` | `delete` | `DELETE /backend/v3/api/community/categories/{categoryId}` | dual-token | `community.categories.delete` | Community categories.delete |
| `community.circles` | `update` | `PATCH /backend/v3/api/community/circles/{categoryId}` | dual-token | `community.circles.update` | Community circles.update |
| `community.entries.management` | `list` | `GET /backend/v3/api/community/entries` | dual-token | `community.entries.management.list` | Community entries.management.list |
| `community.entries.moderation` | `create` | `POST /backend/v3/api/community/entries/{entryId}/moderation` | dual-token | `community.entries.moderation.create` | Community entries.moderation.create |
| `community.entries` | `feature` | `POST /backend/v3/api/community/entries/{entryId}/feature` | dual-token | `community.entries.feature` | Community entries.feature |
| `community.entries` | `pin` | `POST /backend/v3/api/community/entries/{entryId}/pin` | dual-token | `community.entries.pin` | Community entries.pin |
| `community.entries` | `delete` | `DELETE /backend/v3/api/community/entries/{entryId}` | dual-token | `community.entries.delete` | Community entries.delete |
| `community.moderation.queue` | `list` | `GET /backend/v3/api/community/moderation/queue` | dual-token | `community.moderation.queue.list` | Community moderation.queue.list |
| `community.recommendations` | `rebuild` | `POST /backend/v3/api/community/recommendations/rebuild` | dual-token | `community.recommendations.rebuild` | Community recommendations.rebuild |
| `community.members.management` | `list` | `GET /backend/v3/api/community/members` | dual-token | `community.members.management.list` | Community members.management.list |
| `community.members` | `create` | `POST /backend/v3/api/community/members` | dual-token | `community.members.create` | Community members.create |
| `community.members` | `update` | `PATCH /backend/v3/api/community/members/{memberId}` | dual-token | `community.members.update` | Community members.update |
| `community.members` | `delete` | `DELETE /backend/v3/api/community/members/{memberId}` | dual-token | `community.members.delete` | Community members.delete |
| `community.groups.management` | `list` | `GET /backend/v3/api/community/groups` | dual-token | `community.groups.management.list` | Community groups.management.list |
| `community.groups` | `create` | `POST /backend/v3/api/community/groups` | dual-token | `community.groups.create` | Community groups.create |
| `community.groups` | `update` | `PATCH /backend/v3/api/community/groups/{groupId}` | dual-token | `community.groups.update` | Community groups.update |
| `community.groups` | `delete` | `DELETE /backend/v3/api/community/groups/{groupId}` | dual-token | `community.groups.delete` | Community groups.delete |
| `community.tiers.management` | `list` | `GET /backend/v3/api/community/tiers` | dual-token | `community.tiers.management.list` | Community tiers.management.list |
| `community.tiers` | `create` | `POST /backend/v3/api/community/tiers` | dual-token | `community.tiers.create` | Community tiers.create |
| `community.tiers` | `update` | `PATCH /backend/v3/api/community/tiers/{tierId}` | dual-token | `community.tiers.update` | Community tiers.update |
| `community.tiers` | `delete` | `DELETE /backend/v3/api/community/tiers/{tierId}` | dual-token | `community.tiers.delete` | Community tiers.delete |
| `community.tiers` | `publish` | `POST /backend/v3/api/community/tiers/{tierId}/publish` | dual-token | `community.tiers.publish` | Community tiers.publish |
| `community.tiers` | `unpublish` | `POST /backend/v3/api/community/tiers/{tierId}/unpublish` | dual-token | `community.tiers.unpublish` | Community tiers.unpublish |

### Language Packages

| Language | Package | Install | Workspace | Status |
| --- | --- | --- | --- | --- |
| TypeScript | `@sdkwork/community-backend-sdk` | `npm install @sdkwork/community-backend-sdk` | `sdkwork-community-backend-sdk-typescript` | materialized |

### Dependency SDKs

No dependency SDKs declared (`sdkDependencies: []`).

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [community-backend-sdk-integration/SKILL.md](skills/community-backend-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))
- Generated language READMEs: `sdkwork-community-backend-sdk-typescript/generated/server-openapi/README.md`

### Regenerate And Verify

Run from the repository root:

```bash
node sdks/sdkwork-community-backend-sdk/bin/generate-sdk.mjs
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
