START TRANSACTION;

DROP TABLE IF EXISTS notes;
DROP TABLE IF EXISTS care;
DROP TABLE IF EXISTS plants;

CREATE TABLE plants (
  id INT PRIMARY KEY AUTO_INCREMENT,
  common_name VARCHAR(100) NOT NULL,
  scientific_name VARCHAR(100),
  in_collection BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE care (
  id INT PRIMARY KEY AUTO_INCREMENT,
  plant_id INT NOT NULL UNIQUE,
  water_frequency VARCHAR(50),
  light_needs VARCHAR(50),
  fertilizer_needs VARCHAR(50),
  FOREIGN KEY (plant_id) REFERENCES plants(id)
);

CREATE TABLE notes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  plant_id INT NOT NULL,
  purchase_date DATE,
  store VARCHAR(100),
  notes TEXT,
  FOREIGN KEY (plant_id) REFERENCES plants(id)
);

INSERT INTO plants (common_name, scientific_name, in_collection) VALUES
('Rex Begonia', 'Begonia rex-cultorum', TRUE),
('English Ivy', 'Hedera helix', TRUE),
('Croton', 'Codiaeum variegatum', TRUE),
('Golden Pothos', 'Epipremnum aureum', TRUE),
('Calathea', 'Goeppertia orbifolia', FALSE);

INSERT INTO care (plant_id, water_frequency, light_needs, fertilizer_needs) VALUES
(1, 'Once a week', 'Bright indirect light', 'Once a month'),
(2, 'Once a week', 'Bright indirect light', 'Once a month'),
(3, 'When top inch is dry', 'Bright light', 'Every two weeks'),
(4, 'When top two inches are dry', 'Low to bright indirect light', 'Once a month'),
(5, 'Keep soil slightly moist', 'Medium indirect light', 'Once a month');

INSERT INTO notes (plant_id, purchase_date, store, notes) VALUES
(1, '2026-03-15', 'Nursery', 'Grows best in higher humidity.'),
(2, '2025-09-10', 'Home Depot', 'Check regularly for spider mites.'),
(3, '2026-01-20', 'Lowes', 'New growth has bright red and yellow leaves.'),
(4, '2025-11-05', 'Target', 'Easy to propagate from cuttings.'),
(5, '2024-08-12', 'Nursery', 'No longer in current collection.');

COMMIT:

SELECT * FROM plants;
SELECT * FROM care;
SELECT * FROM notes;