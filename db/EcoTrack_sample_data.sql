USE EcoTrack;
GO

SET NOCOUNT ON;
GO

-- =========================================================
-- Sample data for EcoTrack MVP
-- =========================================================

-- 1) Asset types
INSERT INTO dbo.AssetType (asset_type_id, asset_type_code, asset_type_name)
VALUES
    (1, 'SERVER', 'Serveur'),
    (2, 'LAPTOP', 'Laptop'),
    (3, 'WORKSTATION', 'Poste de travail'),
    (4, 'NETWORK', 'Equipement réseau');
GO

-- 2) Companies
SET IDENTITY_INSERT dbo.Company ON;
INSERT INTO dbo.Company (company_id, company_name, legal_name, company_code, country_code, created_at, is_active)
VALUES
    (1, 'GreenNova', 'GreenNova SAS', 'GNV', 'FR', '2024-01-15T09:00:00', 1),
    (2, 'BluePeak', 'BluePeak Services', 'BPS', 'BE', '2024-03-01T09:00:00', 1),
    (3, 'EcoData', 'EcoData Consulting', 'EDC', 'DE', '2024-04-20T09:00:00', 1);
SET IDENTITY_INSERT dbo.Company OFF;
GO

-- 3) Employees
SET IDENTITY_INSERT dbo.Employee ON;
INSERT INTO dbo.Employee (employee_id, company_id, employee_number, first_name, last_name, email, hire_date, termination_date, is_active, created_at)
VALUES
    (1, 1, 'GNV-001', 'Claire', 'Martin', 'claire.martin@greennova.fr', '2021-02-15', NULL, 1, '2024-01-15T09:30:00'),
    (2, 1, 'GNV-002', 'Lucas', 'Bernard', 'lucas.bernard@greennova.fr', '2022-01-10', NULL, 1, '2024-01-15T09:30:00'),
    (3, 1, 'GNV-003', 'Sophie', 'Dubois', 'sophie.dubois@greennova.fr', '2020-06-12', NULL, 1, '2024-01-15T09:30:00'),
    (4, 2, 'BPS-101', 'Antoine', 'Morel', 'antoine.morel@bluepeak.be', '2023-04-01', NULL, 1, '2024-03-01T09:45:00'),
    (5, 2, 'BPS-102', 'Emma', 'Petit', 'emma.petit@bluepeak.be', '2022-09-20', NULL, 1, '2024-03-01T09:45:00'),
    (6, 3, 'EDC-201', 'Nicolas', 'Robert', 'nicolas.robert@ecodata.de', '2021-11-18', NULL, 1, '2024-04-20T10:00:00');
SET IDENTITY_INSERT dbo.Employee OFF;
GO

-- 4) Assets
SET IDENTITY_INSERT dbo.Asset ON;
INSERT INTO dbo.Asset (asset_id, company_id, asset_type_id, manufacturer, model, serial_number, asset_name, purchase_date, warranty_end_date, status, location, created_at)
VALUES
    (101, 1, 1, 'Dell', 'PowerEdge R740', 'SRV-001-GNV', 'Serveur prod 01', '2022-01-10', '2027-01-10', 'ACTIVE', 'Datacenter Paris', '2024-01-15T10:00:00'),
    (102, 1, 1, 'HPE', 'ProLiant DL380', 'SRV-002-GNV', 'Serveur prod 02', '2021-11-05', '2026-11-05', 'ACTIVE', 'Datacenter Paris', '2024-01-15T10:00:00'),
    (103, 1, 2, 'Lenovo', 'ThinkPad T14', 'LAP-010-GNV', 'Laptop Claire', '2023-04-18', '2028-04-18', 'ACTIVE', 'Paris - Bureaux', '2024-01-15T10:00:00'),
    (104, 1, 2, 'Apple', 'MacBook Pro 14', 'LAP-011-GNV', 'Laptop Lucas', '2023-06-07', '2028-06-07', 'ACTIVE', 'Paris - Bureaux', '2024-01-15T10:00:00'),
    (105, 2, 3, 'HP', 'EliteDesk 800', 'WS-020-BPS', 'Poste Antoine', '2022-02-22', '2027-02-22', 'ACTIVE', 'Bruxelles - Open Space', '2024-03-01T10:15:00'),
    (106, 2, 4, 'Cisco', 'Catalyst 9300', 'NET-030-BPS', 'Switch Core', '2021-09-17', '2026-09-17', 'ACTIVE', 'Bruxelles - Datacenter', '2024-03-01T10:15:00'),
    (107, 3, 1, 'Supermicro', 'SYS-1029', 'SRV-040-EDC', 'Serveur analyse', '2020-12-20', '2025-12-20', 'ACTIVE', 'Berlin - Datacenter', '2024-04-20T10:30:00'),
    (108, 3, 2, 'Dell', 'Latitude 7440', 'LAP-050-EDC', 'Laptop Nicolas', '2024-01-03', '2029-01-03', 'ACTIVE', 'Berlin - Bureaux', '2024-04-20T10:30:00');
