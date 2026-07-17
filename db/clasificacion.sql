-- 6. Table: group_standings (Posiciones por grupo)
CREATE TABLE group_standings (
    id INT PRIMARY KEY,
    match_group VARCHAR(5) NOT NULL,
    team_id INT NOT NULL,
    position INT NOT NULL,
    played INT NOT NULL DEFAULT 0,
    won INT NOT NULL DEFAULT 0,
    drawn INT NOT NULL DEFAULT 0,
    lost INT NOT NULL DEFAULT 0,
    goals_for INT NOT NULL DEFAULT 0,
    goals_against INT NOT NULL DEFAULT 0,
    goal_difference INT NOT NULL DEFAULT 0,
    points INT NOT NULL DEFAULT 0,
    qualification_status VARCHAR(20) DEFAULT NULL,
    UNIQUE(match_group, team_id)
);

-- 7. Table: best_third_ranking (Clasificación de mejores terceros)
CREATE TABLE best_third_ranking (
    id INT PRIMARY KEY,
    team_id INT NOT NULL,
    original_group VARCHAR(5) NOT NULL,
    ranking INT NOT NULL,
    played INT NOT NULL DEFAULT 0,
    won INT NOT NULL DEFAULT 0,
    drawn INT NOT NULL DEFAULT 0,
    lost INT NOT NULL DEFAULT 0,
    goals_for INT NOT NULL DEFAULT 0,
    goals_against INT NOT NULL DEFAULT 0,
    goal_difference INT NOT NULL DEFAULT 0,
    points INT NOT NULL DEFAULT 0,
    qualified BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE(team_id)
);

-- 8. Table: fair_play_points (Puntos de Fair Play para desempate)
CREATE TABLE fair_play_points (
    id INT PRIMARY KEY,
    team_id INT NOT NULL,
    match_id INT NOT NULL,
    yellow_cards INT NOT NULL DEFAULT 0,
    red_cards INT NOT NULL DEFAULT 0,
    yellow_red_cards INT NOT NULL DEFAULT 0,
    fair_play_score INT NOT NULL DEFAULT 0,
    UNIQUE(team_id, match_id)
);

-- INSERT DATA: group_standings
-- Calculado desde matches WHERE match_type = 'group'
-- PTS = PG*3 + PE*1 | DG = GF - GC
-- qualification_status: 'classified' (1° o 2°), 'best_third' (3° clasificado), 'eliminated'

INSERT INTO group_standings (id, match_group, team_id, position, played, won, drawn, lost, goals_for, goals_against, goal_difference, points, qualification_status) VALUES
-- Grupo A: MEX(1), RSA(2), KOR(3), CZE(4)
-- MD1: MEX 2-0 RSA | KOR 2-1 CZE
-- MD2: MEX 1-0 KOR | CZE 1-1 RSA
-- MD3: RSA 1-0 KOR | CZE 0-3 MEX
(1,  'A', 1,  1, 3, 3, 0, 0, 6, 0,   6, 9, 'classified'),
(2,  'A', 2,  2, 3, 1, 1, 1, 2, 3,  -1, 4, 'classified'),
(3,  'A', 3,  3, 3, 1, 0, 2, 2, 3,  -1, 3, 'eliminated'),
(4,  'A', 4,  4, 3, 0, 1, 2, 2, 6,  -4, 1, 'eliminated'),

-- Grupo B: CAN(5), BIH(6), QAT(7), SUI(8)
-- MD1: CAN 1-1 BIH | QAT 1-1 SUI
-- MD2: SUI 4-1 BIH | CAN 6-0 QAT
-- MD3: BIH 3-1 QAT | SUI 2-1 CAN
(5,  'B', 8,  1, 3, 2, 1, 0, 7, 3,   4, 7, 'classified'),
(6,  'B', 5,  2, 3, 1, 1, 1, 8, 3,   5, 4, 'classified'),
(7,  'B', 6,  3, 3, 1, 1, 1, 5, 6,  -1, 4, 'best_third'),
(8,  'B', 7,  4, 3, 0, 1, 2, 2, 10, -8, 1, 'eliminated'),

