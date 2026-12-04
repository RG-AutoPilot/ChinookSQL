SET NUMERIC_ROUNDABORT OFF
GO
SET ANSI_PADDING, ANSI_WARNINGS, CONCAT_NULL_YIELDS_NULL, ARITHABORT, QUOTED_IDENTIFIER, ANSI_NULLS ON
GO
PRINT N'Dropping foreign keys from [dbo].[AddressBook]'
GO
ALTER TABLE [dbo].[AddressBook] DROP CONSTRAINT [FK_AddressBookCustomerId]
GO
PRINT N'Dropping constraints from [dbo].[AddressBook]'
GO
ALTER TABLE [dbo].[AddressBook] DROP CONSTRAINT [PK_AddressBook]
GO
PRINT N'Dropping constraints from [dbo].[AuditLog]'
GO
ALTER TABLE [dbo].[AuditLog] DROP CONSTRAINT [PK_AuditLog]
GO
PRINT N'Dropping constraints from [dbo].[CustomerProducts]'
GO
ALTER TABLE [dbo].[CustomerProducts] DROP CONSTRAINT [PK_CustomerProducts]
GO
PRINT N'Dropping constraints from [dbo].[FlightTracker]'
GO
ALTER TABLE [dbo].[FlightTracker] DROP CONSTRAINT [PK_FlightTracker]
GO
PRINT N'Dropping constraints from [dbo].[AuditLog]'
GO
ALTER TABLE [dbo].[AuditLog] DROP CONSTRAINT [DF_AuditLog_ChangedDate]
GO
PRINT N'Dropping index [IFK_AddressBookCustomerId] from [dbo].[AddressBook]'
GO
DROP INDEX [IFK_AddressBookCustomerId] ON [dbo].[AddressBook]
GO
PRINT N'Dropping index [IX_AuditLog_TableName] from [dbo].[AuditLog]'
GO
DROP INDEX [IX_AuditLog_TableName] ON [dbo].[AuditLog]
GO
PRINT N'Dropping index [IX_AuditLog_ChangedDate] from [dbo].[AuditLog]'
GO
DROP INDEX [IX_AuditLog_ChangedDate] ON [dbo].[AuditLog]
GO
PRINT N'Dropping [dbo].[FlightTracker]'
GO
DROP TABLE [dbo].[FlightTracker]
GO
PRINT N'Dropping [dbo].[CustomerProducts]'
GO
DROP TABLE [dbo].[CustomerProducts]
GO
PRINT N'Dropping [dbo].[AddressBook]'
GO
DROP TABLE [dbo].[AddressBook]
GO
PRINT N'Dropping [dbo].[AuditLog]'
GO
DROP TABLE [dbo].[AuditLog]
GO

SET NUMERIC_ROUNDABORT OFF
GO
SET ANSI_PADDING, ANSI_WARNINGS, CONCAT_NULL_YIELDS_NULL, ARITHABORT, QUOTED_IDENTIFIER, ANSI_NULLS, NOCOUNT ON
GO
SET DATEFORMAT YMD
GO
SET XACT_ABORT ON
GO

PRINT(N'Delete 3 rows from [dbo].[AppConfig]')
DELETE FROM [dbo].[AppConfig] WHERE [ConfigId] = 4
DELETE FROM [dbo].[AppConfig] WHERE [ConfigId] = 5
DELETE FROM [dbo].[AppConfig] WHERE [ConfigId] = 6

