USE PharmaSourceDB;
GO

-- Recorded incremental SQL pattern. Supply fixed run boundaries
-- using SQL parameters in the calling context.
-- A successful zero-row Patients run was recorded.
-- Changed-row testing and watermark advancement are pending.
-- SELECT * FROM dbo.Patients
-- WHERE UpdatedAt > @LastWatermark
--   AND UpdatedAt <= @CurrentWatermark;

-- Read the current saved boundary without changing it.
SELECT ControlID, SourceTable, LoadType, WatermarkColumn, LastWatermark
FROM dbo.PharmaIngestionControl
WHERE SourceSchema = 'dbo' AND SourceTable = 'Patients';
---klhvjhfth---
