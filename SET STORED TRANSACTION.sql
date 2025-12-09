CREATE OR ALTER PROCEDURE dbo.sp_SetTransaction
    @transaction_id INT = NULL OUTPUT,
    @game_user_id INT,
    @payment_method_id INT = NULL,
    @amount FLOAT = NULL,
    @currency VARCHAR(10) = 'USD',
    @status_id INT = 1, -- Pending
    @description NVARCHAR(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @transaction_id IS NULL OR @transaction_id = 0
        BEGIN
            SET @transaction_id = 1 + ISNULL((SELECT TOP(1) transaction_id FROM dbo.[Transaction] ORDER BY transaction_id DESC), 0);

            INSERT INTO dbo.[Transaction] (transaction_id, game_user_id, payment_method_id, amount, currency, status_id, [description], created_at)
            VALUES (@transaction_id, @game_user_id, @payment_method_id, @amount, @currency, @status_id, @description, CURRENT_TIMESTAMP);
            
            PRINT 'Transaction created with ID: ' + CAST(@transaction_id AS VARCHAR(10));
        END
        ELSE
        BEGIN
            -- “ранзакц≥њ зазвичай не редагують повн≥стю, т≥льки статус
            UPDATE dbo.[Transaction]
            SET status_id = ISNULL(@status_id, status_id),
                processed_at = CASE WHEN @status_id = 4 THEN CURRENT_TIMESTAMP ELSE processed_at END -- якщо статус Finished, ставимо дату
            WHERE transaction_id = @transaction_id;
            
            PRINT 'Transaction status updated.';
        END
    END TRY
    BEGIN CATCH
         PRINT 'Error in sp_SetTransaction: ' + ERROR_MESSAGE();
    END CATCH
END
GO