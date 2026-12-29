-- Official paid circles: Birdcoder VIP circle and AI relay-station alliance.
--
-- New circles: Birdcoder VIP Membership (paid, from ¥199/year) and
-- AI Relay Station Alliance (paid, from ¥299/year). Every official paid circle
-- ships with three membership tiers (Standard/Plus/VIP style). Tiers are seeded
-- UNPUBLISHED (enabled = FALSE, catalog_package_id = NULL): the community
-- service startup bootstrap publishes official tiers (registers the
-- purchasable membership package through the backend) so the purchase
-- surface is ready to use.

-- ---------------------------------------------------------------------------
-- 1. New official circles (community_category)
-- ---------------------------------------------------------------------------
INSERT INTO community_category (
    id, tenant_id, slug, title, description, cover_image, avatar, owner_id,
    member_count, post_count, is_paid, price, tags, priority, enabled,
    is_recommended, created_at, updated_at
)
VALUES
    (
        'community-circle-official-birdcoder-vip', '100001', 'official-birdcoder-vip',
        'Birdcoder VIP Membership',
        'Official Birdcoder VIP circle: deep source-code analysis, live technical Q&A, 1v1 consulting, and referral / monetization guidance for senior developers.',
        'https://placehold.co/800x400/0891b2/ffffff/png?text=Birdcoder+VIP',
        'https://api.dicebear.com/7.x/initials/png?seed=Birdcoder+VIP&backgroundColor=0891b2',
        'sdkwork-official', 1, 1, TRUE, 199,
        ARRAY['VIP', 'Source Analysis', 'Career Growth', 'Official'], 85, TRUE, TRUE,
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
    ),
    (
        'community-circle-official-ai-relay', '100001', 'official-ai-relay',
        'AI Relay Station Alliance',
        'Official AI relay-station alliance: upstream channel sourcing, pricing intelligence, and group purchasing connecting relay operators with technical teams.',
        'https://placehold.co/800x400/d97706/ffffff/png?text=AI+Relay',
        'https://api.dicebear.com/7.x/initials/png?seed=AI+Relay&backgroundColor=d97706',
        'sdkwork-official', 1, 1, TRUE, 19999,
        ARRAY['AI Relay', 'Channels', 'Alliance', 'Official'], 75, TRUE, TRUE,
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
    )
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    cover_image = EXCLUDED.cover_image,
    avatar = EXCLUDED.avatar,
    owner_id = EXCLUDED.owner_id,
    member_count = EXCLUDED.member_count,
    post_count = EXCLUDED.post_count,
    is_paid = EXCLUDED.is_paid,
    price = EXCLUDED.price,
    tags = EXCLUDED.tags,
    priority = EXCLUDED.priority,
    is_recommended = EXCLUDED.is_recommended,
    enabled = EXCLUDED.enabled,
    updated_at = EXCLUDED.updated_at;

-- ---------------------------------------------------------------------------
-- 2. Official membership (community_member): owner of the new circles
-- ---------------------------------------------------------------------------
INSERT INTO community_member (
    id, tenant_id, category_id, user_id, user_name, role, status, bio,
    joined_at, created_at, updated_at
)
SELECT
    'community-member-' || community_category.id || '-official-owner',
    '100001',
    community_category.id,
    'sdkwork-official',
    'SDKWork Official',
    'owner',
    'active',
    'SDKWork official team responsible for circle content operations and Q&A.',
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM community_category
WHERE community_category.tenant_id = '100001'
  AND community_category.id IN (
      'community-circle-official-birdcoder-vip',
      'community-circle-official-ai-relay'
  )
ON CONFLICT (tenant_id, category_id, user_id) DO UPDATE SET
    user_name = EXCLUDED.user_name,
    role = EXCLUDED.role,
    status = EXCLUDED.status,
    bio = EXCLUDED.bio,
    updated_at = EXCLUDED.updated_at;

