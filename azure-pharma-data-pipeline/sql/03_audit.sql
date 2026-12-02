USE PharmaSourceDB;
GO

-- Recorded audit table definition.
IF OBJECT_ID('dbo.PharmaPipelineAudit', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.PharmaPipelineAudit (
        AuditID BIGINT IDENTITY(1,1) PRIMARY KEY,
        ParentRunID NVARCHAR(100),
        ChildRunID NVARCHAR(100),
        ControlID INT,
        SourceTable SYSNAME,
        LoadType VARCHAR(20),
        StartTime DATETIME2(7) DEFAULT SYSUTCDATETIME(),
        EndTime DATETIME2(7) NULL,
        RowsRead BIGINT NULL,
        RowsWritten BIGINT NULL,
        Status VARCHAR(20) DEFAULT 'STARTED',
        ErrorMessage NVARCHAR(MAX) NULL
    );
END;
GO

-- Recorded procedure contracts (original bodies not recovered):
-- dbo.usp_PharmaAuditStart(@ParentRunID, @ChildRunID, @ControlID, @SourceTable, @LoadType)
-- Inserts STARTED and rejects duplicate ChildRunID.
-- dbo.usp_PharmaAuditComplete(@ChildRunID, @Status, @RowsRead, @RowsWritten, @ErrorMessage)
-- Completes matching STARTED row as SUCCEEDED or FAILED.

SELECT SourceTable, LoadType, RowsRead, RowsWritten,
       Status, StartTime, EndTime, ErrorMessage
FROM dbo.PharmaPipelineAudit
ORDER BY AuditID DESC;

SELECT TOP (30) AuditID, SourceTable, LoadType,
       RowsRead, RowsWritten, Status, StartTime, EndTime
FROM dbo.PharmaPipelineAudit
ORDER BY AuditID DESC;
