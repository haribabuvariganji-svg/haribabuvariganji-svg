USE PharmaSourceDB;
GO

-- Recorded permission-check example. Run under the identity being tested.
SELECT HAS_PERMS_BY_NAME(DB_NAME(), 'DATABASE', 'CONNECT') AS CanConnect;
