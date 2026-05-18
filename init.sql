CREATE TABLE programmers (
    programmer_id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) CHECK (phone ~ '^\+?[0-9\-]+$')
);

CREATE TABLE bugs (
    bug_id SERIAL PRIMARY KEY,
    description TEXT NOT NULL,
    created_at DATE DEFAULT CURRENT_DATE,
    severity VARCHAR(20) CHECK (severity IN ('critical', 'important', 'minor')),
    category VARCHAR(50) CHECK (category IN ('interface', 'data', 'algorithm', 'other', 'unknown')),
    source VARCHAR(20) CHECK (source IN ('user', 'tester'))
);

CREATE TABLE fixes (
    fix_id SERIAL PRIMARY KEY,
    bug_id INT REFERENCES bugs(bug_id) ON DELETE CASCADE,
    programmer_id INT REFERENCES programmers(programmer_id),
    start_date DATE,
    duration INT CHECK (duration BETWEEN 1 AND 3),
    cost_per_day NUMERIC(10,2)
);

-- Програмісти (4)
INSERT INTO programmers (last_name, first_name, phone) VALUES
('Ivanov', 'Ivan', '+3801111111'),
('Petrov', 'Petro', '+3802222222'),
('Sydorov', 'Sydor', '+3803333333'),
('Koval', 'Oleg', '+3804444444');

-- 20 помилок
INSERT INTO bugs (description, severity, category, source) VALUES
('UI button not working', 'critical', 'interface', 'user'),
('Data not saving', 'critical', 'data', 'tester'),
('Calculation error in report', 'important', 'algorithm', 'user'),
('Slow response time', 'minor', 'other', 'tester'),
('Crash on login', 'critical', 'interface', 'user'),
('Incorrect data display', 'important', 'data', 'tester'),
('Rounding issue', 'minor', 'algorithm', 'user'),
('Broken link', 'minor', 'interface', 'tester'),
('Missing validation', 'important', 'data', 'user'),
('Wrong calculation formula', 'critical', 'algorithm', 'tester'),
('UI misalignment', 'minor', 'interface', 'user'),
('Database timeout', 'important', 'data', 'tester'),
('Incorrect totals', 'important', 'algorithm', 'user'),
('Feature not responding', 'critical', 'other', 'tester'),
('Typo in UI', 'minor', 'interface', 'user'),
('Data duplication', 'critical', 'data', 'tester'),
('Logic bug in algorithm', 'important', 'algorithm', 'user'),
('Unclear error message', 'minor', 'other', 'tester'),
('Session expires too fast', 'important', 'other', 'user'),
('Unknown crash', 'critical', 'unknown', 'tester');

-- Fixes
INSERT INTO fixes (bug_id, programmer_id, start_date, duration, cost_per_day) VALUES
(1, 1, CURRENT_DATE, 2, 100),
(2, 2, CURRENT_DATE, 1, 120);

