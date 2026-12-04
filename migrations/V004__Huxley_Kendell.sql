SET NUMERIC_ROUNDABORT OFF
GO
SET ANSI_PADDING, ANSI_WARNINGS, CONCAT_NULL_YIELDS_NULL, ARITHABORT, QUOTED_IDENTIFIER, ANSI_NULLS ON
GO
PRINT N'Creating [dbo].[AuditLog]'
GO
CREATE TABLE [dbo].[AuditLog]
(
[AuditLogId] [int] NOT NULL IDENTITY(1, 1),
[TableName] [nvarchar] (128) NOT NULL,
[Operation] [nvarchar] (10) NOT NULL,
[RecordId] [int] NOT NULL,
[ChangedBy] [nvarchar] (256) NOT NULL,
[ChangedDate] [datetime] NOT NULL CONSTRAINT [DF_AuditLog_ChangedDate] DEFAULT (getdate()),
[Details] [nvarchar] (max) NULL,
[Huxley] [nvarchar] (max) NULL,
[Steven] [nvarchar] (max) NULL
)
GO
PRINT N'Creating primary key [PK_AuditLog] on [dbo].[AuditLog]'
GO
ALTER TABLE [dbo].[AuditLog] ADD CONSTRAINT [PK_AuditLog] PRIMARY KEY CLUSTERED ([AuditLogId])
GO
PRINT N'Creating index [IX_AuditLog_ChangedDate] on [dbo].[AuditLog]'
GO
CREATE NONCLUSTERED INDEX [IX_AuditLog_ChangedDate] ON [dbo].[AuditLog] ([ChangedDate])
GO
PRINT N'Creating index [IX_AuditLog_TableName] on [dbo].[AuditLog]'
GO
CREATE NONCLUSTERED INDEX [IX_AuditLog_TableName] ON [dbo].[AuditLog] ([TableName])
GO
PRINT N'Creating [dbo].[AddressBook]'
GO
CREATE TABLE [dbo].[AddressBook]
(
[AddressBookId] [int] NOT NULL IDENTITY(1, 1),
[CustomerId] [int] NULL,
[FirstName] [nvarchar] (24) NULL,
[LastName] [nvarchar] (24) NULL,
[Age] [int] NULL,
[TwitterID] [nchar] (10) NULL,
[Test] [nchar] (10) NULL,
[ReviewId] [int] NULL,
[SocialSingUp] [int] NULL,
[MCPChange] [int] NULL,
[PayingCustomer] [int] NULL
)
GO
PRINT N'Creating primary key [PK_AddressBook] on [dbo].[AddressBook]'
GO
ALTER TABLE [dbo].[AddressBook] ADD CONSTRAINT [PK_AddressBook] PRIMARY KEY CLUSTERED ([AddressBookId])
GO
PRINT N'Creating index [IFK_AddressBookCustomerId] on [dbo].[AddressBook]'
GO
CREATE NONCLUSTERED INDEX [IFK_AddressBookCustomerId] ON [dbo].[AddressBook] ([CustomerId])
GO
PRINT N'Creating [dbo].[CustomerProducts]'
GO
CREATE TABLE [dbo].[CustomerProducts]
(
[CustomerProductsId] [int] NOT NULL IDENTITY(1, 1),
[FirstName] [nvarchar] (24) NULL,
[Company] [nvarchar] (24) NULL,
[Products] [nvarchar] (24) NULL,
[TestID] [int] NULL
)
GO
PRINT N'Creating primary key [PK_CustomerProducts] on [dbo].[CustomerProducts]'
GO
ALTER TABLE [dbo].[CustomerProducts] ADD CONSTRAINT [PK_CustomerProducts] PRIMARY KEY CLUSTERED ([CustomerProductsId])
GO
PRINT N'Creating [dbo].[FlightTracker]'
GO
CREATE TABLE [dbo].[FlightTracker]
(
[FlightTrackerId] [int] NOT NULL IDENTITY(1, 1),
[FlightID] [int] NULL,
[FlightNumber] [int] NULL
)
GO
PRINT N'Creating primary key [PK_FlightTracker] on [dbo].[FlightTracker]'
GO
ALTER TABLE [dbo].[FlightTracker] ADD CONSTRAINT [PK_FlightTracker] PRIMARY KEY CLUSTERED ([FlightTrackerId])
GO
PRINT N'Adding foreign keys to [dbo].[AddressBook]'
GO
ALTER TABLE [dbo].[AddressBook] ADD CONSTRAINT [FK_AddressBookCustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [dbo].[Customer] ([CustomerId])
GO

SET NUMERIC_ROUNDABORT OFF
GO
SET ANSI_PADDING, ANSI_WARNINGS, CONCAT_NULL_YIELDS_NULL, ARITHABORT, QUOTED_IDENTIFIER, ANSI_NULLS, NOCOUNT ON
GO
SET DATEFORMAT YMD
GO
SET XACT_ABORT ON
GO

PRINT(N'Add 3 rows to [dbo].[AppConfig]')
INSERT INTO [dbo].[AppConfig] ([ConfigId], [ConfigKey], [ConfigValue]) VALUES (4, N'Central', N'ON')
INSERT INTO [dbo].[AppConfig] ([ConfigId], [ConfigKey], [ConfigValue]) VALUES (5, N'Prod', N'ON')
INSERT INTO [dbo].[AppConfig] ([ConfigId], [ConfigKey], [ConfigValue]) VALUES (6, N'Central', N'ON')