SET IDENTITY_INSERT dbo.Asset OFF;
GO

-- 5) Asset assignments history
SET IDENTITY_INSERT dbo.AssetAssignment ON;
INSERT INTO dbo.AssetAssignment (assignment_id, asset_id, employee_id, assigned_from, assigned_to, is_primary, notes, created_at)
VALUES
    (1, 103, 1, '2023-04-18T08:00:00', NULL, 1, 'Affectation principale', '2024-01-15T10:30:00'),
    (2, 104, 2, '2023-06-07T08:30:00', NULL, 1, 'Affectation principale', '2024-01-15T10:30:00'),
    (3, 105, 4, '2023-01-15T08:00:00', NULL, 1, 'Poste principal', '2024-03-01T10:45:00'),
    (4, 106, NULL, '2024-01-01T00:00:00', NULL, 0, 'Matériel réseau partagé', '2024-03-01T10:45:00'),
    (5, 108, 6, '2024-01-03T08:00:00', NULL, 1, 'Laptop de travail', '2024-04-20T10:45:00'),
    (6, 101, 3, '2024-02-01T08:00:00', NULL, 1, 'Admin infrastructure', '2024-01-15T10:30:00'),
    (7, 107, 6, '2024-05-01T08:00:00', NULL, 1, 'Serveur de calcul', '2024-04-20T10:45:00');
SET IDENTITY_INSERT dbo.AssetAssignment OFF;
GO

-- 6) Daily energy consumption
INSERT INTO dbo.EnergyConsumptionDaily (asset_id, consumption_date, electricity_kwh, cpu_usage_pct, memory_usage_pct, network_rx_gb, network_tx_gb, estimated_co2_kg, source_system, created_at)
VALUES
    (101, '2025-01-01', 18.400, 62.50, 71.00, 240.000, 180.000, 7.100, 'monitoring', '2025-01-02T09:00:00'),
    (101, '2025-01-02', 19.100, 65.00, 73.50, 255.000, 190.000, 7.400, 'monitoring', '2025-01-03T09:00:00'),
    (101, '2025-01-03', 17.800, 58.50, 68.00, 233.000, 175.000, 6.900, 'monitoring', '2025-01-04T09:00:00'),
    (102, '2025-01-01', 16.200, 54.00, 62.00, 210.000, 150.000, 6.300, 'monitoring', '2025-01-02T09:00:00'),
    (102, '2025-01-02', 16.800, 56.00, 64.50, 220.000, 160.000, 6.500, 'monitoring', '2025-01-03T09:00:00'),
    (103, '2025-01-01', 2.300, 20.00, 46.00, 18.500, 12.000, 0.900, 'laptop_agent', '2025-01-02T09:00:00'),
    (103, '2025-01-02', 2.600, 24.00, 49.50, 21.000, 13.500, 1.000, 'laptop_agent', '2025-01-03T09:00:00'),
    (104, '2025-01-01', 2.500, 23.50, 48.00, 20.000, 14.500, 0.950, 'laptop_agent', '2025-01-02T09:00:00'),
    (105, '2025-01-01', 3.100, 18.00, 41.00, 25.000, 19.000, 1.200, 'endpoint_agent', '2025-01-02T09:00:00'),
    (105, '2025-01-02', 3.400, 21.00, 45.00, 26.500, 20.000, 1.300, 'endpoint_agent', '2025-01-03T09:00:00'),
    (106, '2025-01-01', 9.500, 35.00, 58.00, 120.000, 110.000, 3.700, 'network_monitor', '2025-01-02T09:00:00'),
    (106, '2025-01-02', 10.200, 38.50, 60.00, 128.000, 116.500, 4.000, 'network_monitor', '2025-01-03T09:00:00'),
    (107, '2025-01-01', 22.300, 68.50, 78.00, 310.000, 250.000, 8.700, 'monitoring', '2025-01-02T09:00:00'),
    (107, '2025-01-02', 21.900, 66.00, 76.50, 295.000, 240.000, 8.500, 'monitoring', '2025-01-03T09:00:00'),
    (108, '2025-01-01', 2.100, 16.50, 39.00, 17.000, 11.000, 0.820, 'laptop_agent', '2025-01-02T09:00:00'),
    (108, '2025-01-02', 2.200, 17.00, 40.50, 18.200, 12.000, 0.860, 'laptop_agent', '2025-01-03T09:00:00');
GO

-- Optional: quick verifications
SELECT * FROM dbo.Company;
SELECT * FROM dbo.AssetType;
SELECT * FROM dbo.Employee;
SELECT * FROM dbo.Asset;
SELECT * FROM dbo.AssetAssignment;
SELECT TOP 10 * FROM dbo.EnergyConsumptionDaily;
GO