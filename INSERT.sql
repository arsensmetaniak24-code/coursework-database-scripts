USE OnlineGame;

INSERT INTO UserCountry (user_country_id, [name])
VALUES
(1, 'UA'),
(2, 'US'),
(3, 'UK'),
(4, 'PL'),
(5, 'BR'),
(6, 'PT');

INSERT INTO PaymentType (payment_type_id, [name])
VALUES
(1, 'MasterCard'),
(2, 'VISA'),
(3, 'PayPal'),
(4, 'Crypto');

INSERT INTO TransactionStatus ([transaction_status_id], [name])
VALUES
(1,'pending'),
(2, 'processing'),
(3, 'failed'),
(4, 'finished'),
(5, 'cancelled')

INSERT INTO ServerRegion (server_region_id, [name])
VALUES
(1, 'EU-1'),
(2, 'EU-2'),
(3, 'US-1'),
(4, 'US-2')

INSERT INTO WorldSize (world_size_id, [name])
VALUES
(1, 'Small'),
(2, 'Medium'),
(3, 'Big'),
(4, 'Large')

INSERT INTO PlayerRole
VALUES
(1, 'Warrior'),
(2, 'Mage'),
(3, 'Archer'),
(4, 'Rogue');

INSERT INTO WebStatus
VALUES
(1, 'Online'),
(2, 'Offline')

INSERT INTO GameUser
VALUES
(1, 'Oleh', 'Tendiuk', 'tendiuk@gmail.com', '+380666666666', '2007-07-27', 1, CURRENT_TIMESTAMP, '2025-10-04', 2, 1),
(2, 'Arsen', 'Smetaniak', 'arsensmetam@gmail.com', '+380666446674', '2006-11-11', 2, CURRENT_TIMESTAMP, '2025-10-06', 1, 1),
(3, 'John', 'Pork', 'chinl_pork@gmail.com', '+3808005553535', '2002-03-14', 3, CURRENT_TIMESTAMP, '2025-08-01', 1, 0),
(4, 'Ugabuga', 'Bob', 'supermaincrafter2052@main.ua', '+3801231231234', '2014-05-02', 5, CURRENT_TIMESTAMP, '2025-10-01', 2, 0),
(5, 'Ramon', 'Cat', 'ramon_the_cat2021@gmail.com', '+380506741070', '2021-06-01', 1, CURRENT_TIMESTAMP, '2025-10-6', 1, 1);

INSERT INTO Player
VALUES
(1, 1, 'Star_Angel2007', 34, 100, 100, 1208, 10, 12, 430, 0, '2024-01-04', '2024-01-04', 1),
(2, 2, 'Arzzzen', 53, 97, 38, 10476, 37, 48, 58, 199,'2023-05-30', '2024-01-05', 2),
(3, 2, 'Vladik', 23, 100, 100, 1403, 36, 48, 55, 0, '2023-06-01', '2024-01-06', 3),
(4, 3, 'Pork228', 36, 100, 100, 1228, 513, 15, 209, 50, '2025-01-25', '2025-01-27', 1),
(5, 4, 'TrulimeroTrulichina', 14, 15, 7, 104, 0, 0, 0, 0, '2025-03-04', '2025-04-05', 1),
(6, 5, 'Miau', 64, 100, 100, 22564, 406, 25, -129, 500, '2023-05-13', '2024-01-24', 2),
(7, 5, 'Purrito', 43, 100, 46, 10023, 13, 13, 13, 25, '2023-07-15', '2025-10-15', 4);

INSERT INTO GameServer
VALUES
(1, 'HighPixel', '228.1337.69', '32000', 1, 100, 2022-12-14, 'free', 2),
(2, 'Undertail', '6767.6767.6767', '32001', 3, 20, 2024-07-16, 'quest', 1);

INSERT INTO World
VALUES
(1, 1, 11111, 'LowVoxel', 3, 2022-12-14, 2025-06-10, 'JSON'),
(2, 2, 22222, 'LowKick', 2, 2024-07-16, 2025-06-07, 'JSON');
 
INSERT INTO PaymentMethod
VALUES
(1, 1, 4, 'BitCoin', 'USD', 2025-10-04, 2025-10-19, 1),
(2, 2, 1, 'MonoBank', 'UAH', 2025-12-04, 2025-10-14, 1),
(3, 5, 3, 'PayPal', 'CAD', 2025-14-03, 2025-10-20, 0)

INSERT INTO [Transaction]
VALUES
(1, 1, 1, 99, 'USD', 4, '2025-01-14 14:25', '2025-01-14 14:26', 'Premium subscription'),
(2, 2, 2, 29, 'UAH', 4, '2025-03-02 09:17', '2025-03-02 09:19', 'Premium currency'),
(3, 2, 2, 19, 'UAH', 4, '2025-04-21 18:03', '2025-04-21 18:04', 'Premium currency'),
(4, 1, 1, 199, 'USD', 4, '2025-05-10 11:42', '2025-05-10 11:43', 'Premium subscription'),
(5, 3, 3, 49, 'CAD', 4, '2025-07-28 08:55', '2025-07-28 08:56', 'Premium subscription'),
(6, 2, 2, 49, 'UAH', 4, '2025-08-13 16:37', '2025-08-13 16:38', 'Premium subscription'),
(7, 3, 3, 99, 'CAD', 4, '2025-09-30 20:15', '2025-09-30 20:17', 'Premium subscription');

INSERT INTO Inventory
VALUES
(1, 1, 80),
(2, 2, 40),
(3, 3, 50),
(4, 4, 30),
(5, 5, 35),
(6, 6, 100),
(7, 7, 50);

