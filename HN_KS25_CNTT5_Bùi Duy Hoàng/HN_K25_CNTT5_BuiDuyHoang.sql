create database ShopManager;
use ShopManager;

create table Categories (
	category_id int primary key auto_increment,
	category_name varchar(255) not null 
);

create table Products (
	product_id int primary key auto_increment,
	product_name varchar(255) not null,
	price decimal(10,2) not null check(price >= 0 ),
	stock int check(stock >= 0 ),
	category_id int not null,
	foreign key ( category_id ) references Categories (category_id)
);

 insert into Categories ( category_name )
 values 
 ( N'Điện tử'),
 ( N'Thời trang');
 
 insert into Products(product_name , price , stock , category_id)
 values
 (N'iPhone 15'),
 (25000000 ),
 (10),
 (1);
 
 
