CREATE OR ALTER PROCEDURE dbo.sp_SetMembership
    @membership_id INT = NULL OUTPUT,
    @client_id INT = NULL,
    @type VARCHAR(50) = NULL,
    @start_date DATE = NULL,
    @conditions TEXT = NULL,
    @available_services TEXT = NULL,
    @price DECIMAL(10,2) = NULL
AS
BEGIN
    BEGIN TRY

        IF NOT EXISTS (SELECT 1 FROM dbo.Clients WHERE client_id = @client_id)
        BEGIN
            RAISERROR('Client with this ID does not exist. Please create the client first.', 16, 1);
            RETURN;
        END

        IF @membership_id IS NULL AND EXISTS (
            SELECT 1
            FROM dbo.Memberships
            WHERE client_id = @client_id
              AND type = @type
              AND start_date = @start_date
        )
        BEGIN
            RAISERROR('This exact membership already exists for this client.',16,1);
            RETURN;
        END

        IF @membership_id IS NULL AND EXISTS (
            SELECT 1
            FROM dbo.Memberships
            WHERE client_id = @client_id
              AND type = @type
              AND end_date >= @start_date
        )
        BEGIN
            RAISERROR('Client already has an active membership of this type.',16,1);
            RETURN;
        END

        DECLARE @end_date DATE;
        DECLARE @duration VARCHAR(50);

        SET @end_date = DATEADD(DAY, 30, @start_date);
        SET @duration = '30 days';

        IF @membership_id IS NULL
        BEGIN
            SET @membership_id = 1 + ISNULL(
                (SELECT TOP(1) membership_id 
                 FROM dbo.Memberships 
                 ORDER BY membership_id DESC),
                0
            );

            INSERT INTO dbo.Memberships(
                membership_id, client_id, type, start_date, end_date,
                duration, conditions, available_services, price
            ) 
            VALUES(
                @membership_id, @client_id, @type, @start_date, @end_date,
                @duration, @conditions, @available_services, @price
            );
        END

        ELSE
        BEGIN
            UPDATE TOP(1) dbo.Memberships
            SET 
                client_id = ISNULL(@client_id, client_id),
                type = ISNULL(@type, type),
                start_date = ISNULL(@start_date, start_date),
                end_date = CASE 
                              WHEN @start_date IS NOT NULL 
                                 THEN DATEADD(DAY, 30, @start_date)
                              ELSE end_date
                           END,
                duration = '30 days',
                conditions = ISNULL(@conditions, conditions),
                available_services = ISNULL(@available_services, available_services),
                price = ISNULL(@price, price)
            WHERE membership_id = @membership_id;
        END

    END TRY
    BEGIN CATCH
        SELECT ERROR_MESSAGE() AS ErrorMessage;
    END CATCH
END
GO

DECLARE @newId INT;

EXEC dbo.sp_SetMembership
    @client_id = 8, 
    @type = 'Personal',
    @start_date = '2025-12-08',
    @conditions = 'No freezing',
    @available_services = 'Personal yoga',
    @price = 2880.00,
    @membership_id = @newId OUTPUT;

SELECT @newId AS CreatedMembershipID;

SELECT * FROM dbo.Memberships ORDER BY membership_id;