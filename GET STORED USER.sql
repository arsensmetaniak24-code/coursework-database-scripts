USE OnlineGame;
GO

CREATE OR ALTER PROCEDURE dbo.sp_getUser
	@game_user_id INT = NULL,
	@name NVARCHAR(100) = NULL,
	@email NVARCHAR(150) = NULL,
	@page_size INT = 20,
	@page_number INT = 1,
	@sort_column NVARCHAR(30) = 'first_name',
	@sort_direction BIT = 0
AS BEGIN
	IF @game_user_id is not NULL 
		AND NOT EXISTS(SELECT * FROM GameUser AS U
			WHERE U.game_user_id = @game_user_id)
	BEGIN 
		PRINT('Incorrect value of game_user_id')
		RETURN
	END

	SELECT * FROM GameUser
	WHERE

		(@game_user_id IS NOT NULL AND game_user_id = @game_user_id)
		OR
		(@game_user_id IS NULL AND @name IS NOT NULL AND (
			last_name LIKE @name + '%' OR first_name LIKE @name + '%'))
		OR
		(@game_user_id IS NULL AND @name IS NULL AND @email IS NOT NULL AND email LIKE @email + '%')
		OR
		(@game_user_id IS NULL AND @name IS NULL AND @email IS NULL)

	ORDER BY 
	CASE WHEN @sort_direction = 0 THEN
		CASE @sort_column
			WHEN 'first_name' THEN first_name
			WHEN 'last_name' THEN last_name
		END
	END ASC,

	CASE WHEN @sort_direction = 1 THEN
		CASE @sort_column
			WHEN 'first_name' THEN first_name
			WHEN 'last_name' THEN last_name
		END
	END DESC

	OFFSET (@page_number - 1) * @page_size ROWS
	FETCH NEXT @page_size ROWS ONLY;

END