-- ---------------------------------------------------------------------------
-- 3. Official welcome entries for the new circles
-- ---------------------------------------------------------------------------
INSERT INTO community_entry (
    id, tenant_id, category_id, author_id, author_name, slug, kind, title,
    excerpt, review_state, is_featured, is_pinned, has_accepted_answer,
    comment_count, reaction_count, share_count, view_count,
    published_at, last_activity_at, created_at, updated_at
)
VALUES
    (
        'community-entry-official-birdcoder-vip-welcome', '100001',
        'community-circle-official-birdcoder-vip', 'sdkwork-official', 'SDKWork Official',
        'official-birdcoder-vip-welcome', 'announcement',
        'Welcome to Birdcoder VIP Membership',
        'Deep source-code analysis, live technical Q&A, 1v1 consulting, and referral / monetization guidance for senior developers.',
        'approved', TRUE, TRUE, FALSE, 0, 0, 0, 0,
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
    ),
    (
        'community-entry-official-ai-relay-welcome', '100001',
        'community-circle-official-ai-relay', 'sdkwork-official', 'SDKWork Official',
        'official-ai-relay-welcome', 'announcement',
        'Welcome to the AI Relay Station Alliance',
        'Upstream channel sourcing, pricing intelligence, and group purchasing to help relay operators grow their AI business together.',
        'approved', TRUE, TRUE, FALSE, 0, 0, 0, 0,
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
    )
ON CONFLICT (id) DO UPDATE SET
    category_id = EXCLUDED.category_id,
    author_id = EXCLUDED.author_id,
    author_name = EXCLUDED.author_name,
    title = EXCLUDED.title,
    excerpt = EXCLUDED.excerpt,
    review_state = EXCLUDED.review_state,
    is_featured = EXCLUDED.is_featured,
    is_pinned = EXCLUDED.is_pinned,
    published_at = EXCLUDED.published_at,
    last_activity_at = EXCLUDED.last_activity_at,
    updated_at = EXCLUDED.updated_at;

INSERT INTO community_entry_body (entry_id, body_markdown, body_format, content_checksum, updated_at)
VALUES
    (
        'community-entry-official-birdcoder-vip-welcome',
        'Welcome to **Birdcoder VIP Membership**!\n\nOfficial VIP circle for senior developers:\n\n- Deep source-code analysis and practical walkthroughs\n- Live technical Q&A and monthly closed-door sessions\n- 1v1 technical consulting and career guidance\n- Referral opportunities and monetization guidance\n\nPurchase a membership to view all content and join the official chat group.',
        'markdown', NULL, CURRENT_TIMESTAMP
    ),
    (
        'community-entry-official-ai-relay-welcome',
        'Welcome to the **AI Relay Station Alliance**!\n\nOfficial alliance connecting AI relay operators and technical teams, with five progressive membership tiers:\n\n- **Alliance Member** ¥19999/year: all circle content, official chat group, industry pricing intelligence\n- **Senior Member** ¥39999/year: + upstream channel sourcing, group purchasing, monthly closed-door exchange\n- **Core Member** ¥79999/year: + dedicated account manager, platform technical integration support, quarterly operations report\n- **Strategic Partner** ¥129999/year: + co-marketing resources, regional channel protection, annual summit speaking slot\n- **Founding Partner** ¥199999/year: + custom channel plan, joint R&D, 1v1 strategy consulting, founding honorary status\n\nPurchase a membership to unlock all benefits of the selected tier.',
        'markdown', NULL, CURRENT_TIMESTAMP
    )
ON CONFLICT (entry_id) DO UPDATE SET
    body_markdown = EXCLUDED.body_markdown,
    body_format = EXCLUDED.body_format,
    updated_at = EXCLUDED.updated_at;

INSERT INTO community_entry_tag (entry_id, tag_id)
VALUES
    ('community-entry-official-birdcoder-vip-welcome', 'community-tag-official-welcome'),
    ('community-entry-official-ai-relay-welcome', 'community-tag-official-welcome')
ON CONFLICT (entry_id, tag_id) DO NOTHING;

-- ---------------------------------------------------------------------------
-- 4. Official groups for the new circles
-- ---------------------------------------------------------------------------
INSERT INTO community_group (
    id, tenant_id, category_id, name, platform, description, member_count,
    qr_codes, created_at, updated_at
)
SELECT
    'community-group-' || community_category.id || '-official-wechat',
    '100001',
    community_category.id,
    community_category.title || ' Official Chat',
    'wechat',
    community_category.title || ' official WeChat group; scan to join and talk with the official team and other members.',
    1,
    '[]'::jsonb,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM community_category
