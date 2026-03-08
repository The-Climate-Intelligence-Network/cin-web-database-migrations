CREATE TABLE languages (
  code TEXT PRIMARY KEY,
  name TEXT NOT NULL
);

INSERT INTO languages (code, name) VALUES
('en','English'),
('si','Sinhala'),
('ta','Tamil');

CREATE TABLE pages_translations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  page_id UUID REFERENCES pages(id) ON DELETE CASCADE,
  language_code TEXT REFERENCES languages(code),
  title TEXT,
  content JSONB,
  seo_title TEXT,
  seo_description TEXT,
  UNIQUE(page_id, language_code)
);

CREATE TABLE knowledge_resources_translations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  knowledge_resource_id UUID REFERENCES knowledge_resources(id) ON DELETE CASCADE,
  language_code TEXT REFERENCES languages(code),
  title TEXT,
  summary TEXT,
  content JSONB,
  UNIQUE(knowledge_resource_id, language_code)
);

CREATE TABLE insights_translations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  insight_id UUID REFERENCES insights(id) ON DELETE CASCADE,
  language_code TEXT REFERENCES languages(code),
  title TEXT,
  summary TEXT,
  content JSONB,
  UNIQUE(insight_id, language_code)
);

CREATE TABLE datasets_translations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  dataset_id UUID REFERENCES datasets(id) ON DELETE CASCADE,
  language_code TEXT REFERENCES languages(code),
  title TEXT,
  description TEXT,
  methodology_notes TEXT,
  UNIQUE(dataset_id, language_code)
);

CREATE TABLE tools_translations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tool_id UUID REFERENCES tools(id) ON DELETE CASCADE,
  language_code TEXT REFERENCES languages(code),
  name TEXT,
  description TEXT,
  UNIQUE(tool_id, language_code)
);

CREATE TABLE categories_translations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  category_id UUID REFERENCES categories(id) ON DELETE CASCADE,
  language_code TEXT REFERENCES languages(code),
  name TEXT,
  description TEXT,
  UNIQUE(category_id, language_code)
);

CREATE TABLE tags_translations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tag_id UUID REFERENCES tags(id) ON DELETE CASCADE,
  language_code TEXT REFERENCES languages(code),
  name TEXT,
  UNIQUE(tag_id, language_code)
);

