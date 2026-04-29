create database  LibraryManagement;
use  LibraryManagement;

create table Author (
    AuthorID int primary key auto_increment,
    AuthorName varchar(100) NOT NULL
);

create table Book (
    BookID int primary key auto_increment,
    Title varchar(200) NOT NULL,
    AuthorID int,
    PublishYear int,
    Quantity int,
    foreign key (AuthorID) references Author(AuthorID)
);

create table Reader (
    ReaderID int primary key auto_increment,
    FullName varchar(100),
    Phone varchar(15),
    Email varchar(100)
);

create table Borrow_Card (
    CardID varchar(10) primary key,
    ReaderID int,
    BorrowDate date,
    foreign key (ReaderID) references Reader(ReaderID)
);

create table Borrow_Detail (
    CardID VARCHAR(10),
    BookID INT,
    Status VARCHAR(50),
	primary key (CardID, BookID),
    foreign key (CardID) references Borrow_Card(CardID),
    foreign key (BookID) references Book(BookID)
);

alter table Reader ADD Address varchar(255);

alter table Book change PublishYear NamPhatHanh int;

drop table Borrow_Detail;
drop table Borrow_Card;

insert into Author (AuthorName) values
('Nguyễn Nhật Ánh'),
('Jack London'),
('Nam Cao'),
('J.K. Rowling'),
('Tô Hoài');

insert into Book (Title, AuthorID, NamPhatHanh, Quantity) values
('Lập trình SQL căn bản', 1, 2018, 10),
('Tiếng gọi nơi hoang dã', 2, 2015, 5),
('Chí Phèo', 3, 2016, 7),
('Harry Potter', 4, 2020, 12),
('Dế mèn phiêu lưu ký', 5, 2017, 8);

insert into Reader (FullName, Phone, Email) values
('Nguyen Van A', '0123456789', 'a@gmail.com'),	
('Tran Thi B', '0987654321', NULL),
('Le Van C', '0111111111', 'c@gmail.com'),
('Pham Thi D', '0222222222', NULL),
('Hoang Van E', '0333333333', 'e@gmail.com');

insert into Borrow_Card values
('PM001', 1, '2026-04-10'),
('PM002', 2, '2026-04-12'),
('PM003', 3, '2026-03-05'),
('PM004', 4, '2026-04-15'),
('PM005', 5, '2026-04-20');

insert into Borrow_Detail values
('PM001', 1, 'Đã trả'),
('PM001', 2, 'Chưa trả'),
('PM002', 3, 'Đã trả'),
('PM003', 1, 'Chưa trả'),
('PM004', 2, 'Đã trả');

update Book
set Quantity = Quantity + 5
where AuthorID = (
    select AuthorID from Author where AuthorName = 'Nguyễn Nhật Ánh'
);

set FOREIGN_KEY_CHECKS = 0;
delete from	 Reader where Email IS NULL;
set FOREIGN_KEY_CHECKS = 1;

select * from Book
where NamPhatHanh between 2015 and 2023;

select R.FullName, B.CardID
from Reader R
join Borrow_Card B on R.ReaderID = B.ReaderID
where B.BorrowDate between '2026-04-01' and '2026-04-30';

select Title
from Book
where BookID in (
    select BookID
    from Borrow_Detail
    where CardID = 'PM001'
);

select FullName, Phone
from Reader
where ReaderID in (
    select ReaderID
    from Borrow_Card
    where CardID in (
       select CardID
        from Borrow_Detail
        where BookID = (
            select BookID
           from Book
            where Title = 'Lập trình SQL căn bản'
        )
    )
);

select CardID, Title, Status
from Borrow_Detail
join Book using (BookID)
where AuthorID = (
    select AuthorID
    from Author
    where AuthorName = 'Jack London'
);

