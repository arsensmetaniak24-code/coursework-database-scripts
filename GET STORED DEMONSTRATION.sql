USE OnlineGame;
GO

EXEC dbo.sp_getUser;

EXEC dbo.sp_getUser 
    @game_user_id = 2;

EXEC dbo.sp_getUser 
    @email = 'gmail.com',
    @sort_column = 'first_name',
    @sort_direction = 0,
    @page_size = 2,
    @page_number = 2;


EXEC dbo.sp_getPlayer 
    @nickname = 'Arz';

EXEC dbo.sp_getPlayer 
    @min_level = 30,
    @sort_column = 'level',
    @sort_direction = 1;


EXEC dbo.sp_getTransaction 
    @game_user_id = 2,
    @sort_direction = 1;

EXEC dbo.sp_getTransaction 
    @min_amount = 35.0,
    @sort_column = 'amount',
    @sort_direction = 1;


EXEC dbo.sp_getItem 
    @name_part = 'Squishy Hero';

EXEC dbo.sp_getItem 
    @max_price = 30,
    @sort_column = 'base_price',
    @sort_direction = 0;
GO