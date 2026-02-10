-- =====================================================
-- STEP-BY-STEP UPDATE FOR PHPMYADMIN
-- Copy and paste each section ONE AT A TIME
-- =====================================================

-- =====================================================
-- STEP 1: Delete old flights
-- =====================================================
DELETE FROM vol WHERE id_vol IN ('AF001', 'AF002', 'LH003', 'BA004', 'AF005');

-- =====================================================
-- STEP 2: Insert new Tunisian flights (ONE AT A TIME if needed)
-- =====================================================
INSERT INTO vol VALUES ('TU001', 'Tunisair', 'Tunis-Carthage', 'Paris CDG', '2026-03-15 08:00:00', '2026-03-15 11:00:00', 280.00, 200, 'ECONOMIE', TRUE);

INSERT INTO vol VALUES ('TU002', 'Tunisair', 'Tunis-Carthage', 'London Heathrow', '2026-03-16 09:30:00', '2026-03-16 13:00:00', 320.00, 180, 'ECONOMIE', TRUE);

INSERT INTO vol VALUES ('TU003', 'Tunisair', 'Tunis-Carthage', 'Istanbul', '2026-03-17 14:00:00', '2026-03-17 17:30:00', 250.00, 150, 'ECONOMIE', TRUE);

INSERT INTO vol VALUES ('TU004', 'Tunisair Express', 'Tunis-Carthage', 'Barcelona', '2026-03-18 10:00:00', '2026-03-18 12:30:00', 290.00, 160, 'ECONOMIE', TRUE);

INSERT INTO vol VALUES ('AF005', 'Air France', 'Tunis-Carthage', 'New York JFK', '2026-03-20 07:00:00', '2026-03-20 14:00:00', 1450.00, 250, 'BUSINESS', TRUE);

INSERT INTO vol VALUES ('TU006', 'Tunisair', 'Tunis-Carthage', 'Dubai', '2026-03-22 23:00:00', '2026-03-23 06:00:00', 580.00, 220, 'BUSINESS', TRUE);

INSERT INTO vol VALUES ('NO007', 'Nouvelair', 'Monastir', 'Rome', '2026-03-25 15:00:00', '2026-03-25 16:30:00', 180.00, 180, 'ECONOMIE', TRUE);

INSERT INTO vol VALUES ('TU008', 'Tunisair', 'Tunis-Carthage', 'Cairo', '2026-03-28 11:00:00', '2026-03-28 13:30:00', 320.00, 170, 'ECONOMIE', TRUE);

-- =====================================================
-- STEP 3: Update/Add Hotels
-- =====================================================

-- First check if H004 and H005 already exist and delete them
DELETE FROM hotel WHERE id_hotel IN ('H004', 'H005');

-- Now insert H004 and H005
INSERT INTO hotel VALUES ('H004', 'Barcelona Hotel Arts', 'Marina 19-21', 'Barcelona', 'Spain', 5, 280.00, TRUE);

INSERT INTO hotel VALUES ('H005', 'Radisson Blu Istanbul', 'Ortakoy Mahallesi', 'Istanbul', 'Turkey', 5, 200.00, TRUE);

INSERT INTO hotel VALUES ('H006', 'Armani Hotel Dubai', 'Burj Khalifa', 'Dubai', 'UAE', 5, 450.00, TRUE);

INSERT INTO hotel VALUES ('H007', 'Four Seasons Cairo', 'Nile Plaza', 'Cairo', 'Egypt', 5, 280.00, TRUE);

INSERT INTO hotel VALUES ('H008', 'Cavalieri Waldorf Astoria', 'Via Alberto Cadlolo 101', 'Rome', 'Italy', 5, 320.00, TRUE);

-- =====================================================
-- STEP 4: Verify Everything
-- =====================================================
SELECT 'FLIGHTS' AS 'Table', COUNT(*) AS 'Count' FROM vol
UNION ALL
SELECT 'HOTELS', COUNT(*) FROM hotel;

SELECT * FROM vol ORDER BY date_depart;

SELECT * FROM hotel ORDER BY id_hotel;

-- =====================================================
-- ALL DONE! ✅
-- =====================================================
