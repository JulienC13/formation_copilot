USE master;
GO

IF DB_ID('EcoTrack') IS NULL
BEGIN
    CREATE DATABASE EcoTrack;
END
GO

USE EcoTrack;
GO

CREATE TABLE dbo.Company (
    company_id INT IDENTITY(1,1) NOT NULL,
    company_name NVARCHAR(150) NOT NULL,
    legal_name NVARCHAR(200) NULL,
    company_code NVARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    created_at DATETIME2(0) NOT NULL CONSTRAINT DF_Company_created_at DEFAULT SYSUTCDATETIME(),
    is_active BIT NOT NULL CONSTRAINT DF_Company_is_active DEFAULT 1,
    CONSTRAINT PK_Company PRIMARY KEY (company_id),
    CONSTRAINT UQ_Company_company_code UNIQUE (company_code),
    CONSTRAINT CK_Company_company_name_not_empty CHECK (LEN(LTRIM(RTRIM(company_name))) > 0),
    CONSTRAINT CK_Company_country_code CHECK (LEN(country_code) = 2)
);
GO

CREATE TABLE dbo.Employee (
    employee_id BIGINT IDENTITY(1,1) NOT NULL,
    company_id INT NOT NULL,
    employee_number NVARCHAR(30) NOT NULL,
    first_name NVARCHAR(80) NOT NULL,
    last_name NVARCHAR(80) NOT NULL,
    email NVARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL,
    termination_date DATE NULL,
    is_active BIT NOT NULL CONSTRAINT DF_Employee_is_active DEFAULT 1,
    created_at DATETIME2(0) NOT NULL CONSTRAINT DF_Employee_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Employee PRIMARY KEY (employee_id),
    CONSTRAINT FK_Employee_Company FOREIGN KEY (company_id) REFERENCES dbo.Company(company_id),
    CONSTRAINT UQ_Employee_company_email UNIQUE (company_id, email),
    CONSTRAINT UQ_Employee_company_employee_number UNIQUE (company_id, employee_number),
    CONSTRAINT CK_Employee_name_not_empty CHECK (LEN(LTRIM(RTRIM(first_name))) > 0 AND LEN(LTRIM(RTRIM(last_name))) > 0),
    CONSTRAINT CK_Employee_hire_date CHECK (hire_date IS NOT NULL),
    CONSTRAINT CK_Employee_termination_date CHECK (termination_date IS NULL OR termination_date >= hire_date)
);
GO

CREATE TABLE dbo.AssetType (
    asset_type_id TINYINT IDENTITY(1,1) NOT NULL,
    asset_type_code NVARCHAR(20) NOT NULL,
    asset_type_name NVARCHAR(50) NOT NULL,
    CONSTRAINT PK_AssetType PRIMARY KEY (asset_type_id),
    CONSTRAINT UQ_AssetType_code UNIQUE (asset_type_code),
    CONSTRAINT UQ_AssetType_name UNIQUE (asset_type_name)
);
GO

CREATE TABLE dbo.Asset (
    asset_id BIGINT IDENTITY(1,1) NOT NULL,
    company_id INT NOT NULL,
    asset_type_id TINYINT NOT NULL,
    manufacturer NVARCHAR(100) NOT NULL,
    model NVARCHAR(100) NOT NULL,
    serial_number NVARCHAR(100) NOT NULL,
    asset_name NVARCHAR(120) NULL,
    purchase_date DATE NULL,
    warranty_end_date DATE NULL,
    status NVARCHAR(20) NOT NULL CONSTRAINT DF_Asset_status DEFAULT 'ACTIVE',
    location NVARCHAR(100) NULL,
    created_at DATETIME2(0) NOT NULL CONSTRAINT DF_Asset_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Asset PRIMARY KEY (asset_id),
    CONSTRAINT FK_Asset_Company FOREIGN KEY (company_id) REFERENCES dbo.Company(company_id),
    CONSTRAINT FK_Asset_AssetType FOREIGN KEY (asset_type_id) REFERENCES dbo.AssetType(asset_type_id),
    CONSTRAINT UQ_Asset_company_serial UNIQUE (company_id, serial_number),
    CONSTRAINT CK_Asset_status CHECK (status IN ('ACTIVE', 'AVAILABLE', 'IN_REPAIR', 'RETIRED', 'DECOMMISSIONED')),
    CONSTRAINT CK_Asset_purchase_date CHECK (purchase_date IS NULL OR purchase_date <= CAST(GETDATE() AS DATE)),
    CONSTRAINT CK_Asset_warranty_end_date CHECK (warranty_end_date IS NULL OR purchase_date IS NULL OR warranty_end_date >= purchase_date)
);
GO

