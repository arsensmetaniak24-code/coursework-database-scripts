
CREATE OR ALTER PROCEDURE dbo.sp_getPlayer
    @player_id INT = NULL,
    @nickname NVARCHAR(50) = NULL,
    @min_level INT = NULL,
    @page_size INT = 20,
    @page_number INT = 1,
    @sort_column NVARCHAR(30) = 'nickname',
    @sort_direction BIT = 0
AS BEGIN
    SET NOCOUNT ON;

    IF @player_id IS NOT NULL 
        AND NOT EXISTS(SELECT 1 FROM dbo.Player WHERE player_id = @player_id)
    BEGIN 
        PRINT('Player with this ID does not exist')
        RETURN
    END

    SELECT * FROM dbo.Player
    WHERE
        (@player_id IS NOT NULL AND player_id = @player_id)
        OR
        (@player_id IS NULL AND (
            (@nickname IS NOT NULL AND nickname LIKE '%' + @nickname + '%') OR
            (@min_level IS NOT NULL AND [level] >= @min_level)
        ))
        OR
        (@player_id IS NULL AND @nickname IS NULL AND @min_level IS NULL)

    ORDER BY 
    CASE WHEN @sort_direction = 0 THEN
        CASE @sort_column
            WHEN 'nickname' THEN nickname
            WHEN 'level' THEN CAST([level] AS SQL_VARIANT)
            WHEN 'gold' THEN CAST(gold AS SQL_VARIANT)
        END
    END ASC,
    CASE WHEN @sort_direction = 1 THEN
        CASE @sort_column
            WHEN 'nickname' THEN nickname
            WHEN 'level' THEN CAST([level] AS SQL_VARIANT)
            WHEN 'gold' THEN CAST(gold AS SQL_VARIANT)
        END
    END DESC

    OFFSET (@page_number - 1) * @page_size ROWS
    FETCH NEXT @page_size ROWS ONLY;
END;
GO