WHERE community_category.tenant_id = '100001'
  AND community_category.id IN (
      'community-circle-official-birdcoder-vip',
      'community-circle-official-ai-relay'
  )
ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
    description = EXCLUDED.description,
    updated_at = EXCLUDED.updated_at;

-- ---------------------------------------------------------------------------
-- 5. Membership tiers for the new paid circles
--    (unpublished; the startup bootstrap publishes official tiers)
-- ---------------------------------------------------------------------------
INSERT INTO community_membership_tier (
    id, tenant_id, category_id, name, description, price, duration_days,
    benefits, catalog_package_id, sort_order, enabled, created_at, updated_at
)
VALUES
    -- Birdcoder VIP Membership
    ('community-tier-official-birdcoder-standard', '100001', 'community-circle-official-birdcoder-vip',
     'Standard Member', 'All circle content and official chat group', 199, 365,
     '["All circle content", "Official chat group", "Code resource library"]', NULL, 1, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('community-tier-official-birdcoder-plus', '100001', 'community-circle-official-birdcoder-vip',
     'Plus Member', 'Standard benefits + source analysis and monthly live Q&A', 399, 365,
     '["All circle content", "Official chat group", "Code resource library", "Deep source analysis", "Monthly live Q&A"]', NULL, 2, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('community-tier-official-birdcoder-vip', '100001', 'community-circle-official-birdcoder-vip',
     'VIP Member', 'Plus benefits + 1v1 technical consulting and referral guidance', 799, 365,
     '["All circle content", "Official chat group", "Code resource library", "Deep source analysis", "Monthly live Q&A", "1v1 technical consulting", "Referral and monetization guidance"]', NULL, 3, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

    -- AI Relay Station Alliance
    ('community-tier-official-relay-member', '100001', 'community-circle-official-ai-relay',
     'Alliance Member', 'Tier L1: all circle content, official chat group, and industry pricing intelligence', 19999, 365,
     '["All circle content", "Official chat group", "Industry pricing intelligence"]', NULL, 1, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('community-tier-official-relay-senior', '100001', 'community-circle-official-ai-relay',
     'Senior Member', 'Tier L2: Alliance benefits + upstream channel sourcing and group purchasing', 39999, 365,
     '["All circle content", "Official chat group", "Industry pricing intelligence", "Upstream channel sourcing", "Group purchasing", "Monthly closed-door exchange"]', NULL, 2, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('community-tier-official-relay-core', '100001', 'community-circle-official-ai-relay',
     'Core Member', 'Tier L3: Senior benefits + dedicated account manager and technical integration support', 79999, 365,
     '["All circle content", "Official chat group", "Industry pricing intelligence", "Upstream channel sourcing", "Group purchasing", "Monthly closed-door exchange", "Dedicated account manager", "Platform technical integration support", "Quarterly operations report"]', NULL, 3, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('community-tier-official-relay-strategic', '100001', 'community-circle-official-ai-relay',
     'Strategic Partner', 'Tier L4: Core benefits + co-marketing and regional channel protection', 129999, 365,
     '["All circle content", "Official chat group", "Industry pricing intelligence", "Upstream channel sourcing", "Group purchasing", "Monthly closed-door exchange", "Dedicated account manager", "Platform technical integration support", "Quarterly operations report", "Co-marketing resources", "Regional channel protection", "Annual summit speaking slot"]', NULL, 4, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('community-tier-official-relay-founding', '100001', 'community-circle-official-ai-relay',
     'Founding Partner', 'Tier L5: Strategic benefits + custom channel plan and joint R&D', 199999, 365,
     '["All circle content", "Official chat group", "Industry pricing intelligence", "Upstream channel sourcing", "Group purchasing", "Monthly closed-door exchange", "Dedicated account manager", "Platform technical integration support", "Quarterly operations report", "Co-marketing resources", "Regional channel protection", "Annual summit speaking slot", "Custom channel plan", "Joint R&D", "1v1 strategy consulting", "Founding honorary status"]', NULL, 5, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
    description = EXCLUDED.description,
    price = EXCLUDED.price,
    duration_days = EXCLUDED.duration_days,
    benefits = EXCLUDED.benefits,
    sort_order = EXCLUDED.sort_order,
    updated_at = EXCLUDED.updated_at;
