USE BD_HOSHOVSKA;
GO

CREATE OR ALTER PROCEDURE GetClients
    @ClientID INT = NULL,
    @Name NVARCHAR(50) = NULL
AS
BEGIN
    SELECT 
        client_id AS ClientID,
        first_name AS FirstName,
        surname AS LastName,
        phone AS Phone,
        email AS Email
    FROM Clients
    WHERE 
        (@ClientID IS NULL OR client_id = @ClientID)
        AND (
             @Name IS NULL 
             OR first_name LIKE @Name + '%'
             OR surname LIKE @Name + '%'
        );
END;
GO

CREATE OR ALTER PROCEDURE GetStaff
    @StaffID INT = NULL,
    @Name NVARCHAR(50) = NULL
AS
BEGIN
    SELECT 
        staff_id AS StaffID,
        first_name AS FirstName,
        surname AS LastName,
        position AS Position,
        phone AS Phone,
        email AS Email
    FROM Staff
    WHERE 
        (@StaffID IS NULL OR staff_id = @StaffID)
        AND (
             @Name IS NULL
             OR first_name LIKE @Name + '%'
             OR surname LIKE @Name + '%'
        );
END;
GO

CREATE OR ALTER PROCEDURE GetServices
    @ServiceID INT = NULL,
    @Name NVARCHAR(50) = NULL
AS
BEGIN
    SELECT 
        service_id AS ServiceID,
        name AS ServiceName,
        description AS Description,
        duration_minutes AS DurationMinutes,
        price AS Price,
        type AS ServiceType
    FROM Services
    WHERE 
        (@ServiceID IS NULL OR service_id = @ServiceID)
        AND (@Name IS NULL OR name LIKE @Name + '%');
END;
GO

-- TEST GetClients
EXEC GetClients;
EXEC GetClients @ClientID = 13;
EXEC GetClients @Name = 'A';

-- TEST GetStaff
EXEC GetStaff; 
EXEC GetStaff @StaffID = 5;
EXEC GetStaff @Name = 'A';

EXEC GetServices;
EXEC GetServices @ServiceID = 4;
EXEC GetServices @Name = 'P';
GO