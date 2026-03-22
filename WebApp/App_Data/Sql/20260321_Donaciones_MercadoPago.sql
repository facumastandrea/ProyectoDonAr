/*
    Incremental migration for dbo.Donaciones
    Goal:
    - Keep existing table and relationships intact
    - Add payment lifecycle fields for MercadoPago
    - Make Monto safe for money handling by converting FLOAT to DECIMAL(18,2)
    - Add indexes and filtered unique constraints for async webhook processing
*/
SET XACT_ABORT ON;
BEGIN TRANSACTION;
-- 1) Add the new payment lifecycle columns only if they do not already exist.
IF COL_LENGTH('dbo.Donaciones', 'Status') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD Status INT NOT NULL
            CONSTRAINT DF_Donaciones_Status DEFAULT (0) WITH VALUES;
END;
IF COL_LENGTH('dbo.Donaciones', 'PaymentProvider') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD PaymentProvider VARCHAR(50) NULL;
END;
IF COL_LENGTH('dbo.Donaciones', 'ExternalPaymentId') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD ExternalPaymentId VARCHAR(100) NULL;
END;
IF COL_LENGTH('dbo.Donaciones', 'PreferenceId') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD PreferenceId VARCHAR(100) NULL;
END;
IF COL_LENGTH('dbo.Donaciones', 'CreatedOn') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD CreatedOn DATETIME NOT NULL
            CONSTRAINT DF_Donaciones_CreatedOn DEFAULT (GETDATE()) WITH VALUES;
END;
IF COL_LENGTH('dbo.Donaciones', 'ConfirmedOn') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD ConfirmedOn DATETIME NULL;
END;
IF COL_LENGTH('dbo.Donaciones', 'IdempotencyKey') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD IdempotencyKey VARCHAR(100) NULL;
END;
IF COL_LENGTH('dbo.Donaciones', 'DonorEmail') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD DonorEmail VARCHAR(255) NULL;
END;
IF COL_LENGTH('dbo.Donaciones', 'IsAnonymous') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD IsAnonymous BIT NOT NULL
            CONSTRAINT DF_Donaciones_IsAnonymous DEFAULT (0) WITH VALUES;
END;
IF COL_LENGTH('dbo.Donaciones', 'Message') IS NULL
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD Message VARCHAR(500) NULL;
END;
-- 2) Constrain valid donation status values without altering existing relationships.
IF NOT EXISTS
(
    SELECT 1
    FROM sys.check_constraints
    WHERE name = 'CK_Donaciones_Status'
      AND parent_object_id = OBJECT_ID('dbo.Donaciones')
)
BEGIN
    ALTER TABLE dbo.Donaciones
        ADD CONSTRAINT CK_Donaciones_Status
            CHECK (Status IN (0, 1, 2, 3));
END;
-- 3) Safely migrate Monto from FLOAT to DECIMAL(18,2) if the current type is FLOAT.
--    The TRY_CONVERT guard stops the script before ALTER COLUMN if any value would overflow.
IF EXISTS
(
    SELECT 1
    FROM sys.columns c
    INNER JOIN sys.types t
        ON c.user_type_id = t.user_type_id
    WHERE c.object_id = OBJECT_ID('dbo.Donaciones')
      AND c.name = 'Monto'
      AND t.name = 'float'
)
BEGIN
    IF EXISTS
    (
        SELECT 1
        FROM dbo.Donaciones
        WHERE Monto IS NOT NULL
          AND TRY_CONVERT(DECIMAL(18,2), Monto) IS NULL
    )
    BEGIN
        THROW 51000, 'Cannot convert dbo.Donaciones.Monto to DECIMAL(18,2) because at least one existing value is out of range.', 1;
    END;
    ALTER TABLE dbo.Donaciones
        ALTER COLUMN Monto DECIMAL(18,2) NOT NULL;
END;
-- 4) Add lookup indexes used by payment creation, webhook reconciliation, and reporting.
--    Note: the existing foreign key column is idProyecto; this index satisfies the ProjectId requirement.
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Donaciones_PreferenceId'
      AND object_id = OBJECT_ID('dbo.Donaciones')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Donaciones_PreferenceId
        ON dbo.Donaciones (PreferenceId);
END;
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Donaciones_Status'
      AND object_id = OBJECT_ID('dbo.Donaciones')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Donaciones_Status
        ON dbo.Donaciones (Status);
END;
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Donaciones_idProyecto'
      AND object_id = OBJECT_ID('dbo.Donaciones')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Donaciones_idProyecto
        ON dbo.Donaciones (idProyecto);
END;
-- 5) Enforce uniqueness only when provider identifiers are present.
--    SQL Server filtered unique indexes behave as "unique when not null".
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'UX_Donaciones_ExternalPaymentId_NotNull'
      AND object_id = OBJECT_ID('dbo.Donaciones')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX UX_Donaciones_ExternalPaymentId_NotNull
        ON dbo.Donaciones (ExternalPaymentId)
        WHERE ExternalPaymentId IS NOT NULL;
END;
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'UX_Donaciones_IdempotencyKey_NotNull'
      AND object_id = OBJECT_ID('dbo.Donaciones')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX UX_Donaciones_IdempotencyKey_NotNull
        ON dbo.Donaciones (IdempotencyKey)
        WHERE IdempotencyKey IS NOT NULL;
END;
COMMIT TRANSACTION;