INSERT INTO Item 
VALUES
(1, 'Showel', 'Showel', 1, 30),
(2, 'Pickaxe', 'Pickaxe', 1, 30),
(3, 'Apple', 'Cool apple', 100, 2),
(4, 'Sword', 'Shiny Sword', 1, 35),
(5, 'Bow', 'Wooden Bow', 1, 30),
(6, 'Book', 'A Book about Squishy Hero', 100, 10),
(7, 'Backpack', 'Additional Inventory', 1, 25),
(8, 'Iron Bar', 'Sturdy Shiny Iron Bar', 100, 50),
(9, 'Diamond', 'Precious Diamond', 100, 200),
(10, 'Gold Bar', 'Valuable Shiny Gold Bar', 100, 150);

INSERT INTO Slot 
VALUES
(1, 1, 3, 5, '2025-10-04 09:54', '2025-10-04 09:58', ''),
(2, 1, 10, 1, '2025-10-04 09:54', '2025-10-04 09:58', ''),
(3, 1, 8, 2, '2025-10-04 09:54', '2025-10-04 09:58', ''),
(4, 1, 4, 1, '2025-10-04 09:54', '2025-10-04 09:58', ''),
(5, 1, 5, 2, '2025-10-04 09:54', '2025-10-04 09:58', ''),
(6, 2, 1, 1, '2025-10-05 10:12', '2025-10-05 10:20', ''),
(7, 2, 3, 10, '2025-10-05 10:12', '2025-10-05 10:20', ''),
(8, 2, 6, 5, '2025-10-05 10:12', '2025-10-05 10:20', ''),
(9, 2, 8, 20, '2025-10-05 10:12', '2025-10-05 10:20', ''),
(10, 2, 10, 2, '2025-10-05 10:12', '2025-10-05 10:20', ''),
(11, 3, 2, 1, '2025-10-06 15:43', '2025-10-06 15:45', ''),
(12, 3, 3, 15, '2025-10-06 15:43', '2025-10-06 15:45', ''),
(13, 3, 6, 7, '2025-10-06 15:43', '2025-10-06 15:45', ''),
(14, 3, 7, 1, '2025-10-06 15:43', '2025-10-06 15:45', ''),
(15, 3, 9, 2, '2025-10-06 15:43', '2025-10-06 15:45', ''),
(16, 4, 1, 1, '2025-10-07 11:11', '2025-10-07 11:13', ''),
(17, 4, 4, 1, '2025-10-07 11:11', '2025-10-07 11:13', ''),
(18, 4, 6, 4, '2025-10-07 11:11', '2025-10-07 11:13', ''),
(19, 4, 3, 30, '2025-10-07 11:11', '2025-10-07 11:13', ''),
(20, 4, 5, 1, '2025-10-07 11:11', '2025-10-07 11:13', ''),
(21, 5, 3, 40, '2025-10-08 08:00', '2025-10-08 08:05', ''),
(22, 5, 7, 1, '2025-10-08 08:00', '2025-10-08 08:05', ''),
(23, 5, 10, 3, '2025-10-08 08:00', '2025-10-08 08:05', ''),
(24, 5, 2, 1, '2025-10-08 08:00', '2025-10-08 08:05', ''),
(25, 5, 8, 10, '2025-10-08 08:00', '2025-10-08 08:05', ''),
(26, 6, 5, 1, '2025-10-09 12:20', '2025-10-09 12:22', ''),
(27, 6, 3, 70, '2025-10-09 12:20', '2025-10-09 12:22', ''),
(28, 6, 9, 5, '2025-10-09 12:20', '2025-10-09 12:22', ''),
(29, 6, 6, 10, '2025-10-09 12:20', '2025-10-09 12:22', ''),
(30, 6, 1, 1, '2025-10-09 12:20', '2025-10-09 12:22', ''),
(31, 7, 4, 1, '2025-10-10 19:10', '2025-10-10 19:12', ''),
(32, 7, 8, 15, '2025-10-10 19:10', '2025-10-10 19:12', ''),
(33, 7, 2, 1, '2025-10-10 19:10', '2025-10-10 19:12', ''),
(34, 7, 7, 1, '2025-10-10 19:10', '2025-10-10 19:12', ''),
(35, 7, 3, 25, '2025-10-10 19:10', '2025-10-10 19:12', '');

INSERT INTO Clan
VALUES
(1, 1, 'Dungeon mASSters', 1, 'Cool Clan', 5, 15, '2025-10-03', 20),
(2, 2, 'Squishy Tribe', 2, 'Nice clan', 7, 30, '2025-09-18', 15);

INSERT INTO ClanPlayer
VALUES
(1, 1, '2025-10-03', ''),
(1, 4, '2025-10-05', ''),
(1, 7, '2025-10-06', ''),
(2, 2, '2025-09-18', ''),
(2, 4, '2025-09-21', ''),
(2, 5, '2025-09-20', '');

SELECT * FROM [dbo].[Clan]
SELECT * FROM [dbo].[ClanPlayer]
SELECT * FROM [dbo].[GameServer]
SELECT * FROM [dbo].[GameUser]
SELECT * FROM [dbo].[Inventory]
SELECT * FROM [dbo].[Item]
SELECT * FROM [dbo].[PaymentMethod]
SELECT * FROM [dbo].[PaymentType]
SELECT * FROM [dbo].[Player]
SELECT * FROM [dbo].[PlayerRole]
SELECT * FROM [dbo].[ServerRegion]
SELECT * FROM [dbo].[Slot]
SELECT * FROM [dbo].[Transaction]
SELECT * FROM [dbo].[TransactionStatus]
SELECT * FROM [dbo].[UserCountry]
SELECT * FROM [dbo].[WebStatus]
SELECT * FROM [dbo].[World]
SELECT * FROM [dbo].[WorldSize]