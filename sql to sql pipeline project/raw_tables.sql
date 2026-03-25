USE HRPipelineDB;
GO

-- Drop table if it already exists (useful for re-runs)
IF OBJECT_ID('dbo.raw_employees', 'U') IS NOT NULL
    DROP TABLE dbo.raw_employees;
GO

CREATE TABLE dbo.raw_employees (
    id        INTEGER PRIMARY KEY,
    name      NVARCHAR(100),
    department NVARCHAR(100),
    salary    FLOAT,
    city      NVARCHAR(100)
);
GO

INSERT INTO dbo.raw_employees (id, name, department, salary, city) VALUES
(1, 'john doe',   'IT',      5000,  'Lagos'),
(2, 'AMINA',      'hr',      NULL,  'Abuja'),
(3, 'kelvin',     'Finance', 7000,  'lagos'),
(4, 'Grace',      NULL,      6500,  'LAGOS'),
(5, 'mike',       'IT',      NULL,  NULL),
(6, 'sarah',      'HR',      4800,  'Abuja'),
(7, 'DAVID',      'it',      5100,  'Kano'),
(8, 'fatima',     'finance', NULL,  'kano'),
(9, 'James',      'IT',      7200,  'Lagos'),
(10, 'emeka',     NULL,      6000,  'lagos'),
(11, 'CHINEDU',   'Finance', 8000,  'Abuja'),
(12, 'zainab',    'hr',      4500,  NULL),
(13, 'Tunde',     'IT',      NULL,  'Ibadan'),
(14, 'mary',      'finance', 6700,  'IBADAN'),
(15, 'PAUL',      NULL,      5200,  'Kano'),
(16, 'rachel',    'HR',      NULL,  'lagos'),
(17, 'daniel',    'it',      4900,  'Abuja'),
(18, 'JOY',       'Finance', 7500,  'Lagos'),
(19, 'steve',     NULL,      NULL,  'Kano'),
(20, 'linda',     'HR',      5300,  'Abuja'),

(21, 'ahmed',     'IT',      6100,  'Kano'),
(22, 'BOLA',      'hr',      NULL,  'lagos'),
(23, 'kemi',      'Finance', 7200,  'Ibadan'),
(24, 'Grace',     NULL,      6500,  NULL),
(25, 'musa',      'IT',      NULL,  'Abuja'),
(26, 'esther',    'HR',      4800,  'Lagos'),
(27, 'DAVID',     'it',      5100,  'kano'),
(28, 'halima',    'finance', NULL,  'KANO'),
(29, 'James',     'IT',      7200,  'Lagos'),
(30, 'emeka',     NULL,      6000,  'lagos'),

(31, 'CHINEDU',   'Finance', 8000,  'Abuja'),
(32, 'zainab',    'hr',      4500,  NULL),
(33, 'Tunde',     'IT',      NULL,  'Ibadan'),
(34, 'mary',      'finance', 6700,  'IBADAN'),
(35, 'PAUL',      NULL,      5200,  'Kano'),
(36, 'rachel',    'HR',      NULL,  'lagos'),
(37, 'daniel',    'it',      4900,  'Abuja'),
(38, 'JOY',       'Finance', 7500,  'Lagos'),
(39, 'steve',     NULL,      NULL,  'Kano'),
(40, 'linda',     'HR',      5300,  'Abuja'),

(41, 'ahmed',     'IT',      6100,  'Kano'),
(42, 'BOLA',      'hr',      NULL,  'lagos'),
(43, 'kemi',      'Finance', 7200,  'Ibadan'),
(44, 'Grace',     NULL,      6500,  NULL),
(45, 'musa',      'IT',      NULL,  'Abuja'),
(46, 'esther',    'HR',      4800,  'Lagos'),
(47, 'DAVID',     'it',      5100,  'kano'),
(48, 'halima',    'finance', NULL,  'KANO'),
(49, 'James',     'IT',      7200,  'Lagos'),
(50, 'emeka',     NULL,      6000,  'lagos'),

(51, 'CHINEDU',   'Finance', 8000,  'Abuja'),
(52, 'zainab',    'hr',      4500,  NULL),
(53, 'Tunde',     'IT',      NULL,  'Ibadan'),
(54, 'mary',      'finance', 6700,  'IBADAN'),
(55, 'PAUL',      NULL,      5200,  'Kano'),
(56, 'rachel',    'HR',      NULL,  'lagos'),
(57, 'daniel',    'it',      4900,  'Abuja'),
(58, 'JOY',       'Finance', 7500,  'Lagos'),
(59, 'steve',     NULL,      NULL,  'Kano'),
(60, 'linda',     'HR',      5300,  'Abuja'),

(61, 'ahmed',     'IT',      6100,  'Kano'),
(62, 'BOLA',      'hr',      NULL,  'lagos'),
(63, 'kemi',      'Finance', 7200,  'Ibadan'),
(64, 'Grace',     NULL,      6500,  NULL),
(65, 'musa',      'IT',      NULL,  'Abuja'),
(66, 'esther',    'HR',      4800,  'Lagos'),
(67, 'DAVID',     'it',      5100,  'kano'),
(68, 'halima',    'finance', NULL,  'KANO'),
(69, 'James',     'IT',      7200,  'Lagos'),
(70, 'emeka',     NULL,      6000,  'lagos'),

(71, 'CHINEDU',   'Finance', 8000,  'Abuja'),
(72, 'zainab',    'hr',      4500,  NULL),
(73, 'Tunde',     'IT',      NULL,  'Ibadan'),
(74, 'mary',      'finance', 6700,  'IBADAN'),
(75, 'PAUL',      NULL,      5200,  'Kano'),
(76, 'rachel',    'HR',      NULL,  'lagos'),
(77, 'daniel',    'it',      4900,  'Abuja'),
(78, 'JOY',       'Finance', 7500,  'Lagos'),
(79, 'steve',     NULL,      NULL,  'Kano'),
(80, 'linda',     'HR',      5300,  'Abuja'),

(81, 'ahmed',     'IT',      6100,  'Kano'),
(82, 'BOLA',      'hr',      NULL,  'lagos'),
(83, 'kemi',      'Finance', 7200,  'Ibadan'),
(84, 'Grace',     NULL,      6500,  NULL),
(85, 'musa',      'IT',      NULL,  'Abuja'),
(86, 'esther',    'HR',      4800,  'Lagos'),
(87, 'DAVID',     'it',      5100,  'kano'),
(88, 'halima',    'finance', NULL,  'KANO'),
(89, 'James',     'IT',      7200,  'Lagos'),
(90, 'emeka',     NULL,      6000,  'lagos'),

(91, 'CHINEDU',   'Finance', 8000,  'Abuja'),
(92, 'zainab',    'hr',      4500,  NULL),
(93, 'Tunde',     'IT',      NULL,  'Ibadan'),
(94, 'mary',      'finance', 6700,  'IBADAN'),
(95, 'PAUL',      NULL,      5200,  'Kano'),
(96, 'rachel',    'HR',      NULL,  'lagos'),
(97, 'daniel',    'it',      4900,  'Abuja'),
(98, 'JOY',       'Finance', 7500,  'Lagos'),
(99, 'steve',     NULL,      NULL,  'Kano'),
(100,'linda',     'HR',      5300,  'Abuja');


SELECT * 
FROM dbo.raw_employees