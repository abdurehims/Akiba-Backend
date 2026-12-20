--for users table
INSERT INTO
    users
values
    (
        Default,
        'abdurehim@gmail.com',
        '45@+as*4dw',
        TRUE,
        Default
    );

INSERT INTO
    users
values
    (
        Default,
        'abdurehim2@gmail.com',
        '56@+as*%6dsw',
        TRUE,
        Default
    );

INSERT INTO
    users
values
    (
        Default,
        'abdurehim3@gmail.com',
        '234§@+as*swe=',
        FALSE,
        Default
    );

INSERT INTO
    users
values
    (
        Default,
        'abdurehim4@gmail.com',
        '%6@+as*34d',
        FALSE,
        Default
    );

INSERT INTO
    users
values
    (
        Default,
        'abdurehim5@gmail.com',
        '()@+as%dw',
        TRUE,
        Default
    );

INSERT INTO
    users
values
    (
        Default,
        'abdurehim6@gmail.com',
        '%&!sddf@+as*2w',
        TRUE,
        Default
    ) ON CONFLICT (email) DO NOTHING;

--for categories
INSERT INTO
    categories (name)
values
    ('Python Programming'),
    ('Django Development'),
    ('PostgreSQL'),
    ('API Development'),
    ('Software Engineering'),
    ('Database Design'),
    ('Authentication'),
    ('Testing') ON CONFLICT (name) DO NOTHING;

---for ags--
INSERT INTO
    tags (name)
values
    ('python'),
    ('uv'),
    ('django'),
    ('orm'),
    ('postgresql'),
    ('sql'),
    ('3nf'),
    ('rest-api'),
    ('auth'),
    ('jwt'),
    ('pytest'),
    ('testing'),
    ('migrations') ON CONFLICT (name) DO NOTHING;

--documents
INSERT INTO
    documents (author_id, category_id, title, body, is_published)
SELECT
    u.id,
    c.id,
    v.title,
    v.body,
    v.is_published
FROM
    (
        VALUES
            (
                'abdurehim@gmail.com',
                'Python Programming',
                'Managing Environments with uv',
                'Use uv sync and uv run to keep dependencies locked and reproducible across machines.',
                TRUE
            ),
            (
                'abdurehim@gmail.com',
                'Python Programming',
                'Exceptions and Context Managers',
                'Use context managers for file and connection lifecycles so resources always close.',
                TRUE
            ),
            (
                'abdurehim2@gmail.com',
                'Django Development',
                'Project Layout and App Boundaries',
                'Separate views, serializers/schemas, and service functions so business logic stays testable.',
                TRUE
            ),
            (
                'abdurehim2@gmail.com',
                'Django Development',
                'Preventing N+1 Queries in ORM',
                'Use select_related for foreign keys and prefetch_related for many-to-many relations.',
                TRUE
            ),
            (
                'abdurehim3@gmail.com',
                'PostgreSQL',
                'Running SQL Scripts with psql',
                'Execute schema.sql and seed.sql with psql -d knowledge_base -f and inspect exit codes.',
                TRUE
            ),
            (
                'abdurehim3@gmail.com',
                'PostgreSQL',
                'Indexes and Query Plans',
                'Inspect EXPLAIN ANALYZE before adding B-tree or composite indexes on hot columns.',
                TRUE
            ),
            (
                'abdurehim4@gmail.com',
                'API Development',
                'REST Resource Naming and Status Codes',
                'Use plural nouns, consistent pagination, and accurate 2xx/4xx/5xx status codes.',
                TRUE
            ),
            (
                'abdurehim4@gmail.com',
                'API Development',
                'Idempotency Keys on Writes',
                'Require an Idempotency-Key header on retries to prevent duplicate records.',
                TRUE
            ),
            (
                'abdurehim5@gmail.com',
                'Software Engineering',
                'Safe Schema Rollouts',
                'Deploy expand-and-contract migrations so old and new app versions stay compatible.',
                TRUE
            ),
            (
                'abdurehim5@gmail.com',
                'Software Engineering',
                'Structured Error Responses',
                'Return machine-readable error codes and correlation IDs without leaking internals.',
                TRUE
            ),
            (
                'abdurehim@gmail.com',
                'Database Design',
                'Normalizing Tables to 3NF',
                'Eliminate repeating groups and transitive dependencies using lookup and join tables.',
                TRUE
            ),
            (
                'abdurehim2@gmail.com',
                'Database Design',
                'Foreign Key Delete Policies',
                'Choose CASCADE, RESTRICT, or SET NULL based on who owns the child lifecycle.',
                TRUE
            ),
            (
                'abdurehim3@gmail.com',
                'Authentication',
                'Password Hashing with Argon2 or bcrypt',
                'Never store raw passwords; use salted slow hashes and verify with constant-time checks.',
                TRUE
            ),
            (
                'abdurehim4@gmail.com',
                'Authentication',
                'Access and Refresh Token Rotation',
                'Keep access tokens short-lived and rotate refresh tokens on each renewal.',
                TRUE
            ),
            (
                'abdurehim5@gmail.com',
                'Testing',
                'Database Fixtures in pytest',
                'Wrap tests in transactions or truncate cleanly so ordering never leaks state.',
                TRUE
            ),
            (
                'abdurehim@gmail.com',
                'Testing',
                'Testing Constraint Violations',
                'Write tests asserting unique, NOT NULL, and foreign key errors on bad payloads.',
                TRUE
            ),
            (
                'abdurehim2@gmail.com',
                'PostgreSQL',
                'Transactions, BEGIN, and COMMIT',
                'Group multi-table inserts inside a transaction so partial seeds never remain.',
                TRUE
            ),
            (
                'abdurehim3@gmail.com',
                'API Development',
                'Filtering, Sorting, and Search',
                'Validate query parameters and index filterable columns before shipping endpoints.',
                TRUE
            ),
            (
                'abdurehim4@gmail.com',
                'Database Design',
                'Modeling Many-to-Many Join Tables',
                'Use a composite primary key on (document_id, tag_id) to prevent duplicate tags.',
                TRUE
            ),
            (
                'abdurehim6@gmail.com',
                'Django Development',
                'Draft: Webhook Retry Worker Notes',
                'Work-in-progress notes on backoff intervals and dead-letter queues.',
                FALSE
            )
    ) AS v (email, category_name, title, body, is_published)
    JOIN users u ON u.email = v.email
    LEFT JOIN categories c ON c.name = v.category_name;

