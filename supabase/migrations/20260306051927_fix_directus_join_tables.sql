-- =========================================
-- Fix Directus join tables (single PK + unique pair)
-- =========================================

-- knowledge_resource_categories
ALTER TABLE knowledge_resource_categories
DROP CONSTRAINT IF EXISTS knowledge_resource_categories_pkey;

ALTER TABLE knowledge_resource_categories
ADD COLUMN IF NOT EXISTS id UUID DEFAULT gen_random_uuid();

ALTER TABLE knowledge_resource_categories
ADD CONSTRAINT knowledge_resource_categories_pk PRIMARY KEY (id);

ALTER TABLE knowledge_resource_categories
ADD CONSTRAINT knowledge_resource_categories_unique
UNIQUE (knowledge_resource_id, category_id);


-- knowledge_resource_tags
ALTER TABLE knowledge_resource_tags
DROP CONSTRAINT IF EXISTS knowledge_resource_tags_pkey;

ALTER TABLE knowledge_resource_tags
ADD COLUMN IF NOT EXISTS id UUID DEFAULT gen_random_uuid();

ALTER TABLE knowledge_resource_tags
ADD CONSTRAINT knowledge_resource_tags_pk PRIMARY KEY (id);

ALTER TABLE knowledge_resource_tags
ADD CONSTRAINT knowledge_resource_tags_unique
UNIQUE (knowledge_resource_id, tag_id);


-- insight_categories
ALTER TABLE insight_categories
DROP CONSTRAINT IF EXISTS insight_categories_pkey;

ALTER TABLE insight_categories
ADD COLUMN IF NOT EXISTS id UUID DEFAULT gen_random_uuid();

ALTER TABLE insight_categories
ADD CONSTRAINT insight_categories_pk PRIMARY KEY (id);

ALTER TABLE insight_categories
ADD CONSTRAINT insight_categories_unique
UNIQUE (insight_id, category_id);


-- insight_tags
ALTER TABLE insight_tags
DROP CONSTRAINT IF EXISTS insight_tags_pkey;

ALTER TABLE insight_tags
ADD COLUMN IF NOT EXISTS id UUID DEFAULT gen_random_uuid();

ALTER TABLE insight_tags
ADD CONSTRAINT insight_tags_pk PRIMARY KEY (id);

ALTER TABLE insight_tags
ADD CONSTRAINT insight_tags_unique
UNIQUE (insight_id, tag_id);


-- dataset_categories
ALTER TABLE dataset_categories
DROP CONSTRAINT IF EXISTS dataset_categories_pkey;

ALTER TABLE dataset_categories
ADD COLUMN IF NOT EXISTS id UUID DEFAULT gen_random_uuid();

ALTER TABLE dataset_categories
ADD CONSTRAINT dataset_categories_pk PRIMARY KEY (id);

ALTER TABLE dataset_categories
ADD CONSTRAINT dataset_categories_unique
UNIQUE (dataset_id, category_id);


-- dataset_tags
ALTER TABLE dataset_tags
DROP CONSTRAINT IF EXISTS dataset_tags_pkey;

ALTER TABLE dataset_tags
ADD COLUMN IF NOT EXISTS id UUID DEFAULT gen_random_uuid();

ALTER TABLE dataset_tags
ADD CONSTRAINT dataset_tags_pk PRIMARY KEY (id);

ALTER TABLE dataset_tags
ADD CONSTRAINT dataset_tags_unique
UNIQUE (dataset_id, tag_id);


-- tool_categories
ALTER TABLE tool_categories
DROP CONSTRAINT IF EXISTS tool_categories_pkey;

ALTER TABLE tool_categories
ADD COLUMN IF NOT EXISTS id UUID DEFAULT gen_random_uuid();

ALTER TABLE tool_categories
ADD CONSTRAINT tool_categories_pk PRIMARY KEY (id);

ALTER TABLE tool_categories
ADD CONSTRAINT tool_categories_unique
UNIQUE (tool_id, category_id);


-- tool_tags
ALTER TABLE tool_tags
DROP CONSTRAINT IF EXISTS tool_tags_pkey;

ALTER TABLE tool_tags
ADD COLUMN IF NOT EXISTS id UUID DEFAULT gen_random_uuid();

ALTER TABLE tool_tags
ADD CONSTRAINT tool_tags_pk PRIMARY KEY (id);

ALTER TABLE tool_tags
ADD CONSTRAINT tool_tags_unique
UNIQUE (tool_id, tag_id);