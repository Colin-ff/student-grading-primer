-- Governance groups info.
CREATE TABLE governance_groups (
    group_id UUID PRIMARY KEY,

    group_name TEXT NOT NULL,

    group_type_id UUID NOT NULL REFERENCES group_types(group_type_id),

    lifecycle_status TEXT NOT NULL,

    date_established DATE,

    date_initial_submission DATE DEFAULT CURRENT_DATE,

    statement_of_purpose TEXT NOT NULL,

    scope TEXT,

    powers TEXT,

    meeting_frequency_yearly INTEGER,

    standard_meeting_duration_hours NUMERIC(4,2) NOT NULL,

    original_tor_url TEXT,
);

-- People's info.
CREATE TABLE people (
    person_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    zid TEXT,

    name TEXT NOT NULL,

    email TEXT,

    -- password_hash TEXT
)

-- Membership of people in groups, with role (chair, secretary, member).
CREATE TABLE memberships (
    membership_id UUID PRIMARY KEY,

    group_id UUID NOT NULL REFERENCES governance_groups(group_id),

    person_id UUID NOT NULL REFERENCES people(person_id),

    role TEXT NOT NULL CHECK (
        role IN ('chair', 'secretary', 'member')
    ),
);

-- recode all relationships between groups, e.g. sub-group, parent-group, etc.
CREATE TABLE group_relationships (
    relation_id UUID PRIMARY KEY,

    source_group_id UUID NOT NULL REFERENCES governance_groups(group_id),

    target_group_id UUID NOT NULL REFERENCES governance_groups(group_id),

    relation_type TEXT NOT NULL REFERENCES relationship_types(relation_type_id),
);



-- Multiple types of groups, e.g. committee, working group, etc.
CREATE TABLE group_types (
    group_type_id UUID PRIMARY KEY,

    group_type_name TEXT NOT NULL UNIQUE,

    descriptions TEXT,
);


-- Some ToR have list of action/outcomes.
CREATE TABLE group_objectives (
    objective_id UUID PRIMARY KEY,

    group_id UUID NOT NULL REFERENCES governance_groups(group_id),

    objective_text TEXT NOT NULL,
);

-- List of external link(SharePoint/ RAMS).
CREATE TABLE group_linked_materials (
    material_id UUID PRIMARY KEY,

    group_id UUID NOT NULL REFERENCES governance_groups(group_id),

    material_title TEXT,

    material_type TEXT,

    external_url TEXT NOT NULL,

    descriptions TEXT,
);


-- Multiple types of relationships, e.g. sub-group, parent-group, etc.
CREATE TABLE relationship_types (
    relation_type_id UUID PRIMARY,

    relation_type_name TEXT NOT NULL UNIQUE,

    descriptions TEXT,

    -- is_directed BOOLEAN NOT NULL DEFAULT TRUE,
);
