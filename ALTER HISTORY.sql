USE OnlineGame;

ALTER TABLE GameUser ADD 
ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
	CONSTRAINT DF_Default_ValidFrom DEFAULT SYSUTCDATETIME(),
ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
	CONSTRAINT DF_Default_ValidTo DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),
PERIOD FOR SYSTEM_TIME(ValidFrom, ValidTo);

ALTER TABLE GameUser SET
	(SYSTEM_VERSIONING = ON (HISTORY_TABLE = dbo.GameUser_History));

INSERT INTO GameUser
VALUES
(6, 'Chupakabra', 'Prikol', 'blablabla@lorem.ipsum', '+380123123123', '2005-05-06', 1, CURRENT_TIMESTAMP, '2025-10-04', 2, 0);

UPDATE GameUser 
SET first_name = 'NotChupakabra'
WHERE game_user_id = 6;

SELECT * FROM GameUser
WHERE game_user_id = 6;

SELECT * FROM dbo.GameUser_History;

DELETE FROM GameUser 
WHERE game_user_id = 6;

SELECT * FROM GameUser
WHERE game_user_id = 6;

SELECT * FROM dbo.GameUser_History;

ALTER TABLE Player ADD 
ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
	CONSTRAINT DF_Default_ValidFrom DEFAULT SYSUTCDATETIME(),
ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
	CONSTRAINT DF_Default_ValidTo DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),
PERIOD FOR SYSTEM_TIME(ValidFrom, ValidTo);

ALTER TABLE Player SET
	(SYSTEM_VERSIONING = ON (HISTORY_TABLE = dbo.Player_History));

INSERT INTO Player VALUES
(8, 6, 'MIAU', 999, 100, 46, 10023, 13, 13, 13, 25, '2023-07-15', '2025-10-15', 4);

SELECT * FROM Player
WHERE player_id = 8;

SELECT * FROM dbo.Player_History;

UPDATE Player
SET nickname = 'BARK'
WHERE player_id = 8;

SELECT * FROM Player
WHERE player_id = 8;

SELECT * FROM dbo.Player_History;

DELETE FROM Player
WHERE player_id = 8;

SELECT * FROM Player
WHERE player_id = 8;

SELECT * FROM dbo.Player_History;