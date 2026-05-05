CREATE DATABASE IF NOT EXISTS delivery_system;
USE delivery_system;

CREATE TABLE IF NOT EXISTS Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100),
    status VARCHAR(20),
    trust_score INT,
    distance_km FLOAT
);

INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES
('Tài xế A', 'AVAILABLE', 85, 1.5),
('Tài xế B', 'AVAILABLE', 90, 1.5),
('Tài xế C', 'BUSY', 95, 0.5),
('Tài xế D', 'AVAILABLE', 75, 0.8),
('Tài xế E', 'AVAILABLE', 82, 3.0),
('Tài xế F', 'LOCKED', 100, 1.2);

SELECT driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80
ORDER BY 
    distance_km ASC,
    trust_score DESC;