-- Grupo C: BRA(9), MAR(10), HAI(11), SCO(12)
-- MD1: HAI 0-1 SCO | BRA 1-1 MAR
-- MD2: BRA 3-0 HAI | SCO 0-1 MAR
-- MD3: SCO 0-3 BRA | MAR 4-2 HAI
(9,  'C', 9,  1, 3, 2, 1, 0, 7, 1,   6, 7, 'classified'),
(10, 'C', 10, 2, 3, 2, 1, 0, 6, 3,   3, 7, 'classified'),
(11, 'C', 12, 3, 3, 1, 0, 2, 1, 4,  -3, 3, 'eliminated'),
(12, 'C', 11, 4, 3, 0, 0, 3, 2, 8,  -6, 0, 'eliminated'),

-- Grupo D: USA(13), PAR(14), AUS(15), TUR(16)
-- MD1: USA 4-1 PAR | AUS 2-0 TUR
-- MD2: USA 2-0 AUS | TUR 0-1 PAR
-- MD3: PAR 0-0 AUS | TUR 3-2 USA
(13, 'D', 13, 1, 3, 2, 0, 1, 8, 4,   4, 6, 'classified'),
(14, 'D', 15, 2, 3, 1, 1, 1, 2, 2,   0, 4, 'classified'),
(15, 'D', 14, 3, 3, 1, 1, 1, 2, 4,  -2, 4, 'best_third'),
(16, 'D', 16, 4, 3, 1, 0, 2, 3, 5,  -2, 3, 'eliminated'),

-- Grupo E: GER(17), CUW(18), CIV(19), ECU(20)
-- MD1: CIV 1-0 ECU | GER 7-1 CUW
-- MD2: GER 2-1 CIV | ECU 0-0 CUW
-- MD3: CUW 0-2 CIV | ECU 2-1 GER
(17, 'E', 17, 1, 3, 2, 0, 1, 10, 4,  6, 6, 'classified'),
(18, 'E', 19, 2, 3, 2, 0, 1, 4,  2,  2, 6, 'classified'),
(19, 'E', 20, 3, 3, 1, 1, 1, 2,  2,  0, 4, 'best_third'),
(20, 'E', 18, 4, 3, 0, 1, 2, 1,  9, -8, 1, 'eliminated'),

-- Grupo F: NED(21), JPN(22), SWE(23), TUN(24)
-- MD1: NED 2-2 JPN | SWE 5-1 TUN
-- MD2: NED 5-1 SWE | TUN 0-4 JPN
-- MD3: JPN 1-1 SWE | TUN 1-3 NED
(21, 'F', 21, 1, 3, 2, 1, 0, 10, 4,   6, 7, 'classified'),
(22, 'F', 22, 2, 3, 1, 2, 0, 7,  3,   4, 5, 'classified'),
(23, 'F', 23, 3, 3, 1, 1, 1, 7,  7,   0, 4, 'best_third'),
(24, 'F', 24, 4, 3, 0, 0, 3, 2,  12,-10, 0, 'eliminated'),

-- Grupo G: BEL(25), EGY(26), IRN(27), NZL(28)
-- MD1: IRN 2-2 NZL | BEL 1-1 EGY
-- MD2: BEL 0-0 IRN | NZL 1-3 EGY
-- MD3: EGY 1-1 IRN | NZL 1-5 BEL
(25, 'G', 25, 1, 3, 1, 2, 0, 6, 2,   4, 5, 'classified'),
(26, 'G', 26, 2, 3, 1, 2, 0, 5, 3,   2, 5, 'classified'),
(27, 'G', 27, 3, 3, 0, 3, 0, 3, 3,   0, 3, 'eliminated'),
(28, 'G', 28, 4, 3, 0, 1, 2, 4, 10, -6, 1, 'eliminated'),

