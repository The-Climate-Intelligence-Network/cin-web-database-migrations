-- Enable extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- =========================
-- AUTHORS
-- =========================

CREATE TABLE authors (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  bio TEXT,
  profile_image TEXT,
  role TEXT,
  external_profile_url TEXT,
  social_links JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- PAGE TYPES
-- =========================

CREATE TYPE page_type_enum AS ENUM (
  'standard',
  'legal',
  'governance',
  'transparency'
);

-- =========================
-- PAGES
-- =========================

CREATE TABLE pages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  content JSONB,
  page_type page_type_enum DEFAULT 'standard',
  seo_title TEXT,
  seo_description TEXT,
  status TEXT DEFAULT 'draft',
  published_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- KNOWLEDGE RESOURCES
-- =========================

CREATE TYPE knowledge_resource_type_enum AS ENUM (
  'internal_article',
  'external_article',
  'research_paper',
  'report',
  'dataset',
  'tool'
);

CREATE TABLE knowledge_resources (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  slug TEXT UNIQUE,
  summary TEXT,
  content JSONB,
  resource_type knowledge_resource_type_enum NOT NULL,
  category TEXT,
  featured_image TEXT,
  author_id UUID REFERENCES authors(id),
  external_url TEXT,
  source_name TEXT,
  publication_year INT,
  tags TEXT[],
  status TEXT DEFAULT 'draft',
  published_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- INSIGHTS
-- =========================

CREATE TABLE insights (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  summary TEXT,
  content JSONB NOT NULL,
  featured_image TEXT,
  author_id UUID REFERENCES authors(id),
  original_source_url TEXT,
  original_source_name TEXT,
  canonical_preference TEXT DEFAULT 'cin',
  tags TEXT[],
  status TEXT DEFAULT 'draft',
  published_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- NEWS
-- =========================

CREATE TABLE news (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  content JSONB,
  external_url TEXT,
  platform TEXT,
  published_at TIMESTAMP,
  status TEXT DEFAULT 'draft',
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- ANNUAL REPORTS
-- =========================

CREATE TABLE annual_reports (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  year INT NOT NULL,
  file_url TEXT NOT NULL,
  published_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- DATASETS METADATA
-- =========================

CREATE TYPE dataset_type_enum AS ENUM (
  'internal',
  'external'
);

CREATE TABLE datasets (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  dataset_type dataset_type_enum NOT NULL,
  source_name TEXT,
  source_url TEXT,
  methodology_notes TEXT,
  update_frequency TEXT,
  coverage_area TEXT,
  publication_year INT,
  tags TEXT[],
  status TEXT DEFAULT 'draft',
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- DASHBOARDS
-- =========================

CREATE TYPE dashboard_type_enum AS ENUM (
  'internal_visualization',
  'embedded_external'
);

CREATE TABLE dashboards (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  dashboard_type dashboard_type_enum NOT NULL,
  dataset_id UUID REFERENCES datasets(id),
  embed_url TEXT,
  status TEXT DEFAULT 'draft',
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- TOOLS DIRECTORY
-- =========================

CREATE TABLE tools (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT,
  tool_type TEXT,
  external_url TEXT NOT NULL,
  provider TEXT,
  tags TEXT[],
  status TEXT DEFAULT 'draft',
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- CONTACT SUBMISSIONS
-- =========================

CREATE TABLE contact_submissions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  message TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- DEVELOPER APPLICATIONS
-- =========================

CREATE TABLE developer_applications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  role_interest TEXT,
  github_url TEXT,
  message TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- =========================
-- INDEXES
-- =========================

CREATE INDEX idx_pages_slug ON pages(slug);
CREATE INDEX idx_knowledge_slug ON knowledge_resources(slug);
CREATE INDEX idx_insights_slug ON insights(slug);
CREATE INDEX idx_news_slug ON news(slug);
CREATE INDEX idx_datasets_type ON datasets(dataset_type);