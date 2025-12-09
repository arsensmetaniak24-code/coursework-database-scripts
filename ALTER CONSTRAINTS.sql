USE OnlineGame;

ALTER TABLE Item
ADD CONSTRAINT CK_Item_Name_NotEmpty CHECK (LEN([name]) > 0),
    CONSTRAINT CK_Item_MaxStack CHECK (max_stack_size > 0),
    CONSTRAINT CK_Item_BasePrice CHECK (base_price >= 0),
    CONSTRAINT DF_Item_MaxStack DEFAULT (1) FOR max_stack_size,
    CONSTRAINT DF_Item_BasePrice DEFAULT (0) FOR base_price,
    CONSTRAINT UQ_Item_Name UNIQUE ([name]);

INSERT INTO [dbo].[Item]
VALUES (10, 'Lemon', 'Bitter', -1, -1);

ALTER TABLE GameUser
ADD CONSTRAINT CK_GameUser_FirstName_NotEmpty CHECK (LEN(first_name) > 0),
    CONSTRAINT CK_GameUser_LastName_NotEmpty CHECK (LEN(last_name) > 0),
    CONSTRAINT CK_GameUser_Email_Format CHECK (email LIKE '%@%.%'),
    CONSTRAINT CK_GameUser_BirthDate_Past CHECK (birth_date < GETDATE()),
    CONSTRAINT UQ_GameUser_Phone UNIQUE (phone_number);

INSERT INTO [dbo].GameUser
VALUES (10, 'Ramon', 'Cat', 'ramon_the_cat2021gmail.com', '+380506741070', '2021-06-01', 1, CURRENT_TIMESTAMP, '2025-10-6', 1, 1);;

ALTER TABLE Player
ADD CONSTRAINT CK_Player_Nickname_Length CHECK (LEN(nickname) >= 3),
    CONSTRAINT CK_Player_Level_Positive CHECK ([level] >= 1),
    CONSTRAINT CK_Player_Health_Positive CHECK (health >= 0),
    CONSTRAINT CK_Player_Mana_Positive CHECK (mana >= 0),
    CONSTRAINT CK_Player_Gold_Positive CHECK (gold >= 0),
    CONSTRAINT CK_Player_Premium_Positive CHECK (premium_currency >= 0),
    CONSTRAINT DF_Player_Level DEFAULT (1) FOR [level],
    CONSTRAINT DF_Player_Health DEFAULT (100) FOR health,
    CONSTRAINT DF_Player_Mana DEFAULT (50) FOR mana,
    CONSTRAINT DF_Player_Gold DEFAULT (0) FOR gold,
    CONSTRAINT DF_Player_Premium DEFAULT (0) FOR premium_currency,
    CONSTRAINT DF_Player_Creation DEFAULT (GETDATE()) FOR creation_date,
    CONSTRAINT UQ_Player_Nickname UNIQUE (nickname);

INSERT INTO Player
VALUES (10, 5, 'OK', 43, 100, 46, 10023, 13, 13, 13, 25, '2023-07-15', '2025-10-15', 4)

ALTER TABLE [Transaction]
ADD CONSTRAINT CK_Transaction_Amount_Positive CHECK (amount > 0),
    CONSTRAINT CK_Transaction_Processed_AfterCreated CHECK (processed_at IS NULL OR processed_at >= created_at),
    CONSTRAINT DF_Transaction_Amount DEFAULT (0) FOR amount,
    CONSTRAINT DF_Transaction_Created DEFAULT (GETDATE()) FOR created_at,
    CONSTRAINT DF_Transaction_Currency DEFAULT ('USD') FOR currency;

INSERT INTO [Transaction]
VALUES (10, 1, 1, 99, 'USD', 4, '2025-01-14 14:25', '2025-01-14 14:24', 'Premium subscription');

ALTER TABLE Inventory
ADD CONSTRAINT CK_Inventory_Capacity_Positive CHECK (capacity > 0);

INSERT INTO Inventory
VALUES (1, 1, -1);

ALTER TABLE Slot
ADD CONSTRAINT CK_Slot_Amount_Positive CHECK (amount > 0),
    CONSTRAINT CK_Slot_EndTime_AfterStart CHECK (end_time IS NULL OR end_time > start_time);
    
INSERT INTO Slot
VALUES (100, 1, 3, -2, '2025-10-04 09:54', '2025-10-04 09:58', '');

ALTER TABLE GameServer
ADD CONSTRAINT CK_GameServer_MaxPlayers CHECK (max_players > 0 AND max_players <= 1000),
    CONSTRAINT CK_GameServer_PortRange CHECK ([port] BETWEEN 1024 AND 65535),
    CONSTRAINT DF_GameServer_MaxPlayers DEFAULT (100) FOR max_players,
    CONSTRAINT DF_GameServer_Created DEFAULT (GETDATE()) FOR created_at,
    CONSTRAINT UQ_GameServer_IP_Port UNIQUE (ip_address, [port]);
    
INSERT INTO GameServer
VALUES (3, 'OK', '228.1337.69', '32000', 1, 100, 2022-12-14, 'free', 2);

ALTER TABLE Clan
ADD CONSTRAINT CK_Clan_Level_Positive CHECK (level >= 1),
    CONSTRAINT CK_Clan_MaxPlayers_Positive CHECK (max_players > 0),
    CONSTRAINT CK_Clan_MinPlayerLevel_Positive CHECK (min_player_level >= 1),
    CONSTRAINT DF_Clan_Level DEFAULT (1) FOR level,
    CONSTRAINT DF_Clan_Created DEFAULT (GETDATE()) FOR created_at;

ALTER TABLE ClanPlayer
ADD CONSTRAINT CK_ClanPlayer_EndTime_AfterStart CHECK (end_time IS NULL OR end_time = '' OR end_time > start_time),
    CONSTRAINT DF_ClanPlayer_Start DEFAULT (GETDATE()) FOR start_time;