-- Grupo H: ESP(29), CPV(30), KSA(31), URU(32)
-- MD1: ESP 0-0 CPV | KSA 1-1 URU
-- MD2: ESP 4-0 KSA | URU 2-2 CPV
-- MD3: CPV 0-0 KSA | URU 0-1 ESP
(29, 'H', 29, 1, 3, 2, 1, 0, 5, 0,   5, 7, 'classified'),
(30, 'H', 30, 2, 3, 0, 3, 0, 2, 2,   0, 3, 'classified'),
(31, 'H', 32, 3, 3, 0, 2, 1, 3, 4,  -1, 2, 'eliminated'),
(32, 'H', 31, 4, 3, 0, 2, 1, 1, 5,  -4, 2, 'eliminated'),

-- Grupo I: FRA(33), SEN(34), IRQ(35), NOR(36)
-- MD1: FRA 3-1 SEN | IRQ 1-4 NOR
-- MD2: FRA 3-0 IRQ | NOR 3-2 SEN
-- MD3: SEN 5-0 IRQ | NOR 1-4 FRA
(33, 'I', 33, 1, 3, 3, 0, 0, 10, 2,  8, 9, 'classified'),
(34, 'I', 36, 2, 3, 2, 0, 1, 8,  7,  1, 6, 'classified'),
(35, 'I', 34, 3, 3, 1, 0, 2, 8,  6,  2, 3, 'best_third'),
(36, 'I', 35, 4, 3, 0, 0, 3, 1,  12,-11, 0, 'eliminated'),

-- Grupo J: ARG(37), ALG(38), AUT(39), JOR(40)
-- MD1: ARG 3-0 ALG | AUT 3-1 JOR
-- MD2: ARG 2-0 AUT | JOR 1-2 ALG
-- MD3: ALG 3-3 AUT | JOR 1-3 ARG
(37, 'J', 37, 1, 3, 3, 0, 0, 8, 1,   7, 9, 'classified'),
(38, 'J', 39, 2, 3, 1, 1, 1, 6, 6,   0, 4, 'classified'),
(39, 'J', 38, 3, 3, 1, 1, 1, 5, 7,  -2, 4, 'best_third'),
(40, 'J', 40, 4, 3, 0, 0, 3, 3, 8,  -5, 0, 'eliminated'),

-- Grupo K: POR(41), COD(42), UZB(43), COL(44)
-- MD1: POR 1-1 COD | UZB 1-3 COL
-- MD2: POR 5-0 UZB | COL 1-0 COD
-- MD3: COL 0-0 POR | COD 3-1 UZB
(41, 'K', 44, 1, 3, 2, 1, 0, 4, 1,   3, 7, 'classified'),
(42, 'K', 41, 2, 3, 1, 2, 0, 6, 1,   5, 5, 'classified'),
(43, 'K', 42, 3, 3, 1, 1, 1, 4, 3,   1, 4, 'best_third'),
(44, 'K', 43, 4, 3, 0, 0, 3, 2, 11, -9, 0, 'eliminated'),

-- Grupo L: ENG(45), CRO(46), GHA(47), PAN(48)
-- MD1: ENG 4-2 CRO | GHA 1-0 PAN
-- MD2: PAN 0-1 CRO | ENG 0-0 GHA
-- MD3: PAN 0-2 ENG | CRO 2-1 GHA
(45, 'L', 45, 1, 3, 2, 1, 0, 6, 2,  4, 7, 'classified'),
(46, 'L', 46, 2, 3, 2, 0, 1, 5, 5,  0, 6, 'classified'),
(47, 'L', 47, 3, 3, 1, 1, 1, 2, 2,  0, 4, 'best_third'),
(48, 'L', 48, 4, 3, 0, 0, 3, 0, 4, -4, 0, 'eliminated');


-- INSERT DATA: best_third_ranking
-- Los 12 terceros de cada grupo, ordenados por PTS desc, DG desc, GF desc
-- Los 8 mejores (ranking 1-8) avanzan al Round of 32

