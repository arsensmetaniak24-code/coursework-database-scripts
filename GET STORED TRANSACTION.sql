USE OnlineGame;
GO

CREATE OR ALTER PROCEDURE dbo.sp_getTransaction
    @transaction_id INT = NULL,
    @game_user_id INT = NULL,
    @status_id INT = NULL,
    @min_amount FLOAT = NULL,
    @page_size INT = 20,
    @page_number INT = 1,
    @sort_column NVARCHAR(30) = 'created_at',
    @sort_direction BIT = 1
AS BEGIN
    SET NOCOUNT ON;

    IF @transaction_id IS NOT NULL 
        AND NOT EXISTS(SELECT 1 FROM dbo.[Transaction] WHERE transaction_id = @transaction_id)
    BEGIN 
        PRINT('Transaction not found')
        RETURN
    END

    SELECT * FROM dbo.[Transaction]
    WHERE
        (@transaction_id IS NOT NULL AND transaction_id = @transaction_id)
        OR
        (@transaction_id IS NULL AND (
            (@game_user_id IS NOT NULL AND game_user_id = @game_user_id) OR
            (@status_id IS NOT NULL AND status_id = @status_id) OR
            (@min_amount IS NOT NULL AND amount >= @min_amount)
        ))
        OR
        (@transaction_id IS NULL AND @game_user_id IS NULL AND @status_id IS NULL AND @min_amount IS NULL)

    ORDER BY 
    CASE WHEN @sort_direction = 0 THEN
        CASE @sort_column
            WHEN 'created_at' THEN CAST(created_at AS SQL_VARIANT)
            WHEN 'amount' THEN CAST(amount AS SQL_VARIANT)
        END
    END ASC,
    CASE WHEN @sort_direction = 1 THEN
        CASE @sort_column
            WHEN 'created_at' THEN CAST(created_at AS SQL_VARIANT)
            WHEN 'amount' THEN CAST(amount AS SQL_VARIANT)
        END
    END DESC

    OFFSET (@page_number - 1) * @page_size ROWS
    FETCH NEXT @page_size ROWS ONLY;
END
GO