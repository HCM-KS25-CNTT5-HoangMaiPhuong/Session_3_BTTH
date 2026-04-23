

create table products(
	id char(5),
    name varchar(100),
    size enum('M','L','XL'),
    price int 
);

insert into products(id, name, size, price) 
value ('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, -200000),
('P05', 'Chân váy chữ A', 'M', 320000),
('P06', 'Áo khoác gió', NULL, 550000),     -- Lỗi: Size NULL
('P07', 'Quần Tây công sở', 'L', 380000),
('P08', 'Tất cổ cao', NULL, 45000),        -- Lỗi: Size NULL
('P09', 'Thắt lưng da', 'M', -150000), -- Lỗi: Giá âm
('P10', 'Giày Sneaker', NULL, -1200000);


update products set price= 400000 where id = 'P02';
update products set price = price * 1.1 ;
delete from products where id = 'P03';
delete from products where size is null or price < 0;

select * from products;
select name, size from products;
select * from products where price > 300000;