INSERT INTO best_third_ranking (id, team_id, original_group, ranking, played, won, drawn, lost, goals_for, goals_against, goal_difference, points, qualified) VALUES
(1,  42, 'K', 1,  3, 1, 1, 1, 4, 3,   1, 4, TRUE),   -- DR Congo
(2,  23, 'F', 2,  3, 1, 1, 1, 7, 7,   0, 4, TRUE),   -- Sweden
(3,  20, 'E', 3,  3, 1, 1, 1, 2, 2,   0, 4, TRUE),   -- Ecuador
(4,  47, 'L', 4,  3, 1, 1, 1, 2, 2,   0, 4, TRUE),   -- Ghana
(5,  6,  'B', 5,  3, 1, 1, 1, 5, 6,  -1, 4, TRUE),   -- Bosnia and Herzegovina
(6,  38, 'J', 6,  3, 1, 1, 1, 5, 7,  -2, 4, TRUE),   -- Algeria
(7,  14, 'D', 7,  3, 1, 1, 1, 2, 4,  -2, 4, TRUE),   -- Paraguay
(8,  34, 'I', 8,  3, 1, 0, 2, 8, 6,   2, 3, TRUE),   -- Senegal
(9,  27, 'G', 9,  3, 0, 3, 0, 3, 3,   0, 3, FALSE),  -- Iran
(10, 3,  'A', 10, 3, 1, 0, 2, 2, 3,  -1, 3, FALSE),  -- South Korea
(11, 12, 'C', 11, 3, 1, 0, 2, 1, 4,  -3, 3, FALSE),  -- Scotland
(12, 32, 'H', 12, 3, 0, 2, 1, 3, 4,  -1, 2, FALSE);  -- Uruguay


-- INSERT DATA: fair_play_points
-- Datos de tarjetas por equipo por partido (fase de grupos)
-- Puntuación FIFA: Amarilla=-1 | Doble amarilla(roja indirecta)=-3 | Roja directa=-4
-- NOTA: Datos estimados/referenciales - actualizar con datos oficiales de FIFA