CREATE TABLE dbo.AssetAssignment (
    assignment_id BIGINT IDENTITY(1,1) NOT NULL,
    asset_id BIGINT NOT NULL,
    employee_id BIGINT NULL,
    assigned_from DATETIME2(0) NOT NULL,
    assigned_to DATETIME2(0) NULL,
    is_primary BIT NOT NULL CONSTRAINT DF_AssetAssignment_is_primary DEFAULT 0,
    notes NVARCHAR(500) NULL,
    created_at DATETIME2(0) NOT NULL CONSTRAINT DF_AssetAssignment_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_AssetAssignment PRIMARY KEY (assignment_id),
    CONSTRAINT FK_AssetAssignment_Asset FOREIGN KEY (asset_id) REFERENCES dbo.Asset(asset_id),
    CONSTRAINT FK_AssetAssignment_Employee FOREIGN KEY (employee_id) REFERENCES dbo.Employee(employee_id),
    CONSTRAINT CK_AssetAssignment_dates CHECK (assigned_to IS NULL OR assigned_to >= assigned_from)
);
GO

CREATE TABLE dbo.EnergyConsumptionDaily (
    consumption_id BIGINT IDENTITY(1,1) NOT NULL,
    asset_id BIGINT NOT NULL,
    consumption_date DATE NOT NULL,
    electricity_kwh DECIMAL(12,3) NOT NULL,
    cpu_usage_pct DECIMAL(5,2) NULL,
    memory_usage_pct DECIMAL(5,2) NULL,
    network_rx_gb DECIMAL(12,3) NULL,
    network_tx_gb DECIMAL(12,3) NULL,
    estimated_co2_kg DECIMAL(12,3) NULL,
    source_system NVARCHAR(50) NOT NULL CONSTRAINT DF_EnergyConsumptionDaily_source_system DEFAULT 'monitoring',
    created_at DATETIME2(0) NOT NULL CONSTRAINT DF_EnergyConsumptionDaily_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_EnergyConsumptionDaily PRIMARY KEY (consumption_id),
    CONSTRAINT FK_EnergyConsumptionDaily_Asset FOREIGN KEY (asset_id) REFERENCES dbo.Asset(asset_id),
    CONSTRAINT UQ_EnergyConsumptionDaily_asset_day UNIQUE (asset_id, consumption_date),
    CONSTRAINT CK_EnergyConsumptionDaily_energy CHECK (electricity_kwh >= 0),
    CONSTRAINT CK_EnergyConsumptionDaily_cpu CHECK (cpu_usage_pct IS NULL OR (cpu_usage_pct >= 0 AND cpu_usage_pct <= 100)),
    CONSTRAINT CK_EnergyConsumptionDaily_memory CHECK (memory_usage_pct IS NULL OR (memory_usage_pct >= 0 AND memory_usage_pct <= 100)),
    CONSTRAINT CK_EnergyConsumptionDaily_network_rx CHECK (network_rx_gb IS NULL OR network_rx_gb >= 0),
    CONSTRAINT CK_EnergyConsumptionDaily_network_tx CHECK (network_tx_gb IS NULL OR network_tx_gb >= 0),
    CONSTRAINT CK_EnergyConsumptionDaily_co2 CHECK (estimated_co2_kg IS NULL OR estimated_co2_kg >= 0)
);
GO

CREATE NONCLUSTERED INDEX IX_Company_name
    ON dbo.Company (company_name ASC);
GO

CREATE NONCLUSTERED INDEX IX_Employee_company_active
    ON dbo.Employee (company_id ASC, is_active ASC)
    INCLUDE (employee_number, first_name, last_name, email, hire_date, termination_date);
GO

CREATE NONCLUSTERED INDEX IX_Employee_email
    ON dbo.Employee (email ASC);
GO

CREATE NONCLUSTERED INDEX IX_Asset_company_type_status
    ON dbo.Asset (company_id ASC, asset_type_id ASC, status ASC)
    INCLUDE (manufacturer, model, serial_number, asset_name, location);
GO

CREATE NONCLUSTERED INDEX IX_Asset_company_serial
    ON dbo.Asset (company_id ASC, serial_number ASC);
GO

CREATE NONCLUSTERED INDEX IX_AssetAssignment_asset_period
    ON dbo.AssetAssignment (asset_id ASC, assigned_from DESC)
    INCLUDE (employee_id, assigned_to, is_primary, notes);
GO

CREATE NONCLUSTERED INDEX IX_AssetAssignment_employee_period
    ON dbo.AssetAssignment (employee_id ASC, assigned_from DESC)
    INCLUDE (asset_id, assigned_to, is_primary);
GO

CREATE NONCLUSTERED INDEX IX_EnergyConsumptionDaily_asset_date
    ON dbo.EnergyConsumptionDaily (asset_id ASC, consumption_date DESC)
    INCLUDE (electricity_kwh, cpu_usage_pct, memory_usage_pct, estimated_co2_kg);
GO

CREATE NONCLUSTERED INDEX IX_EnergyConsumptionDaily_date_asset
    ON dbo.EnergyConsumptionDaily (consumption_date DESC, asset_id ASC)
    INCLUDE (electricity_kwh, estimated_co2_kg);
GO