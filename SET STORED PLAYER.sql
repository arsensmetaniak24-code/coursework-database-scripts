CREATE OR ALTER PROCEDURE dbo.sp_SetPlayer
    @player_id INT = NULL OUTPUT,
    @game_user_id INT,           -- Обов'язкове поле
    @nickname VARCHAR(50) = NULL,
    @role_id INT = NULL,
    @level INT = 1,              -- Дефолтні значення для новачків
    @gold INT = 0,
    @health INT = 100
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        -- Валідація зовнішнього ключа
        IF NOT EXISTS (SELECT 1 FROM dbo.GameUser WHERE game_user_id = @game_user_id)
        BEGIN
            THROW 51000, 'Game User ID does not exist. Create a user first.', 1;
        END

        IF @player_id IS NULL OR @player_id = 0
        BEGIN
            -- Генерація ID
            SET @player_id = 1 + ISNULL((SELECT TOP(1) player_id FROM dbo.Player ORDER BY player_id DESC), 0);

            INSERT INTO dbo.Player (player_id, game_user_id, nickname, [role_id], [level], gold, health, creation_date, last_online)
            VALUES (@player_id, @game_user_id, @nickname, @role_id, @level, @gold, @health, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
            
            PRINT 'Player created: ' + @nickname;
        END
        ELSE
        BEGIN
            UPDATE dbo.Player
            SET nickname = ISNULL(@nickname, nickname),
                [role_id] = ISNULL(@role_id, [role_id]),
                [level] = ISNULL(@level, [level]),
                gold = ISNULL(@gold, gold),
                health = ISNULL(@health, health),
                last_online = CURRENT_TIMESTAMP -- Оновлюємо час активності
            WHERE player_id = @player_id;

            PRINT 'Player updated.';
        END
    END TRY
    BEGIN CATCH
        PRINT 'Error in sp_SetPlayer: ' + ERROR_MESSAGE();
    END CATCH
END
GO