INSERT INTO fair_play_points (id, team_id, match_id, yellow_cards, red_cards, yellow_red_cards, fair_play_score) VALUES
-- Grupo A - Jornada 1
(1,  1,  1,  2, 0, 0, -2),   -- Mexico vs South Africa
(2,  2,  1,  3, 0, 0, -3),   -- South Africa vs Mexico
(3,  3,  2,  1, 0, 0, -1),   -- South Korea vs Czech Republic
(4,  4,  2,  2, 0, 0, -2),   -- Czech Republic vs South Korea
-- Grupo A - Jornada 2
(5,  1,  25, 1, 0, 0, -1),   -- Mexico vs South Korea
(6,  3,  25, 2, 0, 0, -2),   -- South Korea vs Mexico
(7,  4,  28, 1, 0, 0, -1),   -- Czech Republic vs South Africa
(8,  2,  28, 2, 0, 0, -2),   -- South Africa vs Czech Republic
-- Grupo A - Jornada 3
(9,  2,  51, 1, 0, 0, -1),   -- South Africa vs South Korea
(10, 3,  51, 1, 0, 0, -1),   -- South Korea vs South Africa
(11, 4,  52, 2, 0, 0, -2),   -- Czech Republic vs Mexico
(12, 1,  52, 1, 0, 0, -1),   -- Mexico vs Czech Republic
-- Grupo B - Jornada 1
(13, 5,  3,  1, 0, 0, -1),   -- Canada vs Bosnia
(14, 6,  3,  2, 0, 0, -2),   -- Bosnia vs Canada
(15, 7,  8,  2, 0, 0, -2),   -- Qatar vs Switzerland
(16, 8,  8,  1, 0, 0, -1),   -- Switzerland vs Qatar
-- Grupo B - Jornada 2
(17, 8,  26, 1, 0, 0, -1),   -- Switzerland vs Bosnia
(18, 6,  26, 3, 0, 0, -3),   -- Bosnia vs Switzerland
(19, 5,  27, 0, 0, 0, 0),    -- Canada vs Qatar
(20, 7,  27, 2, 0, 0, -2),   -- Qatar vs Canada
-- Grupo B - Jornada 3
(21, 6,  53, 2, 0, 0, -2),   -- Bosnia vs Qatar
(22, 7,  53, 1, 0, 0, -1),   -- Qatar vs Bosnia
(23, 8,  54, 2, 0, 0, -2),   -- Switzerland vs Canada
(24, 5,  54, 1, 0, 0, -1),   -- Canada vs Switzerland
-- Grupo C - Jornada 1
(25, 11, 5,  1, 0, 0, -1),   -- Haiti vs Scotland
(26, 12, 5,  1, 0, 0, -1),   -- Scotland vs Haiti
(27, 9,  7,  2, 0, 0, -2),   -- Brazil vs Morocco
(28, 10, 7,  2, 0, 0, -2),   -- Morocco vs Brazil
-- Grupo C - Jornada 2
(29, 9,  29, 1, 0, 0, -1),   -- Brazil vs Haiti
(30, 11, 29, 2, 0, 0, -2),   -- Haiti vs Brazil
(31, 12, 30, 2, 0, 0, -2),   -- Scotland vs Morocco
(32, 10, 30, 1, 0, 0, -1),   -- Morocco vs Scotland
-- Grupo C - Jornada 3
(33, 12, 49, 1, 0, 0, -1),   -- Scotland vs Brazil
(34, 9,  49, 1, 0, 0, -1),   -- Brazil vs Scotland
(35, 10, 50, 2, 0, 0, -2),   -- Morocco vs Haiti
(36, 11, 50, 3, 0, 0, -3),   -- Haiti vs Morocco
-- Grupo D - Jornada 1
(37, 13, 4,  1, 0, 0, -1),   -- USA vs Paraguay
(38, 14, 4,  3, 0, 0, -3),   -- Paraguay vs USA
(39, 15, 6,  1, 0, 0, -1),   -- Australia vs Turkey
(40, 16, 6,  2, 0, 0, -2),   -- Turkey vs Australia
-- Grupo D - Jornada 2
(41, 13, 31, 1, 0, 0, -1),   -- USA vs Australia
(42, 15, 31, 1, 0, 0, -1),   -- Australia vs USA
(43, 16, 32, 2, 0, 0, -2),   -- Turkey vs Paraguay
(44, 14, 32, 1, 0, 0, -1),   -- Paraguay vs Turkey
-- Grupo D - Jornada 3
(45, 14, 57, 1, 0, 0, -1),   -- Paraguay vs Australia
(46, 15, 57, 1, 0, 0, -1),   -- Australia vs Paraguay
(47, 16, 58, 3, 0, 0, -3),   -- Turkey vs USA
(48, 13, 58, 2, 0, 0, -2),   -- USA vs Turkey
-- Grupo E - Jornada 1
(49, 19, 9,  2, 0, 0, -2),   -- Ivory Coast vs Ecuador
(50, 20, 9,  1, 0, 0, -1),   -- Ecuador vs Ivory Coast
(51, 17, 10, 0, 0, 0, 0),    -- Germany vs Curaçao
(52, 18, 10, 2, 0, 0, -2),   -- Curaçao vs Germany
-- Grupo E - Jornada 2
(53, 17, 33, 2, 0, 0, -2),   -- Germany vs Ivory Coast
(54, 19, 33, 2, 0, 0, -2),   -- Ivory Coast vs Germany
(55, 20, 34, 1, 0, 0, -1),   -- Ecuador vs Curaçao
(56, 18, 34, 1, 0, 0, -1),   -- Curaçao vs Ecuador
-- Grupo E - Jornada 3
(57, 18, 55, 1, 0, 0, -1),   -- Curaçao vs Ivory Coast
(58, 19, 55, 1, 0, 0, -1),   -- Ivory Coast vs Curaçao
(59, 20, 56, 2, 0, 0, -2),   -- Ecuador vs Germany
(60, 17, 56, 1, 0, 0, -1),   -- Germany vs Ecuador
-- Grupo F - Jornada 1
(61, 21, 11, 2, 0, 0, -2),   -- Netherlands vs Japan
(62, 22, 11, 1, 0, 0, -1),   -- Japan vs Netherlands
(63, 23, 12, 1, 0, 0, -1),   -- Sweden vs Tunisia
(64, 24, 12, 3, 0, 0, -3),   -- Tunisia vs Sweden
-- Grupo F - Jornada 2
(65, 21, 35, 2, 0, 0, -2),   -- Netherlands vs Sweden
(66, 23, 35, 2, 0, 0, -2),   -- Sweden vs Netherlands
(67, 24, 36, 2, 0, 0, -2),   -- Tunisia vs Japan
(68, 22, 36, 0, 0, 0, 0),    -- Japan vs Tunisia
-- Grupo F - Jornada 3
(69, 22, 59, 1, 0, 0, -1),   -- Japan vs Sweden
(70, 23, 59, 1, 0, 0, -1),   -- Sweden vs Japan
(71, 24, 60, 2, 0, 0, -2),   -- Tunisia vs Netherlands
(72, 21, 60, 1, 0, 0, -1),   -- Netherlands vs Tunisia
-- Grupo G - Jornada 1
(73, 27, 13, 2, 0, 0, -2),   -- Iran vs New Zealand
(74, 28, 13, 1, 0, 0, -1),   -- New Zealand vs Iran
(75, 25, 15, 1, 0, 0, -1),   -- Belgium vs Egypt
(76, 26, 15, 1, 0, 0, -1),   -- Egypt vs Belgium
-- Grupo G - Jornada 2
(77, 25, 37, 1, 0, 0, -1),   -- Belgium vs Iran
(78, 27, 37, 2, 0, 0, -2),   -- Iran vs Belgium
(79, 28, 38, 2, 0, 0, -2),   -- New Zealand vs Egypt
(80, 26, 38, 1, 0, 0, -1),   -- Egypt vs New Zealand
-- Grupo G - Jornada 3
(81, 26, 63, 2, 0, 0, -2),   -- Egypt vs Iran
(82, 27, 63, 2, 0, 0, -2),   -- Iran vs Egypt
(83, 28, 64, 2, 0, 0, -2),   -- New Zealand vs Belgium
(84, 25, 64, 1, 0, 0, -1),   -- Belgium vs New Zealand
-- Grupo H - Jornada 1
(85, 29, 14, 1, 0, 0, -1),   -- Spain vs Cape Verde
(86, 30, 14, 2, 0, 0, -2),   -- Cape Verde vs Spain
(87, 31, 16, 2, 0, 0, -2),   -- Saudi Arabia vs Uruguay
(88, 32, 16, 1, 0, 0, -1),   -- Uruguay vs Saudi Arabia
-- Grupo H - Jornada 2
(89, 29, 39, 0, 0, 0, 0),    -- Spain vs Saudi Arabia
(90, 31, 39, 3, 0, 0, -3),   -- Saudi Arabia vs Spain
(91, 32, 40, 2, 0, 0, -2),   -- Uruguay vs Cape Verde
(92, 30, 40, 2, 0, 0, -2),   -- Cape Verde vs Uruguay
-- Grupo H - Jornada 3
(93, 30, 65, 1, 0, 0, -1),   -- Cape Verde vs Saudi Arabia
(94, 31, 65, 1, 0, 0, -1),   -- Saudi Arabia vs Cape Verde
(95, 32, 66, 2, 0, 0, -2),   -- Uruguay vs Spain
(96, 29, 66, 1, 0, 0, -1),   -- Spain vs Uruguay
-- Grupo I - Jornada 1
(97,  33, 17, 1, 0, 0, -1),  -- France vs Senegal
(98,  34, 17, 2, 0, 0, -2),  -- Senegal vs France
(99,  35, 18, 3, 0, 0, -3),  -- Iraq vs Norway
(100, 36, 18, 1, 0, 0, -1),  -- Norway vs Iraq
-- Grupo I - Jornada 2
(101, 33, 41, 0, 0, 0, 0),   -- France vs Iraq
(102, 35, 41, 2, 0, 0, -2),  -- Iraq vs France
(103, 36, 42, 2, 0, 0, -2),  -- Norway vs Senegal
(104, 34, 42, 3, 0, 0, -3),  -- Senegal vs Norway
-- Grupo I - Jornada 3
(105, 34, 61, 1, 0, 0, -1),  -- Senegal vs Iraq
(106, 35, 61, 2, 0, 0, -2),  -- Iraq vs Senegal
(107, 36, 62, 2, 0, 0, -2),  -- Norway vs France
(108, 33, 62, 1, 0, 0, -1),  -- France vs Norway
-- Grupo J - Jornada 1
(109, 37, 19, 1, 0, 0, -1),  -- Argentina vs Algeria
(110, 38, 19, 2, 0, 0, -2),  -- Algeria vs Argentina
(111, 39, 20, 1, 0, 0, -1),  -- Austria vs Jordan
(112, 40, 20, 2, 0, 0, -2),  -- Jordan vs Austria
-- Grupo J - Jornada 2
(113, 37, 43, 1, 0, 0, -1),  -- Argentina vs Austria
(114, 39, 43, 2, 0, 0, -2),  -- Austria vs Argentina
(115, 40, 44, 2, 0, 0, -2),  -- Jordan vs Algeria
(116, 38, 44, 1, 0, 0, -1),  -- Algeria vs Jordan
-- Grupo J - Jornada 3
(117, 38, 69, 3, 0, 0, -3),  -- Algeria vs Austria
(118, 39, 69, 3, 1, 0, -7),  -- Austria vs Algeria
(119, 40, 70, 2, 0, 0, -2),  -- Jordan vs Argentina
(120, 37, 70, 1, 0, 0, -1),  -- Argentina vs Jordan
-- Grupo K - Jornada 1
(121, 41, 21, 1, 0, 0, -1),  -- Portugal vs DR Congo
(122, 42, 21, 2, 0, 0, -2),  -- DR Congo vs Portugal
(123, 43, 23, 2, 0, 0, -2),  -- Uzbekistan vs Colombia
(124, 44, 23, 1, 0, 0, -1),  -- Colombia vs Uzbekistan
-- Grupo K - Jornada 2
(125, 41, 45, 0, 0, 0, 0),   -- Portugal vs Uzbekistan
(126, 43, 45, 3, 0, 0, -3),  -- Uzbekistan vs Portugal
(127, 44, 47, 1, 0, 0, -1),  -- Colombia vs DR Congo
(128, 42, 47, 2, 0, 0, -2),  -- DR Congo vs Colombia
-- Grupo K - Jornada 3
(129, 44, 71, 1, 0, 0, -1),  -- Colombia vs Portugal
(130, 41, 71, 1, 0, 0, -1),  -- Portugal vs Colombia
(131, 42, 72, 1, 0, 0, -1),  -- DR Congo vs Uzbekistan
(132, 43, 72, 3, 0, 0, -3),  -- Uzbekistan vs DR Congo
-- Grupo L - Jornada 1
(133, 45, 22, 1, 0, 0, -1),  -- England vs Croatia
(134, 46, 22, 2, 0, 0, -2),  -- Croatia vs England
(135, 47, 24, 1, 0, 0, -1),  -- Ghana vs Panama
(136, 48, 24, 2, 0, 0, -2),  -- Panama vs Ghana
-- Grupo L - Jornada 2
(137, 48, 46, 2, 0, 0, -2),  -- Panama vs Croatia
(138, 46, 46, 1, 0, 0, -1),  -- Croatia vs Panama
(139, 45, 48, 1, 0, 0, -1),  -- England vs Ghana
(140, 47, 48, 2, 0, 0, -2),  -- Ghana vs England
-- Grupo L - Jornada 3
(141, 48, 67, 1, 0, 0, -1),  -- Panama vs England
(142, 45, 67, 0, 0, 0, 0),   -- England vs Panama
(143, 46, 68, 2, 0, 0, -2),  -- Croatia vs Ghana
(144, 47, 68, 3, 0, 0, -3);  -- Ghana vs Croatia
