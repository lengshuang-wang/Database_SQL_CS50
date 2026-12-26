
PRAGMA foreign_keys = ON;

CREATE TABLE manufacturers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE models (
    id INTEGER PRIMARY KEY,
    manufacturer_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    category TEXT,
    FOREIGN KEY (manufacturer_id)
        REFERENCES manufacturers(id)
);

CREATE TABLE locations (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE devices (
    id INTEGER PRIMARY KEY,
    asset_code TEXT UNIQUE NOT NULL,
    name TEXT NOT NULL,
    model_id INTEGER NOT NULL,
    location_id INTEGER NOT NULL,
    status TEXT,
    FOREIGN KEY (model_id) REFERENCES models(id),
    FOREIGN KEY (location_id) REFERENCES locations(id)
);

CREATE TABLE engineers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    specialty TEXT
);

CREATE TABLE maintenance_records (
    id INTEGER PRIMARY KEY,
    device_id INTEGER NOT NULL,
    engineer_id INTEGER NOT NULL,
    maintenance_date TEXT,
    duration INTEGER,
    result TEXT,
    FOREIGN KEY (device_id) REFERENCES devices(id),
    FOREIGN KEY (engineer_id) REFERENCES engineers(id)
);

CREATE TABLE device_engineers (
    device_id INTEGER NOT NULL,
    engineer_id INTEGER NOT NULL,
    PRIMARY KEY (device_id, engineer_id),
    FOREIGN KEY (device_id) REFERENCES devices(id),
    FOREIGN KEY (engineer_id) REFERENCES engineers(id)
);

CREATE TABLE discovered_devices (
    asset_code TEXT PRIMARY KEY,
    ip_address TEXT
);

INSERT INTO manufacturers VALUES
(1, 'Q-SYS'),
(2, 'Shure'),
(3, 'NETGEAR'),
(4, 'Optoma'),
(5, 'HOLOPLOT');

INSERT INTO models VALUES
(1, 1, 'Core 110f', 'DSP'),
(2, 1, 'Core 5200', 'DSP'),
(3, 1, 'QIO-L4o', 'Audio I/O'),
(4, 2, 'AD4Q', 'Microphone'),
(5, 3, 'M4250', 'Network Switch'),
(6, 4, 'ZU820T', 'Projector'),
(7, 5, 'X2', 'Loudspeaker');

INSERT INTO locations VALUES
(1, 'Main Equipment Room'),
(2, 'Grandstand'),
(3, 'Parade Ring'),
(4, 'Control Room'),
(5, 'Storage Room');

INSERT INTO devices VALUES
(1, 'AV-001', 'Core-Main', 2, 1, 'Online'),
(2, 'AV-002', 'Core-Backup', 2, 1, 'Online'),
(3, 'AV-003', 'Core-GS01', 1, 2, 'Online'),
(4, 'AV-004', 'Core-PR01', 1, 3, 'Offline'),
(5, 'AV-005', 'QIO-GS01', 3, 2, 'Online'),
(6, 'AV-006', 'QIO-PR01', 3, 3, 'Fault'),
(7, 'AV-007', 'Mic-Receiver01', 4, 4, 'Online'),
(8, 'AV-008', 'Switch-Main', 5, 1, 'Online'),
(9, 'AV-009', 'Switch-GS01', 5, 2, 'Offline'),
(10, 'AV-010', 'Projector01', 6, 4, 'Online'),
(11, 'AV-011', 'Core-Spare', 1, 5, 'Spare'),
(12, 'AV-012', 'QIO-Spare', 3, 5, 'Spare');

INSERT INTO engineers VALUES
(1, 'Martin', 'Control'),
(2, 'David', 'Audio'),
(3, 'Jason', 'Network'),
(4, 'Kevin', 'Control'),
(5, 'Peter', 'Audio');

INSERT INTO maintenance_records VALUES
(1, 1, 1, '2026-10-01', 60, 'Completed'),
(2, 1, 1, '2026-11-01', 90, 'Completed'),
(3, 1, 3, '2026-12-01', 120, 'Completed'),
(4, 2, 1, '2026-11-02', 45, 'Completed'),
(5, 3, 2, '2026-10-05', 30, 'Completed'),
(6, 4, 1, '2026-11-10', 90, 'Failed'),
(7, 4, 4, '2026-12-10', 120, 'Failed'),
(8, 6, 2, '2026-10-15', 60, 'Completed'),
(9, 6, 1, '2026-11-15', 180, 'Failed'),
(10, 6, 4, '2026-12-15', 90, 'Failed'),
(11, 8, 3, '2026-11-20', 45, 'Completed'),
(12, 9, 3, '2026-12-20', 120, 'Failed');

INSERT INTO device_engineers VALUES
(1, 1),
(1, 3),
(2, 1),
(3, 1),
(3, 2),
(4, 1),
(4, 4),
(5, 2),
(6, 1),
(6, 2),
(6, 4),
(7, 2),
(8, 3),
(9, 3),
(10, 4);

INSERT INTO discovered_devices VALUES
('AV-001', '192.168.10.101'),
('AV-002', '192.168.10.102'),
('AV-003', '192.168.10.103'),
('AV-005', '192.168.10.105'),
('AV-006', '192.168.10.106'),
('AV-007', '192.168.10.107'),
('AV-008', '192.168.10.108'),
('AV-010', '192.168.10.110'),
('AV-013', '192.168.10.113'),
('AV-014', '192.168.10.114');
