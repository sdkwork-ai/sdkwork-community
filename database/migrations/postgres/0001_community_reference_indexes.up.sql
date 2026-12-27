-- sdkwork:migration
-- id: 0001_community_reference_indexes
-- engine: postgres
-- module: community
-- purpose: Add leading supporting indexes for reference/foreign-key columns
--   and tenant-leading indexes for tenant-scoped tables without one
--   (DATABASE_SPEC.md sections 10.1 and 10.2, DB180).
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (concurrent builds; does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 60min
--
-- Run each statement outside a transaction (CREATE INDEX CONCURRENTLY is
-- rejected inside one). An interrupted build may leave an invalid index; drop
-- that exact invalid index and rerun.

SET lock_timeout = '5s';
SET statement_timeout = '60min';

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_community_group_tenant_scope
    ON community_group (tenant_id, id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_community_entry_category_id
    ON community_entry (category_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_community_comment_tenant_scope
    ON community_comment (tenant_id, id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_community_moderation_event_tenant_scope
    ON community_moderation_event (tenant_id, id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_community_recommendation_snapshot_source_entry_id
    ON community_recommendation_snapshot (source_entry_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_community_recommendation_snapshot_recommended_entry_id
    ON community_recommendation_snapshot (recommended_entry_id);
