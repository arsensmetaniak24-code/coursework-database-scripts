USE OnlineGame;
GO

CREATE OR ALTER PROCEDURE dbo.sp_SetGameUser
    @game_user_id INT = NULL OUTPUT,
    @first_name VARCHAR(100) = NULL,
    @last_name VARCHAR(100) = NULL,
    @email VARCHAR(150) = NULL,
    @phone_number VARCHAR(20) = NULL,
    @birth_date DATE = NULL,
    @country INT = NULL,
    @web_status_id INT = 1
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @game_user_id IS NULL OR @game_user_id = 0
        BEGIN
            IF EXISTS (SELECT 1 FROM dbo.GameUser WHERE email = @email)
            BEGIN
                THROW 51000, 'User with this email already exists.', 1;
            END

            SET @game_user_id = 1 + ISNULL((SELECT TOP(1) game_user_id FROM dbo.GameUser ORDER BY game_user_id DESC), 0);

            INSERT INTO dbo.GameUser (game_user_id, first_name, last_name, email, phone_number, birth_date, country, web_status_id, registration_date)
            VALUES (@game_user_id, @first_name, @last_name, @email, @phone_number, @birth_date, @country, @web_status_id, CURRENT_TIMESTAMP);
            
            PRINT 'User created successfully with ID: ' + CAST(@game_user_id AS VARCHAR(10));
        END

        ELSE
        BEGIN
            IF NOT EXISTS (SELECT 1 FROM dbo.GameUser WHERE game_user_id = @game_user_id)
            BEGIN
                 THROW 51000, 'User ID not found for update.', 1;
            END

            UPDATE dbo.GameUser
            SET first_name   = ISNULL(@first_name, first_name),
                last_name    = ISNULL(@last_name, last_name),
                email        = ISNULL(@email, email),
                phone_number = ISNULL(@phone_number, phone_number),
                birth_date   = ISNULL(@birth_date, birth_date),
                country      = ISNULL(@country, country),
                web_status_id= ISNULL(@web_status_id, web_status_id)
            WHERE game_user_id = @game_user_id;

            PRINT 'User updated successfully.';
        END
    END TRY
    BEGIN CATCH
        PRINT 'Error in sp_SetGameUser: ' + ERROR_MESSAGE();
    END CATCH
END
GO