--DOCUMENT_TAG RELATION
INSERT INTO
    document_tags (document_id, tag_id)
SELECT DISTINCT
    d.id,
    t.id
FROM
    (
        VALUES
            ('Managing Environments with uv', 'python'),
            ('Managing Environments with uv', 'uv'),
            ('Exceptions and Context Managers', 'python'),
            ('Project Layout and App Boundaries', 'django'),
            (
                'Project Layout and App Boundaries',
                'architecture'
            ),
            ('Preventing N+1 Queries in ORM', 'django'),
            ('Preventing N+1 Queries in ORM', 'orm'),
            ('Running SQL Scripts with psql', 'postgresql'),
            ('Running SQL Scripts with psql', 'sql'),
            ('Indexes and Query Plans', 'postgresql'),
            ('Indexes and Query Plans', 'sql'),
            (
                'REST Resource Naming and Status Codes',
                'rest-api'
            ),
            ('Idempotency Keys on Writes', 'rest-api'),
            ('Safe Schema Rollouts', 'migrations'),
            ('Safe Schema Rollouts', 'architecture'),
            ('Structured Error Responses', 'rest-api'),
            ('Normalizing Tables to 3NF', '3nf'),
            ('Normalizing Tables to 3NF', 'sql'),
            ('Foreign Key Delete Policies', '3nf'),
            ('Foreign Key Delete Policies', 'migrations'),
            ('Password Hashing with Argon2 or bcrypt', 'auth'),
            ('Access and Refresh Token Rotation', 'auth'),
            ('Access and Refresh Token Rotation', 'jwt'),
            ('Database Fixtures in pytest', 'pytest'),
            ('Database Fixtures in pytest', 'testing'),
            ('Testing Constraint Violations', 'testing'),
            ('Testing Constraint Violations', 'sql'),
            ('Transactions, BEGIN, and COMMIT', 'postgresql'),
            ('Transactions, BEGIN, and COMMIT', 'sql'),
            ('Filtering, Sorting, and Search', 'rest-api'),
            ('Modeling Many-to-Many Join Tables', '3nf'),
            ('Modeling Many-to-Many Join Tables', 'sql'),
            ('Draft: Webhook Retry Worker Notes', 'django')
    ) AS dt (title, tag_name)
    JOIN documents d ON d.title = dt.title
    JOIN tags t ON t.name = dt.tag_name ON CONFLICT DO NOTHING;