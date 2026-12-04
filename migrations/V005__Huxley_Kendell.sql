SET NUMERIC_ROUNDABORT OFF
GO
SET ANSI_PADDING, ANSI_WARNINGS, CONCAT_NULL_YIELDS_NULL, ARITHABORT, QUOTED_IDENTIFIER, ANSI_NULLS ON
GO
PRINT N'Creating [dbo].[AlbumReview]'
GO
CREATE TABLE [dbo].[AlbumReview]
(
[ReviewId] [int] NOT NULL,
[AlbumId] [int] NOT NULL,
[CustomerId] [int] NOT NULL,
[Rating] [int] NULL,
[ReviewText] [nvarchar] (1000) NULL,
[ReviewDate] [datetime] NOT NULL
)
GO
PRINT N'Creating primary key [PK_AlbumReview] on [dbo].[AlbumReview]'
GO
ALTER TABLE [dbo].[AlbumReview] ADD CONSTRAINT [PK_AlbumReview] PRIMARY KEY CLUSTERED ([ReviewId])
GO
PRINT N'Adding constraints to [dbo].[AlbumReview]'
GO
ALTER TABLE [dbo].[AlbumReview] ADD CONSTRAINT [UQ_AlbumReview_Album_Customer] UNIQUE NONCLUSTERED ([AlbumId], [CustomerId])
GO
PRINT N'Creating [dbo].[getProducts]'
GO
--GO
CREATE PROCEDURE [dbo].[getProducts]
    @parameter_name AS INT
-- WITH ENCRYPTION, RECOMPILE, EXECUTE AS CALLER|SELF|OWNER| 'user_name'
AS
BEGIN
    SELECT * FROM dbo.CustomerProducts
END
GO
PRINT N'Creating [dbo].[sp_StaffCSATReport]'
GO
CREATE PROCEDURE [dbo].[sp_StaffCSATReport]
    @EmployeeId INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        e.EmployeeId,
        e.FirstName + ' ' + e.LastName AS FullName,
        e.Title,
        COUNT(r.ReviewId) AS TotalReviews,
        ISNULL(AVG(CAST(r.Rating AS DECIMAL(3,2))), 0) AS AverageRating,
        MIN(r.Rating) AS MinRating,
        MAX(r.Rating) AS MaxRating,
        MAX(r.ReviewDate) AS LastReviewDate
    FROM dbo.Employee e
    LEFT JOIN dbo.StaffCSATReview r ON e.EmployeeId = r.EmployeeId
    WHERE (@EmployeeId IS NULL OR e.EmployeeId = @EmployeeId)
    GROUP BY e.EmployeeId, e.FirstName, e.LastName, e.Title
    ORDER BY AverageRating DESC;
END;
GO
PRINT N'Creating [dbo].[FlightStatus]'
GO
CREATE TABLE [dbo].[FlightStatus]
(
[FlightStatusId] [int] NOT NULL IDENTITY(1, 1),
[CustomerInfo] [int] NULL
)
GO
PRINT N'Creating primary key [PK_FlightStatus] on [dbo].[FlightStatus]'
GO
ALTER TABLE [dbo].[FlightStatus] ADD CONSTRAINT [PK_FlightStatus] PRIMARY KEY CLUSTERED ([FlightStatusId])
GO
PRINT N'Adding constraints to [dbo].[AlbumReview]'
GO
ALTER TABLE [dbo].[AlbumReview] ADD CONSTRAINT [CK_AlbumReview_Rating] CHECK (([Rating]>=(1) AND [Rating]<=(5)))
GO
PRINT N'Adding foreign keys to [dbo].[AlbumReview]'
GO
ALTER TABLE [dbo].[AlbumReview] ADD CONSTRAINT [FK_AlbumReview_Album] FOREIGN KEY ([AlbumId]) REFERENCES [dbo].[Album] ([AlbumId])
GO
ALTER TABLE [dbo].[AlbumReview] ADD CONSTRAINT [FK_AlbumReview_Customer] FOREIGN KEY ([CustomerId]) REFERENCES [dbo].[Customer] ([CustomerId])
GO

SET NUMERIC_ROUNDABORT OFF
GO
SET ANSI_PADDING, ANSI_WARNINGS, CONCAT_NULL_YIELDS_NULL, ARITHABORT, QUOTED_IDENTIFIER, ANSI_NULLS, NOCOUNT ON
GO
SET DATEFORMAT YMD
GO
SET XACT_ABORT ON
GO

