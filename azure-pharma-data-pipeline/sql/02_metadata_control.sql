USE PharmaSourceDB;
GO

-- Recorded table definition; create only when absent.
IF OBJECT_ID('dbo.PharmaIngestionControl', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.PharmaIngestionControl (
        ControlID INT IDENTITY(1,1) PRIMARY KEY,
        SourceSchema SYSNAME,
        SourceTable SYSNAME,
        TargetFolder NVARCHAR(300),
        TargetFileName NVARCHAR(200),
        LoadType VARCHAR(20),
        IsEnabled BIT,
        WatermarkColumn SYSNAME NULL,
        LastWatermark DATETIME2 NULL
    );
END;
GO

-- Initial metadata values reconstructed from the project notebook.
-- Not the original executed INSERT. Run only on an empty control table.
IF NOT EXISTS (SELECT 1 FROM dbo.PharmaIngestionControl)
BEGIN
    INSERT INTO dbo.PharmaIngestionControl
        (SourceSchema, SourceTable, TargetFolder, TargetFileName,
         LoadType, IsEnabled, WatermarkColumn, LastWatermark)
    VALUES
        ('dbo','Patients','bronze/patients','patients_initial.csv','FULL',1,'UpdatedAt','2026-10-01T09:00:00'),
        ('dbo','Medicines','bronze/medicines','medicines_initial.csv','FULL',1,'UpdatedAt','2026-10-01T09:00:00'),
        ('dbo','Prescriptions','bronze/prescriptions','Prescriptions.csv','FULL',1,'UpdatedAt','2026-10-08T09:00:00'),
        ('dbo','Sales','bronze/sales','sales.csv','FULL',1,'UpdatedAt','2026-10-14T09:00:00');
END;
GO

-- Recorded ADF Lookup query (First row only disabled).
SELECT ControlID, SourceSchema, SourceTable,
       TargetFolder, TargetFileName, LoadType, IsEnabled
FROM dbo.PharmaIngestionControl
WHERE IsEnabled = 1
ORDER BY ControlID;
