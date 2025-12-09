USE OnlineGame;
GO

CREATE OR ALTER PROCEDURE dbo.sp_getItem
    @item_id INT = NULL,
    @name_part NVARCHAR(100) = NULL,
    @max_price INT = NULL,
    @page_size INT = 20,
    @page_number INT = 1,
    @sort_column NVARCHAR(30) = 'name',
    @sort_direction BIT = 0
AS BEGIN
    IF @item_id IS NOT NULL 
        AND NOT EXISTS(SELECT * FROM Item WHERE item_id = @item_id)
    BEGIN 
        PRINT('Item does not exist')
        RETURN
    END

    SELECT * FROM Item
    WHERE
        (@item_id IS NOT NULL AND item_id = @item_id)
        OR
        (@item_id IS NULL AND (
            (@name_part IS NOT NULL AND (
                [name] LIKE '%' + @name_part + '%' 
                OR [description] LIKE '%' + @name_part + '%'
            )) 
            OR
            (@max_price IS NOT NULL AND base_price <= @max_price)
        ))
        OR
        (@item_id IS NULL AND @name_part IS NULL AND @max_price IS NULL)

    ORDER BY 
    CASE WHEN @sort_direction = 0 THEN
        CASE @sort_column
            WHEN 'name' THEN [name]
            WHEN 'base_price' THEN CAST(base_price AS SQL_VARIANT)
        END
    END ASC,
    CASE WHEN @sort_direction = 1 THEN
        CASE @sort_column
            WHEN 'name' THEN [name]
            WHEN 'base_price' THEN CAST(base_price AS SQL_VARIANT)
        END
    END DESC

    OFFSET (@page_number - 1) * @page_size ROWS
    FETCH NEXT @page_size ROWS ONLY;
END
GO