-- raw tables
DROP TABLE IF EXISTS raw_interviews;
DROP TABLE IF EXISTS raw_applications;
DROP TABLE IF EXISTS raw_candidates;

CREATE TABLE raw_candidates (
    candidate_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    source VARCHAR(50),
    profile_created_date DATE
);

CREATE TABLE raw_applications (
    app_id INT PRIMARY KEY,
    candidate_id INT,
    role_level VARCHAR(50),
    applied_date DATE,
    decision_date DATE,
    expected_salary INT
);

CREATE TABLE raw_interviews (
    interview_id INT PRIMARY KEY,
    app_id INT,
    interview_date DATE,
    outcome VARCHAR(50)
);

-- Mock Data

-- Candidates
INSERT INTO raw_candidates (candidate_id, full_name, source, profile_created_date) VALUES
(1, 'Alice Lovelace', 'LinkedIn', '2023-12-15'),
(2, 'Bob Babbage', 'Referral', '2024-01-10'),
(3, 'Charlie Turing', 'Career Page', '2024-02-05'),
(4, 'Diana Hopper', 'LinkedIn', '2024-02-20'),
(5, 'Evan Codd', 'Referral', '2024-03-01'),
-- Standard Dummies
(6, 'Fiona Gallagher', 'LinkedIn', '2024-03-10'),
(7, 'George Boole', 'Career Page', '2024-04-01'),
(8, 'Hedy Lamarr', 'Referral', '2024-04-10'),
(9, 'Isaac Newton', 'LinkedIn', '2024-05-01'),
(10, 'Jada Pinkett', 'Career Page', '2024-05-15');

-- Applications
INSERT INTO raw_applications (app_id, candidate_id, role_level, applied_date, decision_date, expected_salary) VALUES
(101, 1, 'Senior', '2024-01-01', '2024-02-15', 120000),
(102, 2, 'Junior', '2024-01-15', NULL, 70000),         -- EDGE CASE: Active application (decision_date is NULL)
(103, 3, 'Executive', '2024-02-10', '2024-02-25', 180000),
(104, 4, 'Senior', '2024-02-25', '2024-04-05', 130000), -- EDGE CASE: Long process (Spans Feb, Mar, Apr)
(105, 5, 'Junior', '2024-03-05', '2024-03-20', 75000),
-- Standard Dummies
(106, 6, 'Senior', '2024-03-15', '2024-04-10', 140000), -- Standard Hire
(107, 7, 'Junior', '2024-04-02', '2024-04-15', 65000),  -- Fast Rejection
(108, 8, 'Executive', '2024-04-12', '2024-05-20', 200000), -- Standard Hire
(109, 9, 'Junior', '2024-05-05', '2024-05-25', 72000),  -- Standard Rejection
(110, 10, 'Senior', '2024-05-20', '2024-06-10', 125000); -- Standard Hire

-- Interviews
INSERT INTO raw_interviews (interview_id, app_id, interview_date, outcome) VALUES
-- 3 Passed interviews
(1001, 101, '2024-01-10', 'Passed'),
(1002, 101, '2024-01-25', 'Passed'),
(1003, 101, '2024-02-10', 'Passed'),

-- Active process
(1004, 102, '2024-01-20', 'Passed'),
(1005, 102, '2024-02-10', 'No Show'),

-- Fast rejection with bad data
(1006, 103, '2024-02-08', 'Passed'), -- EDGE CASE: Data Quality Error (Interview happened BEFORE applied_date of 2024-02-10)
(1007, 103, '2024-02-20', 'Rejected'),

-- Long process with duplicate entry
(1008, 104, '2024-03-01', 'Passed'),
(1009, 104, '2024-03-01', 'Passed'), -- EDGE CASE: Duplicate Interview (Accidental double entry on same day)
(1010, 104, '2024-03-20', 'Passed'),

-- 2 Passed interviews
(1011, 105, '2024-03-10', 'Passed'),
(1012, 105, '2024-03-18', 'Passed'),

-- Standard Dummies Interviews
-- Hired
(1013, 106, '2024-03-20', 'Passed'),
(1014, 106, '2024-03-28', 'Passed'),
(1015, 106, '2024-04-05', 'Passed'),

-- Rejected
(1016, 107, '2024-04-10', 'Rejected'),

-- Hired (Executive process)
(1017, 108, '2024-04-20', 'Passed'),
(1018, 108, '2024-04-28', 'Passed'),
(1019, 108, '2024-05-10', 'Passed'),
(1020, 108, '2024-05-18', 'Passed'),

-- Rejected
(1021, 109, '2024-05-10', 'Passed'),
(1022, 109, '2024-05-20', 'Rejected'),

-- Hired
(1023, 110, '2024-05-25', 'Passed'),
(1024, 110, '2024-06-05', 'Passed');