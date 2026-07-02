CREATE TABLE IF NOT EXISTS fiveM_illegal_carteles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    message TEXT NOT NULL,
    priceMultiplier FLOAT DEFAULT 1.0,
    coords VECTOR(3) NOT NULL,
    lastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS fiveM_illegal_transacciones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    amount BIGINT NOT NULL,
    playerId INT NOT NULL,
    cartelId INT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cartelId) REFERENCES fiveM_illegal_carteles(id)
);