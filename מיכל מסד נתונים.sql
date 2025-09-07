USE [master]
GO
/****** Object:  Database [kolBo]    Script Date: 28/03/2024 14:09:36 ******/
CREATE DATABASE [kolBo]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'kolBo', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL14.MSSQLSERVER\MSSQL\DATA\kolBo.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'kolBo_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL14.MSSQLSERVER\MSSQL\DATA\kolBo_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
GO
ALTER DATABASE [kolBo] SET COMPATIBILITY_LEVEL = 140
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [kolBo].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [kolBo] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [kolBo] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [kolBo] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [kolBo] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [kolBo] SET ARITHABORT OFF 
GO
ALTER DATABASE [kolBo] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [kolBo] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [kolBo] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [kolBo] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [kolBo] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [kolBo] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [kolBo] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [kolBo] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [kolBo] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [kolBo] SET  ENABLE_BROKER 
GO
ALTER DATABASE [kolBo] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [kolBo] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [kolBo] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [kolBo] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [kolBo] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [kolBo] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [kolBo] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [kolBo] SET RECOVERY FULL 
GO
ALTER DATABASE [kolBo] SET  MULTI_USER 
GO
ALTER DATABASE [kolBo] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [kolBo] SET DB_CHAINING OFF 
GO
ALTER DATABASE [kolBo] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [kolBo] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [kolBo] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [kolBo] SET QUERY_STORE = OFF
GO
USE [kolBo]
GO
/****** Object:  Table [dbo].[Actions]    Script Date: 28/03/2024 14:09:36 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Actions](
	[actionsId] [int] IDENTITY(1,1) NOT NULL,
	[orderId] [int] NULL,
	[coupon] [int] NULL,
	[act] [nvarchar](10) NULL,
 CONSTRAINT [actions_id_pk] PRIMARY KEY CLUSTERED 
(
	[actionsId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Citys]    Script Date: 28/03/2024 14:09:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Citys](
	[cityId] [int] IDENTITY(1,1) NOT NULL,
	[cityName] [nvarchar](20) NULL,
 CONSTRAINT [citys_id_pk] PRIMARY KEY CLUSTERED 
(
	[cityId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Coupon]    Script Date: 28/03/2024 14:09:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Coupon](
	[couponId] [int] IDENTITY(1,1) NOT NULL,
	[balance] [int] NULL,
 CONSTRAINT [coupon_id_pk] PRIMARY KEY CLUSTERED 
(
	[couponId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Customers]    Script Date: 28/03/2024 14:09:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customers](
	[customerId] [int] IDENTITY(1,1) NOT NULL,
	[firstName] [nvarchar](10) NULL,
	[lastName] [nvarchar](10) NOT NULL,
	[phone] [nvarchar](10) NOT NULL,
	[UserAddress] [nvarchar](20) NULL,
	[cityId] [int] NULL,
	[coupon] [int] NULL,
 CONSTRAINT [customers_id_pk] PRIMARY KEY CLUSTERED 
(
	[customerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employees]    Script Date: 28/03/2024 14:09:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employees](
	[employeeId] [int] IDENTITY(1,1) NOT NULL,
	[firstName] [nvarchar](10) NULL,
	[lastName] [nvarchar](10) NOT NULL,
	[phone] [nvarchar](10) NOT NULL,
	[UserAddress] [nvarchar](20) NULL,
	[cityId] [int] NULL,
	[manager] [int] NULL,
 CONSTRAINT [employees_id_pk] PRIMARY KEY CLUSTERED 
(
	[employeeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Items]    Script Date: 28/03/2024 14:09:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Items](
	[itemsId] [int] IDENTITY(1,1) NOT NULL,
	[itemsName] [nvarchar](20) NOT NULL,
	[typeId] [int] NULL,
	[descriptions] [nvarchar](50) NULL,
	[price] [float] NULL,
 CONSTRAINT [items_id_pk] PRIMARY KEY CLUSTERED 
(
	[itemsId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderDetails]    Script Date: 28/03/2024 14:09:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderDetails](
	[orderId] [int] NULL,
	[itemsId] [int] NULL,
	[amount] [int] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 28/03/2024 14:09:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[orderId] [int] IDENTITY(1,1) NOT NULL,
	[customerId] [int] NULL,
	[employeeId] [int] NULL,
	[dateAndTime] [date] NULL,
	[paymentMethod] [nvarchar](10) NULL,
 CONSTRAINT [orders_id_pk] PRIMARY KEY CLUSTERED 
(
	[orderId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Type]    Script Date: 28/03/2024 14:09:37 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Type](
	[typeId] [int] IDENTITY(1,1) NOT NULL,
	[typesName] [nvarchar](20) NULL,
 CONSTRAINT [type_id_pk] PRIMARY KEY CLUSTERED 
(
	[typeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Citys] ON 
GO
INSERT [dbo].[Citys] ([cityId], [cityName]) VALUES (1, N'אלעד')
GO
INSERT [dbo].[Citys] ([cityId], [cityName]) VALUES (2, N'ירושלים')
GO
INSERT [dbo].[Citys] ([cityId], [cityName]) VALUES (3, N'בני ברק')
GO
INSERT [dbo].[Citys] ([cityId], [cityName]) VALUES (4, N'פתח תקוה')
GO
INSERT [dbo].[Citys] ([cityId], [cityName]) VALUES (5, N'תל אביב')
GO
SET IDENTITY_INSERT [dbo].[Citys] OFF
GO
SET IDENTITY_INSERT [dbo].[Coupon] ON 
GO
INSERT [dbo].[Coupon] ([couponId], [balance]) VALUES (1, 50)
GO
INSERT [dbo].[Coupon] ([couponId], [balance]) VALUES (2, 280)
GO
INSERT [dbo].[Coupon] ([couponId], [balance]) VALUES (3, 1120)
GO
INSERT [dbo].[Coupon] ([couponId], [balance]) VALUES (4, 75)
GO
INSERT [dbo].[Coupon] ([couponId], [balance]) VALUES (5, 95)
GO
INSERT [dbo].[Coupon] ([couponId], [balance]) VALUES (6, 88)
GO
SET IDENTITY_INSERT [dbo].[Coupon] OFF
GO
SET IDENTITY_INSERT [dbo].[Customers] ON 
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (1, N'מיכל', N'קרני', N'054887856', N'אבן גבירול 8', 1, NULL)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (3, N'ציפי', N'שטרנברגר', N'0533215468', N'יהודה הנשיא 81', 1, NULL)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (4, N'אילה', N'טננבוים', N'0556824584', N'ברטנורא 24', 1, 1)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (5, N'אילה', N'אביר', N'', N'רמבם 5', 1, NULL)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (6, N'שירה', N'וולס', N'0542636568', N'בן עוזיאל 7', 2, NULL)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (7, N'נועה', N'דומב', N'0153451553', N'טרומפלדור', 4, 4)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (8, N'שושי', N'פישר', N'0524541513', N'ארלוזורוב 16', 3, NULL)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (10, N'תמר', N'מילר', N'0524564666', N'אבן גבירול 55', 5, NULL)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (11, N'מירי', N'דרוק', N'0245356366', N'רבי מאיר 6', 5, NULL)
GO
INSERT [dbo].[Customers] ([customerId], [firstName], [lastName], [phone], [UserAddress], [cityId], [coupon]) VALUES (13, N'יד שרה', N'מוסד', N'0255566', NULL, 2, 2)
GO
SET IDENTITY_INSERT [dbo].[Customers] OFF
GO
SET IDENTITY_INSERT [dbo].[Employees] ON 
GO
INSERT [dbo].[Employees] ([employeeId], [firstName], [lastName], [phone], [UserAddress], [cityId], [manager]) VALUES (1, N'יהודה', N'לוי', N'0542856698', N'בן עוזיאל 9', 1, 6)
GO
INSERT [dbo].[Employees] ([employeeId], [firstName], [lastName], [phone], [UserAddress], [cityId], [manager]) VALUES (2, N'יונתן', N'וייס', N'0528745665', N'רבי מאיר 5', 2, 3)
GO
INSERT [dbo].[Employees] ([employeeId], [firstName], [lastName], [phone], [UserAddress], [cityId], [manager]) VALUES (3, N'אריאל', N'קרני', N'058778569', N'בן שטח 10', 5, NULL)
GO
INSERT [dbo].[Employees] ([employeeId], [firstName], [lastName], [phone], [UserAddress], [cityId], [manager]) VALUES (5, N'מוטי', N'פישר', N'0548875623', N'רבי עקיבא 8', 3, NULL)
GO
INSERT [dbo].[Employees] ([employeeId], [firstName], [lastName], [phone], [UserAddress], [cityId], [manager]) VALUES (6, N'ישראל', N'ברוורמן', N'0556488236', N'יהודה הנשיא 85', 1, NULL)
GO
INSERT [dbo].[Employees] ([employeeId], [firstName], [lastName], [phone], [UserAddress], [cityId], [manager]) VALUES (7, N'מיכאל', N'כהן', N'0533156482', N'אבו גבירול 17', 4, 3)
GO
SET IDENTITY_INSERT [dbo].[Employees] OFF
GO
SET IDENTITY_INSERT [dbo].[Items] ON 
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (1, N'עיפרון שפיצים', 1, N'מספר צבעים', 5.9)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (2, N'מחק', 1, NULL, 3)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (3, N'מחדד', 1, NULL, 2)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (4, N'עט פילוט לחיץ', 1, NULL, 10.9)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (5, N'עט פילוט', 1, NULL, 8.9)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (6, N'עט זברה', 1, NULL, 6)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (7, N'דפדפות A4', 1, NULL, 10)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (8, N'A5 דפדפות', 1, NULL, 10)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (9, N'מחברת ספירלה', 1, NULL, 11.9)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (10, N'מחברת שורה', 1, NULL, 7)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (11, N'מחברת 10 שורות', 1, NULL, 7)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (12, N'נילוניות', 1, NULL, 12)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (13, N'קלסר גדול', 1, NULL, 15)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (14, N'קלסר קטן', 1, NULL, 13)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (15, N'אופניי הילוכים', 2, NULL, 850)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (16, N'אופני הרים', 2, NULL, 1200)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (17, N'פליימוביל', 2, NULL, 180)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (18, N'קפלה', 2, NULL, 90)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (19, N'מגנטים', 2, NULL, 80)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (20, N'פאזל 1000 חלקים', 2, NULL, 50)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (21, N'קאטן', 2, NULL, 75)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (22, N'מונופול', 2, NULL, 75)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (23, N'בלונים', 3, NULL, 1.5)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (24, N'דפי הזמנות', 3, NULL, 4)
GO
INSERT [dbo].[Items] ([itemsId], [itemsName], [typeId], [descriptions], [price]) VALUES (25, N'בקבוק מודפס', 3, NULL, 25)
GO
SET IDENTITY_INSERT [dbo].[Items] OFF
GO
SET IDENTITY_INSERT [dbo].[Type] ON 
GO
INSERT [dbo].[Type] ([typeId], [typesName]) VALUES (1, N'מכשירי כתיבה')
GO
INSERT [dbo].[Type] ([typeId], [typesName]) VALUES (2, N'משחקים')
GO
INSERT [dbo].[Type] ([typeId], [typesName]) VALUES (3, N'מתנות')
GO
SET IDENTITY_INSERT [dbo].[Type] OFF
GO
ALTER TABLE [dbo].[Actions] ADD  DEFAULT ('הוצאה') FOR [act]
GO
ALTER TABLE [dbo].[Orders] ADD  DEFAULT (getdate()) FOR [dateAndTime]
GO
ALTER TABLE [dbo].[Orders] ADD  DEFAULT ('מזומן') FOR [paymentMethod]
GO
ALTER TABLE [dbo].[Actions]  WITH CHECK ADD  CONSTRAINT [actions_coupon_fk] FOREIGN KEY([coupon])
REFERENCES [dbo].[Coupon] ([couponId])
GO
ALTER TABLE [dbo].[Actions] CHECK CONSTRAINT [actions_coupon_fk]
GO
ALTER TABLE [dbo].[Actions]  WITH CHECK ADD  CONSTRAINT [actions_orderId_fk] FOREIGN KEY([orderId])
REFERENCES [dbo].[Orders] ([orderId])
GO
ALTER TABLE [dbo].[Actions] CHECK CONSTRAINT [actions_orderId_fk]
GO
ALTER TABLE [dbo].[Customers]  WITH CHECK ADD  CONSTRAINT [cus_citys_fk] FOREIGN KEY([cityId])
REFERENCES [dbo].[Citys] ([cityId])
GO
ALTER TABLE [dbo].[Customers] CHECK CONSTRAINT [cus_citys_fk]
GO
ALTER TABLE [dbo].[Customers]  WITH CHECK ADD  CONSTRAINT [cus_coupon_fk] FOREIGN KEY([coupon])
REFERENCES [dbo].[Coupon] ([couponId])
GO
ALTER TABLE [dbo].[Customers] CHECK CONSTRAINT [cus_coupon_fk]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [emp_citys_fk] FOREIGN KEY([cityId])
REFERENCES [dbo].[Citys] ([cityId])
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [emp_citys_fk]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [emp_employeeId_fk] FOREIGN KEY([manager])
REFERENCES [dbo].[Employees] ([employeeId])
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [emp_employeeId_fk]
GO
ALTER TABLE [dbo].[Items]  WITH CHECK ADD  CONSTRAINT [items_type_fk] FOREIGN KEY([typeId])
REFERENCES [dbo].[Type] ([typeId])
GO
ALTER TABLE [dbo].[Items] CHECK CONSTRAINT [items_type_fk]
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD  CONSTRAINT [orderDetails_items_fk] FOREIGN KEY([itemsId])
REFERENCES [dbo].[Items] ([itemsId])
GO
ALTER TABLE [dbo].[OrderDetails] CHECK CONSTRAINT [orderDetails_items_fk]
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD  CONSTRAINT [orderDetails_orderId_fk] FOREIGN KEY([orderId])
REFERENCES [dbo].[Orders] ([orderId])
GO
ALTER TABLE [dbo].[OrderDetails] CHECK CONSTRAINT [orderDetails_orderId_fk]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [orders_customerId_fk] FOREIGN KEY([customerId])
REFERENCES [dbo].[Customers] ([customerId])
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [orders_customerId_fk]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [orders_employeeId_fk] FOREIGN KEY([employeeId])
REFERENCES [dbo].[Employees] ([employeeId])
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [orders_employeeId_fk]
GO
ALTER TABLE [dbo].[Actions]  WITH CHECK ADD CHECK  (([act]='הוצאה' OR [act]='הכנסה'))
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD CHECK  (([paymentMethod]='קופון' OR [paymentMethod]='מזומן' OR [paymentMethod]='אשראי'))
GO
USE [master]
GO
ALTER DATABASE [kolBo] SET  READ_WRITE 
GO
