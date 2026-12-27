-- sdkwork:migration
-- id: 0001_community_reference_indexes
-- engine: postgres
-- module: community
-- purpose: Revert the reference/tenant supporting indexes.
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (DROP INDEX CONCURRENTLY does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 60min

SET lock_timeout = '5s';
SET statement_timeout = '60min';

DROP INDEX CONCURRENTLY IF EXISTS idx_community_group_tenant_scope;
DROP INDEX CONCURRENTLY IF EXISTS idx_community_entry_category_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_community_comment_tenant_scope;
DROP INDEX CONCURRENTLY IF EXISTS idx_community_moderation_event_tenant_scope;
DROP INDEX CONCURRENTLY IF EXISTS idx_community_recommendation_snapshot_source_entry_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_community_recommendation_snapshot_recommended_entry_id;
