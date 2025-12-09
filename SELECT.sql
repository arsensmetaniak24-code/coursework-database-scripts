USE OnlineGame;

-- Всьо з GameUser
SELECT * FROM GameUser;

-- Гравці з рівнем вище за 40
SELECT player_id, nickname, [level] FROM Player
WHERE [level] >= 40;

-- Юзери та їх країна
SELECT U.first_name, U.last_name, C.[name] AS country_name FROM GameUser AS U 
LEFT JOIN UserCountry AS C
ON U.country = C.user_country_id;

-- Онлайн юзери
SELECT U.first_name, U.last_name, S.[name] AS [Status]
FROM GameUser AS U
LEFT JOIN WebStatus as S
	ON U.web_status_id = S.web_status_id
WHERE 
	S.[name] = 'online';

-- Сервер, його світ та розмір світу
SELECT S.[name] AS [Server Name], W.[name] AS [World Name], Size.[name] AS [World Size]
FROM GameServer AS S
LEFT JOIN World AS W
ON S.server_id = W.world_id
LEFT JOIN WorldSize AS Size
ON W.size = Size.world_size_id

-- Список предметів кожного гравця
SELECT Pl.nickname AS Nickname, 
	[In].capacity AS [Inventory Capacity], 
	It.[name] AS [Item Name], 
	It.[description] AS [Item Description], 
	Sl.amount AS [Item Amount]
FROM Player as Pl
LEFT JOIN Inventory AS [In]
ON Pl.player_id = [In].owner_player_id
RIGHT JOIN Slot AS Sl
ON Sl.inventory_id = [In].inventory_id
LEFT JOIN Item AS It
ON It.item_id = Sl.item_id;

-- Список предметів, яких немає у гравця
Select Pl.nickname AS Nickname,
	It.[name] As [Missing Item Name],
	It.[description] AS [Missing Item Description]
FROM Player as Pl
CROSS JOIN Item as It
LEFT JOIN Inventory as Inv
	ON Pl.player_id = Inv.owner_player_id
LEFT JOIN Slot as Sl
	ON Sl.inventory_id = Inv.inventory_id AND Sl.item_id = It.item_id
WHERE Sl.item_id IS NULL;

-- Клани та їх учасники
SELECT Cl.[name] AS [Clan Name],
	Pl.nickname AS Nickname
FROM Clan AS Cl
JOIN ClanPlayer AS ClPl
ON Cl.clan_id = ClPl.clan_id
LEFT JOIN Player AS Pl
ON Pl.player_id = ClPl.player_id