USE PharmaSourceDB;
GO

-- Historical source counts: 6, 5, 8, 10.
SELECT 'Patients' AS TableName, COUNT(*) AS RowCount FROM dbo.Patients
UNION ALL
SELECT 'Medicines', COUNT(*) FROM dbo.Medicines
UNION ALL
SELECT 'Prescriptions', COUNT(*) FROM dbo.Prescriptions
UNION ALL
SELECT 'Sales', COUNT(*) FROM dbo.Sales;
--kiigyuh--