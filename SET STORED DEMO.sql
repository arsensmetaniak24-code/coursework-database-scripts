USE OnlineGame;
GO

DECLARE @NewUserID INT = 0;
DECLARE @NewPlayerID INT = 0;
DECLARE @NewClanID INT = 0;
DECLARE @NewTransactionID INT = 0;

SELECT * FROM dbo.GameUser WHERE game_user_id = @NewUserID;
SELECT * FROM dbo.Player WHERE player_id = @NewPlayerID;
SELECT * FROM dbo.Clan WHERE clan_id = @NewClanID;
SELECT * FROM dbo.[Transaction] WHERE transaction_id = @NewTransactionID;

EXEC dbo.sp_SetGameUser
    @game_user_id = @NewUserID OUTPUT,
    @first_name = 'Tania',
    @last_name = 'Lavryk',
    @email = 'tania_clan_leader@gmail.com',
    @phone_number = '+380990000001',
    @birth_date = '2007-10-26',
    @country = 1;
    
--DELETE FROM dbo.[Transaction] WHERE description = 'Clan founding fee';
--DELETE FROM dbo.Clan WHERE name = 'Code Queens';
--DELETE FROM dbo.Player WHERE nickname = 'Lady_T';
--DELETE FROM dbo.GameUser WHERE first_name = 'Tania';

EXEC dbo.sp_SetPlayer
    @player_id = @NewPlayerID OUTPUT,
    @game_user_id = @NewUserID,
    @nickname = 'Lady_T',
    @role_id = 2,
    @gold = 5000;

EXEC dbo.sp_SetClan
    @clan_id = @NewClanID OUTPUT,
    @server_id = 1,
    @name = 'Code Queens',
    @owner_id = @NewPlayerID,
    @description = 'Best clan ever';

EXEC dbo.sp_SetTransaction
    @transaction_id = @NewTransactionID OUTPUT,
    @game_user_id = @NewUserID,
    @payment_method_id = 1,
    @amount = 100.00,
    @currency = 'USD',
    @status_id = 1,
    @description = 'Clan founding fee';

EXEC dbo.sp_SetPlayer
    @player_id = @NewPlayerID,
    @game_user_id = @NewUserID,
    @level = 11,
    @gold = 4500;

EXEC dbo.sp_SetClan
    @clan_id = @NewClanID,
    @server_id = 1,
    @name = 'Code Queens',
    @owner_id = @NewPlayerID,
    @description = 'Official clan of Squishy Hero fans',
    @min_player_level = 10;

EXEC dbo.sp_SetTransaction
    @transaction_id = @NewTransactionID,
    @game_user_id = @NewUserID,
    @status_id = 4;

SELECT * FROM dbo.GameUser WHERE game_user_id = @NewUserID;
SELECT * FROM dbo.Player WHERE player_id = @NewPlayerID;
SELECT * FROM dbo.Clan WHERE clan_id = @NewClanID;
SELECT * FROM dbo.[Transaction] WHERE transaction_id = @NewTransactionID;

IF @NewTransactionID > 0
    DELETE FROM dbo.[Transaction] WHERE transaction_id = @NewTransactionID;

IF @NewClanID > 0
    DELETE FROM dbo.Clan WHERE clan_id = @NewClanID;

IF @NewPlayerID > 0
    DELETE FROM dbo.Player WHERE player_id = @NewPlayerID;

IF @NewUserID > 0
    DELETE FROM dbo.GameUser WHERE game_user_id = @NewUserID;
GO