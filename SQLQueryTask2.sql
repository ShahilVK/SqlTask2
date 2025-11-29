use tempdb;

CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY IDENTITY(1,1),
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50)
);

CREATE TABLE Publishers (
    PublisherID INT PRIMARY KEY IDENTITY(1,1),
    PublisherName VARCHAR(100) NOT NULL,
    City VARCHAR(50)
);

CREATE TABLE Books (
    BookID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(200) NOT NULL,
    PublicationYear INT CHECK (PublicationYear >= 1500 AND PublicationYear <= YEAR(GETDATE())),
    AuthorID INT,
    PublisherID INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    FOREIGN KEY (PublisherID) REFERENCES Publishers(PublisherID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

INSERT INTO Authors (AuthorName, Country)
VALUES
('J.K. Rowling', 'UK'),
('George Orwell', 'UK'),
('Chetan Bhagat', 'India');


INSERT INTO Publishers (PublisherName, City)
VALUES
('Bloomsbury', 'London'),
('Penguin Books', 'New York'),
('HarperCollins', 'Delhi');


INSERT INTO Books (Title, PublicationYear, AuthorID, PublisherID)
VALUES
('Harry Potter', 1997, 1, 1),
('1984', 1949, 2, 2),
('Half Girlfriend', 2014, 3, 3),
('Animal Farm', 1945, 2, 2);


select * from Book
where PublicationYear = 1997;


select B.Title, A.AuthorName
from Books B
join Authors A on A.AuthorID = B.AuthorID
where A.AuthorName = 'george orwell';



select distinct AuthorID, AuthorName
from Authors;




select B.Title, A.AuthorName, P.PublisherName
from Books B
inner join Authors A on A.AuthorID = B.AuthorID
inner join Publishers P on P.PublisherID = B.PublisherID;



SELECT B.Title, A.AuthorName, P.PublisherName
FROM Books B
LEFT JOIN Authors A ON B.AuthorID = A.AuthorID
LEFT JOIN Publishers P ON B.PublisherID = P.PublisherID;




select B.Title, A.AuthorName
from Books B
right join Authors A 
on B.AuthorID = A.AuthorID;



select B.Title, A.AuthorName
from Books B
full outer join Authors A
on B.AuthorID = A.AuthorID;



delete from Authors where AuthorID = 2;


update Publishers
set PublisherID = 10
where PublisherID = 1;


SELECT AuthorName from Authors
union
select PublisherName from Publishers;