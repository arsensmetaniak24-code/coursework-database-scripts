DROP DATABASE OnlineGame;

USE [master];
GO
ALTER DATABASE OnlineGame SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO
DROP DATABASE OnlineGame;
GO

CREATE DATABASE OnlineGame;
USE OnlineGame;

CREATE TABLE Item (
    item_id INT PRIMARY KEY,
    [name] NVARCHAR(20),
    [description] TEXT,
    max_stack_size INT,
    base_price INT,
)

CREATE TABLE PaymentType (
    payment_type_id INT PRIMARY KEY,
    [name] NVARCHAR(50)
)

CREATE TABLE TransactionStatus (
    transaction_status_id INT PRIMARY KEY,
    [name] NVARCHAR(15)
)

CREATE TABLE UserCountry (
    user_country_id INT PRIMARY KEY,
    [name] NVARCHAR(70)
)

CREATE TABLE WorldSize (
    world_size_id INT PRIMARY KEY,
    [name] NVARCHAR(10)
)

CREATE TABLE ServerRegion (
    server_region_id INT PRIMARY KEY,
    [name] NVARCHAR(10)
)

CREATE TABLE PlayerRole (
    player_role_id INT PRIMARY KEY,
    [name] NVARCHAR(15)
)

CREATE TABLE WebStatus (
    web_status_id INT PRIMARY KEY,
    [name] NVARCHAR(15)
)

CREATE TABLE GameUser (
    game_user_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    birth_date DATE,
    country INT,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    last_login DATETIME,
    web_status_id INT,
    two_factor_enabled BIT DEFAULT 0,
    FOREIGN KEY (country) REFERENCES UserCountry(user_country_id),
    FOREIGN KEY (web_status_id) REFERENCES WebStatus(web_status_id)
);

CREATE TABLE Player (
    player_id INT PRIMARY KEY,
    game_user_id INT NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    [level] INT,
    health INT,
    mana INT,
    gold INT,
    position_x INT,
    position_y INT,
    position_z INT,
    premium_currency INT,
    creation_date DATETIME,
    last_online DATETIME,
    [role_id] INT,
    FOREIGN KEY(game_user_id) REFERENCES GameUser(game_user_id),
    FOREIGN KEY([role_id]) REFERENCES PlayerRole(player_role_id)
);

CREATE TABLE GameServer (
    server_id INT PRIMARY KEY,
    [name] VARCHAR(100),
    ip_address VARCHAR(50),
    [port] INT,
    region INT,
    max_players INT,
    created_at DATETIME,
    [type] VARCHAR(50),
    administrator_id INT,
    FOREIGN KEY (administrator_id) REFERENCES Player(player_id),
    FOREIGN KEY (region) REFERENCES ServerRegion(server_region_id)
);

CREATE TABLE World (
    world_id INT PRIMARY KEY,
    server_id INT UNIQUE,
    seed INT,
    [name] VARCHAR(100),
    size INT,
    created_at DATETIME,
    last_save DATETIME,
    resources_data NVARCHAR(max),
    FOREIGN KEY (server_id) REFERENCES GameServer(server_id),
    FOREIGN KEY (size) REFERENCES WorldSize(world_size_id)
);

CREATE TABLE PaymentMethod (
    payment_method_id INT PRIMARY KEY,
    game_user_id INT,
    payment_type_id INT,
    [provider] VARCHAR(50),
    currency VARCHAR(10),
    created_at DATETIME,
    last_used DATETIME,
    is_default BIT,
    FOREIGN KEY (game_user_id) REFERENCES GameUser(game_user_id),
    FOREIGN KEY (payment_type_id) REFERENCES PaymentType(payment_type_id)
);

CREATE TABLE [Transaction] (
    transaction_id INT PRIMARY KEY,
    game_user_id INT,
    payment_method_id INT,
    amount FLOAT,
    currency VARCHAR(10),
    status_id INT,
    created_at DATETIME,
    processed_at DATETIME,
    [description] NVARCHAR(max),
    FOREIGN KEY (game_user_id) REFERENCES GameUser(game_user_id),
    FOREIGN KEY (payment_method_id) REFERENCES PaymentMethod(payment_method_id),
    FOREIGN KEY (status_id) REFERENCES TransactionStatus(transaction_status_id)
);

CREATE TABLE Inventory (
    inventory_id INT PRIMARY KEY,
    owner_player_id INT UNIQUE,
    capacity INT,
    FOREIGN KEY (owner_player_id) REFERENCES Player(player_id)
);

CREATE TABLE Slot (
    slot_id INT PRIMARY KEY,
    inventory_id INT,
    item_id INT,
    amount INT,
    start_time DATETIME,
    end_time DATETIME,
    modifiers NVARCHAR(max),
    FOREIGN KEY (inventory_id) REFERENCES Inventory(inventory_id),
    FOREIGN KEY (item_id) REFERENCES Item(item_id)
);

CREATE TABLE Clan (
    clan_id INT PRIMARY KEY,
    server_id INT,
    name VARCHAR(100),
    owner_id INT,
    description TEXT,
    level INT,
    max_players INT,
    created_at DATETIME,
    min_player_level INT,
    FOREIGN KEY (owner_id) REFERENCES Player(player_id),
    FOREIGN KEY (server_id) REFERENCES GameServer(server_id)
);

CREATE TABLE ClanPlayer (
    clan_id INT,
    player_id INT,
    start_time DATETIME,
    end_time DATETIME,
    PRIMARY KEY (clan_id, player_id),
    FOREIGN KEY (clan_id) REFERENCES Clan(clan_id),
    FOREIGN KEY (player_id) REFERENCES Player(player_id)
)