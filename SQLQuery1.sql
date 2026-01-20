CREATE TABLE [dbo].[FoodCategories] (
    [CatID]    INT           IDENTITY (1, 1) NOT NULL,
    [CatTitle] VARCHAR (50)  NULL,
    [CatDesc]  VARCHAR (500) NULL,
    PRIMARY KEY CLUSTERED ([CatID] ASC)
);

CREATE TABLE [dbo].[Items] (
    [ItemID]    INT           IDENTITY (1, 1) NOT NULL,
    [CatID]     INT           NOT NULL,
    [FoodName]  VARCHAR (50)  NULL,
    [FoodPrice] FLOAT (53)    NULL,
    [About]     VARCHAR (500) NULL,
    [ItemImage] VARCHAR (50)  NULL,
    PRIMARY KEY CLUSTERED ([ItemID] ASC),
    CONSTRAINT [FK_FoodCategories] FOREIGN KEY ([CatID]) REFERENCES [dbo].[FoodCategories] ([CatID])
);

CREATE TABLE [dbo].[Sales] (
    [SalesID]   VARCHAR (10) NOT NULL,
    [ItemID]    INT          NOT NULL,
    [Quantity]  INT          NULL,
    [SalesDate] DATETIME     NULL,
    [Confirmed] BIT          DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([SalesID] ASC, [ItemID] ASC)
);

CREATE TABLE [dbo].[UserAccounts] (
    [Id]           INT           IDENTITY (1, 1) NOT NULL,
    [UserName]     VARCHAR (50)  NULL,
    [PasswordHash] VARCHAR (100) NULL,
    [Role]         VARCHAR (10)  NULL,
    [Enabled]      BIT           NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);