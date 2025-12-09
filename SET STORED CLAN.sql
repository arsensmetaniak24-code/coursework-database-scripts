USE OnlineGame;
GO

CREATE OR ALTER PROCEDURE dbo.sp_SetClan
    @clan_id INT = NULL OUTPUT,
    @server_id INT = NULL,
    @name VARCHAR(100) = NULL,
    @owner_id INT = NULL,
    @description TEXT = NULL,
    @min_player_level INT = 1
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.GameServer WHERE server_id = @server_id)
            THROW 51000, 'Server ID does not exist.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Player WHERE player_id = @owner_id)
            THROW 51000, 'Owner (Player ID) does not exist.', 1;

        IF @clan_id IS NULL OR @clan_id = 0
        BEGIN
            SET @clan_id = 1 + ISNULL((SELECT TOP(1) clan_id FROM dbo.Clan ORDER BY clan_id DESC), 0);

            INSERT INTO dbo.Clan (clan_id, server_id, [name], owner_id, [description], [level], max_players, created_at, min_player_level)
            VALUES (@clan_id, @server_id, @name, @owner_id, @description, 1, 15, CURRENT_TIMESTAMP, @min_player_level);
        END
        ELSE
        BEGIN
            IF NOT EXISTS (SELECT 1 FROM dbo.Clan WHERE clan_id = @clan_id)
                 THROW 51000, 'Clan ID not found for update.', 1;

            UPDATE dbo.Clan
            SET [name] = ISNULL(@name, [name]),
                [description] = ISNULL(@description, [description]),
                owner_id = ISNULL(@owner_id, owner_id),
                min_player_level = ISNULL(@min_player_level, min_player_level)
                WHERE clan_id = @clan_id;
        END
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END
GO