create database management
use management
-- 1. Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);
INSERT INTO Departments (department_name) VALUES
('Computer Science'),
('Information Technology'),
('Electronics and Communication Engineering'),
('Electrical and Electronics Engineering'),
('Mechanical Engineering'),
('Civil Engineering'),
('Chemical Engineering'),
('Biotechnology'),
('Artificial Intelligence'),
('Data Science'),
('Cyber Security'),
('Software Engineering'),
('Mathematics'),
('Physics'),
('Chemistry'),
('Statistics'),
('Commerce'),
('Accounting'),
('Finance'),
('Economics'),
('Business Administration'),
('Management Studies'),
('Marketing'),
('Human Resource Management'),
('English'),
('History'),
('Political Science'),
('Public Administration'),
('Sociology'),
('Psychology'),
('Philosophy'),
('Journalism'),
('Mass Communication'),
('Law'),
('Education'),
('Library Science'),
('Environmental Science'),
('Geology'),
('Geography'),
('Agriculture'),
('Horticulture'),
('Veterinary Science'),
('Nursing'),
('Pharmacy'),
('Medicine'),
('Architecture'),
('Fine Arts'),
('Performing Arts'),
('Physical Education'),
('Tourism and Hospitality Management');
-- 2. Students
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    year_of_study INT,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);
INSERT INTO Students (name, email, phone, year_of_study, department_id) VALUES
('Aarav Sharma', 'aarav1@gmail.com', '9876500001', 1, 1),
('Priya Reddy', 'priya2@gmail.com', '9876500002', 2, 2),
('Rahul Kumar', 'rahul3@gmail.com', '9876500003', 3, 3),
('Sneha Patel', 'sneha4@gmail.com', '9876500004', 4, 4),
('Arjun Verma', 'arjun5@gmail.com', '9876500005', 1, 5),
('Ananya Singh', 'ananya6@gmail.com', '9876500006', 2, 6),
('Kiran Rao', 'kiran7@gmail.com', '9876500007', 3, 7),
('Divya Nair', 'divya8@gmail.com', '9876500008', 4, 8),
('Rohit Gupta', 'rohit9@gmail.com', '9876500009', 1, 9),
('Pooja Mehta', 'pooja10@gmail.com', '9876500010', 2, 10),

('Vikram Joshi', 'vikram11@gmail.com', '9876500011', 3, 11),
('Meera Iyer', 'meera12@gmail.com', '9876500012', 4, 12),
('Nikhil Das', 'nikhil13@gmail.com', '9876500013', 1, 13),
('Kavya Rao', 'kavya14@gmail.com', '9876500014', 2, 14),
('Aditya Mishra', 'aditya15@gmail.com', '9876500015', 3, 15),
('Neha Kapoor', 'neha16@gmail.com', '9876500016', 4, 16),
('Sanjay Reddy', 'sanjay17@gmail.com', '9876500017', 1, 17),
('Aisha Khan', 'aisha18@gmail.com', '9876500018', 2, 18),
('Harsha Vardhan', 'harsha19@gmail.com', '9876500019', 3, 19),
('Deepika Sen', 'deepika20@gmail.com', '9876500020', 4, 20),

('Manoj Kumar', 'manoj21@gmail.com', '9876500021', 1, 21),
('Bhavana Rao', 'bhavana22@gmail.com', '9876500022', 2, 22),
('Rakesh Jain', 'rakesh23@gmail.com', '9876500023', 3, 23),
('Shreya Roy', 'shreya24@gmail.com', '9876500024', 4, 24),
('Tarun Singh', 'tarun25@gmail.com', '9876500025', 1, 25),
('Ishita Gupta', 'ishita26@gmail.com', '9876500026', 2, 26),
('Varun Reddy', 'varun27@gmail.com', '9876500027', 3, 27),
('Nandini Sharma', 'nandini28@gmail.com', '9876500028', 4, 28),
('Abhishek Yadav', 'abhishek29@gmail.com', '9876500029', 1, 29),
('Keerthi Nair', 'keerthi30@gmail.com', '9876500030', 2, 30),

('Siddharth Rao', 'siddharth31@gmail.com', '9876500031', 3, 31),
('Lavanya Reddy', 'lavanya32@gmail.com', '9876500032', 4, 32),
('Akash Patel', 'akash33@gmail.com', '9876500033', 1, 33),
('Madhavi Devi', 'madhavi34@gmail.com', '9876500034', 2, 34),
('Yash Kumar', 'yash35@gmail.com', '9876500035', 3, 35),
('Swathi Rani', 'swathi36@gmail.com', '9876500036', 4, 36),
('Praveen Kumar', 'praveen37@gmail.com', '9876500037', 1, 37),
('Nikitha Rao', 'nikitha38@gmail.com', '9876500038', 2, 38),
('Gokul Krishna', 'gokul39@gmail.com', '9876500039', 3, 39),
('Sravani Devi', 'sravani40@gmail.com', '9876500040', 4, 40),

('Ajay Kumar', 'ajay41@gmail.com', '9876500041', 1, 41),
('Reshma Begum', 'reshma42@gmail.com', '9876500042', 2, 42),
('Karthik Reddy', 'karthik43@gmail.com', '9876500043', 3, 43),
('Sushmita Das', 'sushmita44@gmail.com', '9876500044', 4, 44),
('Venu Gopal', 'venu45@gmail.com', '9876500045', 1, 45),
('Harini Rao', 'harini46@gmail.com', '9876500046', 2, 46),
('Sai Teja', 'saiteja47@gmail.com', '9876500047', 3, 47),
('Monika Sharma', 'monika48@gmail.com', '9876500048', 4, 48),
('Rajesh Verma', 'rajesh49@gmail.com', '9876500049', 1, 49),
('Tejaswini Reddy', 'tejaswini50@gmail.com', '9876500050', 2, 50);
-- 3. Student_Cards
CREATE TABLE Student_Cards (
    card_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT UNIQUE,
    issue_date DATE,
    expiry_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);
INSERT INTO Student_Cards (student_id, issue_date, expiry_date) VALUES
(1, '2024-01-10', '2028-01-09'),
(2, '2024-01-11', '2028-01-10'),
(3, '2024-01-12', '2028-01-11'),
(4, '2024-01-13', '2028-01-12'),
(5, '2024-01-14', '2028-01-13'),
(6, '2024-01-15', '2028-01-14'),
(7, '2024-01-16', '2028-01-15'),
(8, '2024-01-17', '2028-01-16'),
(9, '2024-01-18', '2028-01-17'),
(10, '2024-01-19', '2028-01-18'),

(11, '2024-01-20', '2028-01-19'),
(12, '2024-01-21', '2028-01-20'),
(13, '2024-01-22', '2028-01-21'),
(14, '2024-01-23', '2028-01-22'),
(15, '2024-01-24', '2028-01-23'),
(16, '2024-01-25', '2028-01-24'),
(17, '2024-01-26', '2028-01-25'),
(18, '2024-01-27', '2028-01-26'),
(19, '2024-01-28', '2028-01-27'),
(20, '2024-01-29', '2028-01-28'),

(21, '2024-01-30', '2028-01-29'),
(22, '2024-01-31', '2028-01-30'),
(23, '2024-02-01', '2028-01-31'),
(24, '2024-02-02', '2028-02-01'),
(25, '2024-02-03', '2028-02-02'),
(26, '2024-02-04', '2028-02-03'),
(27, '2024-02-05', '2028-02-04'),
(28, '2024-02-06', '2028-02-05'),
(29, '2024-02-07', '2028-02-06'),
(30, '2024-02-08', '2028-02-07'),

(31, '2024-02-09', '2028-02-08'),
(32, '2024-02-10', '2028-02-09'),
(33, '2024-02-11', '2028-02-10'),
(34, '2024-02-12', '2028-02-11'),
(35, '2024-02-13', '2028-02-12'),
(36, '2024-02-14', '2028-02-13'),
(37, '2024-02-15', '2028-02-14'),
(38, '2024-02-16', '2028-02-15'),
(39, '2024-02-17', '2028-02-16'),
(40, '2024-02-18', '2028-02-17'),

(41, '2024-02-19', '2028-02-18'),
(42, '2024-02-20', '2028-02-19'),
(43, '2024-02-21', '2028-02-20'),
(44, '2024-02-22', '2028-02-21'),
(45, '2024-02-23', '2028-02-22'),
(46, '2024-02-24', '2028-02-23'),
(47, '2024-02-25', '2028-02-24'),
(48, '2024-02-26', '2028-02-25'),
(49, '2024-02-27', '2028-02-26'),
(50, '2024-02-28', '2028-02-27');
-- 4. Librarians
CREATE TABLE Librarians (
    librarian_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    designation VARCHAR(50)
);
INSERT INTO Librarians (name, email, phone, designation) VALUES
('Ramesh Kumar', 'ramesh.kumar@library.com', '9876501001', 'Chief Librarian'),
('Suresh Reddy', 'suresh.reddy@library.com', '9876501002', 'Assistant Librarian'),
('Lakshmi Devi', 'lakshmi.devi@library.com', '9876501003', 'Senior Librarian'),
('Anil Sharma', 'anil.sharma@library.com', '9876501004', 'Assistant Librarian'),
('Priya Nair', 'priya.nair@library.com', '9876501005', 'Library Assistant'),
('Kiran Kumar', 'kiran.kumar@library.com', '9876501006', 'Senior Librarian'),
('Swathi Reddy', 'swathi.reddy@library.com', '9876501007', 'Library Assistant'),
('Rajesh Verma', 'rajesh.verma@library.com', '9876501008', 'Assistant Librarian'),
('Meena Patel', 'meena.patel@library.com', '9876501009', 'Library Assistant'),
('Vijay Rao', 'vijay.rao@library.com', '9876501010', 'Chief Librarian');

-- 5. Publishers
CREATE TABLE Publishers (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    publisher_name VARCHAR(150) NOT NULL,
    address VARCHAR(255),
    contact VARCHAR(20)
);
INSERT INTO Publishers (publisher_name, address, contact) VALUES
('Pearson Education', 'New Delhi, India', '9000000001'),
('McGraw Hill', 'Mumbai, India', '9000000002'),
('Oxford University Press', 'Chennai, India', '9000000003'),
('Cambridge University Press', 'Bangalore, India', '9000000004'),
('Springer Nature', 'Hyderabad, India', '9000000005'),
('Wiley India', 'Pune, India', '9000000006'),
('S. Chand Publishing', 'New Delhi, India', '9000000007'),
('Cengage Learning', 'Mumbai, India', '9000000008'),
('Elsevier', 'Chennai, India', '9000000009'),
('Taylor & Francis', 'Bangalore, India', '9000000010'),
('BPB Publications', 'Noida, India', '9000000011'),
('Arihant Publications', 'Meerut, India', '9000000012'),
('Rupa Publications', 'New Delhi, India', '9000000013'),
('Jaico Publishing', 'Mumbai, India', '9000000014'),
('Penguin Random House', 'Gurgaon, India', '9000000015'),
('HarperCollins India', 'Noida, India', '9000000016'),
('Scholastic India', 'New Delhi, India', '9000000017'),
('Orient Blackswan', 'Hyderabad, India', '9000000018'),
('Macmillan Education', 'Chennai, India', '9000000019'),
('PHI Learning', 'New Delhi, India', '9000000020'),
('Dreamtech Press', 'Delhi, India', '9000000021'),
('Firewall Media', 'Mumbai, India', '9000000022'),
('Infinity Science Press', 'Pune, India', '9000000023'),
('Packt Publishing', 'Birmingham, UK', '9000000024'),
('O''Reilly Media', 'California, USA', '9000000025'),
('Apress', 'New York, USA', '9000000026'),
('Manning Publications', 'New York, USA', '9000000027'),
('MIT Press', 'Massachusetts, USA', '9000000028'),
('Prentice Hall', 'New Jersey, USA', '9000000029'),
('CRC Press', 'Florida, USA', '9000000030'),
('Academic Press', 'London, UK', '9000000031'),
('Blackwell Publishing', 'Oxford, UK', '9000000032'),
('Sage Publications', 'New Delhi, India', '9000000033'),
('New Age International', 'Delhi, India', '9000000034'),
('Narosa Publishing', 'New Delhi, India', '9000000035'),
('Universities Press', 'Hyderabad, India', '9000000036'),
('Khanna Publishers', 'Delhi, India', '9000000037'),
('CBS Publishers', 'New Delhi, India', '9000000038'),
('Vikas Publishing', 'Noida, India', '9000000039'),
('Laxmi Publications', 'New Delhi, India', '9000000040'),
('Technical Publications', 'Pune, India', '9000000041'),
('Charotar Publishing House', 'Anand, India', '9000000042'),
('Nirali Prakashan', 'Pune, India', '9000000043'),
('Himalaya Publishing House', 'Mumbai, India', '9000000044'),
('Bloomsbury India', 'New Delhi, India', '9000000045'),
('Westland Publications', 'Chennai, India', '9000000046'),
('Pan Macmillan India', 'New Delhi, India', '9000000047'),
('Juggernaut Books', 'New Delhi, India', '9000000048'),
('Notion Press', 'Chennai, India', '9000000049'),
('Blue Rose Publishers', 'Delhi, India', '9000000050'),
('Partridge India', 'Gurgaon, India', '9000000051'),
('Leadstart Publishing', 'Mumbai, India', '9000000052'),
('Fingerprint Publishing', 'New Delhi, India', '9000000053'),
('Om Books International', 'Noida, India', '9000000054'),
('Educreation Publishing', 'Delhi, India', '9000000055');
-- 6. Categories
CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);
INSERT INTO Categories (category_name) VALUES
('Computer Science'),
('Programming'),
('Database Systems'),
('Artificial Intelligence'),
('Machine Learning'),
('Data Science'),
('Cyber Security'),
('Networking'),
('Operating Systems'),
('Software Engineering'),
('Web Development'),
('Mobile App Development'),
('Cloud Computing'),
('Internet of Things'),
('Blockchain'),
('Mathematics'),
('Statistics'),
('Physics'),
('Chemistry'),
('Biology'),
('Environmental Science'),
('Electronics'),
('Electrical Engineering'),
('Mechanical Engineering'),
('Civil Engineering'),
('Chemical Engineering'),
('Biotechnology'),
('Agriculture'),
('Medicine'),
('Pharmacy'),
('Nursing'),
('Business Management'),
('Accounting'),
('Finance'),
('Economics'),
('Marketing'),
('Human Resource Management'),
('Law'),
('Political Science'),
('History'),
('Geography'),
('Psychology'),
('Sociology'),
('Philosophy'),
('Education'),
('English Literature'),
('Journalism'),
('Mass Communication'),
('Tourism Management'),
('General Knowledge');
-- 7. Authors
CREATE TABLE Authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL
);
INSERT INTO Authors (author_name) VALUES
('Robert C. Martin'),
('Martin Fowler'),
('Eric Evans'),
('Kent Beck'),
('Bjarne Stroustrup'),
('Herbert Schildt'),
('Yashavant Kanetkar'),
('Dennis Ritchie'),
('Brian Kernighan'),
('James Gosling'),
('Joshua Bloch'),
('Kathy Sierra'),
('Bert Bates'),
('Andrew S. Tanenbaum'),
('Abraham Silberschatz'),
('Henry F. Korth'),
('Raghu Ramakrishnan'),
('Ian Sommerville'),
('Roger S. Pressman'),
('Thomas H. Cormen'),
('Charles E. Leiserson'),
('Ronald L. Rivest'),
('Clifford Stein'),
('Stuart Russell'),
('Peter Norvig'),
('Ethem Alpaydin'),
('Trevor Hastie'),
('Gareth James'),
('Joel Grus'),
('Aurélien Géron'),
('David J. Griffiths'),
('Stephen Hawking'),
('Richard P. Feynman'),
('Paul A. Tipler'),
('Raymond A. Serway'),
('Peter Atkins'),
('John McMurry'),
('Neil A. Campbell'),
('Jane B. Reece'),
('Michael Porter'),
('Philip Kotler'),
('Gary Armstrong'),
('N. Gregory Mankiw'),
('Paul Samuelson'),
('Stephen P. Robbins'),
('Harold Koontz'),
('R.S. Aggarwal'),
('Chetan Bhagat'),
('Robin Sharma'),
('Sudha Murty');

-- 8. Books
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    publication_year INT,
    category_id INT,
    publisher_id INT,
    author_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id),
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);
INSERT INTO Books
(title, isbn, publication_year, category_id, publisher_id, author_id)
VALUES
('Clean Code','9780132350884',2008,12,1,1),
('Clean Architecture','9780134494166',2017,12,1,1),
('Refactoring','9780201485677',1999,12,2,2),
('Patterns of Enterprise Application Architecture','9780321127426',2002,12,2,2),
('Domain-Driven Design','9780321125217',2003,12,3,3),
('Test Driven Development','9780321146533',2003,12,4,4),
('The C++ Programming Language','9780321563842',2013,1,4,5),
('C++ Primer','9780321714114',2012,1,5,5),
('Java The Complete Reference','9781260440232',2019,1,2,6),
('Let Us C','9788183331630',2017,1,7,7),

('The C Programming Language','9780131103627',1988,1,8,8),
('UNIX Programming Environment','9780139376818',1984,1,8,9),
('Effective Java','9780134685991',2018,1,1,11),
('Head First Java','9780596009205',2005,1,25,12),
('Head First Java 2nd Edition','9788173666025',2007,1,17,13),
('Computer Networks','9780132126953',2010,9,4,14),
('Modern Operating Systems','9780133591620',2014,11,4,14),
('Operating System Concepts','9781118063330',2018,11,6,15),
('Database System Concepts','9780073523323',2019,2,2,16),
('Database Management Systems','9780072465631',2002,2,9,17),

('Software Engineering','9780137035151',2010,12,4,18),
('Software Engineering Practitioner''s Approach','9780078022128',2014,12,2,19),
('Introduction to Algorithms','9780262033848',2009,13,28,20),
('Algorithms Unlocked','9780262518802',2013,13,28,20),
('Artificial Intelligence: A Modern Approach','9780136042594',2021,5,4,24),
('Machine Learning','9780262012430',2012,6,28,26),
('Hands-On Machine Learning','9781492032649',2019,6,25,30),
('Data Science from Scratch','9781492041139',2019,7,25,29),
('An Introduction to Statistical Learning','9781071614174',2021,16,30,28),
('Deep Learning Fundamentals','9789355510001',2022,6,41,30),

('Introduction to Electrodynamics','9781108420419',2017,18,4,31),
('A Brief History of Time','9780553380163',1998,18,15,32),
('Six Easy Pieces','9780465025275',2011,18,15,33),
('Physics for Scientists and Engineers','9781464185243',2017,18,31,35),
('Modern Physics','9781319104191',2018,18,31,34),
('Physical Chemistry','9780198814740',2018,19,3,36),
('Organic Chemistry','9781305080485',2016,19,30,37),
('Campbell Biology','9780134093413',2016,20,4,38),
('Biology Concepts and Connections','9780134296012',2017,20,1,39),
('Principles of Environmental Science','9780073524207',2015,21,2,39),

('Competitive Strategy','9780684841485',1998,26,15,40),
('Marketing Management','9789352866125',2018,25,1,41),
('Principles of Marketing','9789352866293',2018,25,1,42),
('Principles of Economics','9789353067187',2020,24,1,43),
('Economics','9780078021770',2015,24,2,44),
('Organizational Behavior','9789352864275',2019,26,1,45),
('Essentials of Management','9781259005107',2016,26,2,46),
('Quantitative Aptitude','9789351765108',2020,15,12,47),
('The 3 Mistakes of My Life','9788129135513',2018,36,13,48),
('The Monk Who Sold His Ferrari','9788179921623',2015,44,14,49),

('Wise and Otherwise','9780143442226',2019,36,15,50),
('The Great Indian Novel','9780140120493',1989,36,15,48),
('Data Analytics Using Python','9789389898908',2021,7,41,29),
('Cyber Security Essentials','9789390684217',2022,8,37,27),
('Cloud Computing Concepts','9789389347017',2021,10,41,18);

-- 9. Book_Copies
CREATE TABLE Book_Copies (
    copy_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    accession_no VARCHAR(50) UNIQUE,
    status ENUM('Available','Issued','Reserved','Lost') DEFAULT 'Available',
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);
INSERT INTO Book_Copies (book_id, accession_no, status) VALUES
(1,'ACC0001','Available'),
(1,'ACC0002','Issued'),
(2,'ACC0003','Available'),
(2,'ACC0004','Available'),
(3,'ACC0005','Issued'),
(3,'ACC0006','Available'),
(4,'ACC0007','Reserved'),
(4,'ACC0008','Available'),
(5,'ACC0009','Available'),
(5,'ACC0010','Issued'),
(6,'ACC0011','Available'),
(6,'ACC0012','Available'),
(7,'ACC0013','Issued'),
(7,'ACC0014','Available'),
(8,'ACC0015','Available'),
(8,'ACC0016','Reserved'),
(9,'ACC0017','Available'),
(9,'ACC0018','Available'),
(10,'ACC0019','Issued'),
(10,'ACC0020','Available'),
(11,'ACC0021','Available'),
(11,'ACC0022','Available'),
(12,'ACC0023','Reserved'),
(12,'ACC0024','Available'),
(13,'ACC0025','Issued'),
(13,'ACC0026','Available'),
(14,'ACC0027','Available'),
(14,'ACC0028','Available'),
(15,'ACC0029','Lost'),
(15,'ACC0030','Available'),
(16,'ACC0031','Available'),
(16,'ACC0032','Issued'),
(17,'ACC0033','Available'),
(17,'ACC0034','Available'),
(18,'ACC0035','Reserved'),
(18,'ACC0036','Available'),
(19,'ACC0037','Available'),
(19,'ACC0038','Issued'),
(20,'ACC0039','Available'),
(20,'ACC0040','Available'),
(21,'ACC0041','Issued'),
(21,'ACC0042','Available'),
(22,'ACC0043','Available'),
(22,'ACC0044','Reserved'),
(23,'ACC0045','Available'),
(23,'ACC0046','Available'),
(24,'ACC0047','Issued'),
(24,'ACC0048','Available'),
(25,'ACC0049','Available'),
(25,'ACC0050','Available'),
(26,'ACC0051','Issued'),
(26,'ACC0052','Available'),
(27,'ACC0053','Reserved'),
(27,'ACC0054','Available'),
(28,'ACC0055','Available'),
(28,'ACC0056','Issued'),
(29,'ACC0057','Available'),
(29,'ACC0058','Available'),
(30,'ACC0059','Lost'),
(30,'ACC0060','Available'),

(31,'ACC0061','Available'),
(31,'ACC0062','Issued'),
(32,'ACC0063','Available'),
(32,'ACC0064','Reserved'),
(33,'ACC0065','Available'),
(33,'ACC0066','Available'),
(34,'ACC0067','Issued'),
(34,'ACC0068','Available'),
(35,'ACC0069','Available'),
(35,'ACC0070','Available'),
(36,'ACC0071','Reserved'),
(36,'ACC0072','Available'),
(37,'ACC0073','Issued'),
(37,'ACC0074','Available'),
(38,'ACC0075','Available'),
(38,'ACC0076','Available'),
(39,'ACC0077','Issued'),
(39,'ACC0078','Reserved'),
(40,'ACC0079','Available'),
(40,'ACC0080','Available'),
(41,'ACC0081','Issued'),
(41,'ACC0082','Available'),
(42,'ACC0083','Available'),
(42,'ACC0084','Reserved'),
(43,'ACC0085','Available'),
(43,'ACC0086','Issued'),
(44,'ACC0087','Available'),
(44,'ACC0088','Available'),
(45,'ACC0089','Lost'),
(45,'ACC0090','Available'),
(46,'ACC0091','Available'),
(46,'ACC0092','Issued'),
(47,'ACC0093','Reserved'),
(47,'ACC0094','Available'),
(48,'ACC0095','Available'),
(48,'ACC0096','Issued'),
(49,'ACC0097','Available'),
(49,'ACC0098','Available'),
(50,'ACC0099','Reserved'),
(50,'ACC0100','Available'),
(51,'ACC0101','Available'),
(51,'ACC0102','Issued'),
(52,'ACC0103','Available'),
(52,'ACC0104','Available'),
(53,'ACC0105','Reserved'),
(53,'ACC0106','Available'),
(54,'ACC0107','Issued'),
(54,'ACC0108','Available'),
(55,'ACC0109','Available'),
(55,'ACC0110','Available');

-- 10. Book_Issues
CREATE TABLE Book_Issues (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    copy_id INT,
    student_id INT,
    librarian_id INT,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    FOREIGN KEY (copy_id) REFERENCES Book_Copies(copy_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (librarian_id) REFERENCES Librarians(librarian_id)
);
INSERT INTO Book_Issues
(copy_id, student_id, librarian_id, issue_date, due_date)
VALUES
(2,1,1,'2025-01-05','2025-01-19'),
(5,2,2,'2025-01-06','2025-01-20'),
(10,3,3,'2025-01-07','2025-01-21'),
(13,4,4,'2025-01-08','2025-01-22'),
(19,5,5,'2025-01-09','2025-01-23'),
(25,6,6,'2025-01-10','2025-01-24'),
(32,7,7,'2025-01-11','2025-01-25'),
(38,8,8,'2025-01-12','2025-01-26'),
(41,9,9,'2025-01-13','2025-01-27'),
(47,10,10,'2025-01-14','2025-01-28'),

(51,11,1,'2025-02-01','2025-02-15'),
(56,12,2,'2025-02-02','2025-02-16'),
(62,13,3,'2025-02-03','2025-02-17'),
(67,14,4,'2025-02-04','2025-02-18'),
(73,15,5,'2025-02-05','2025-02-19'),
(77,16,6,'2025-02-06','2025-02-20'),
(81,17,7,'2025-02-07','2025-02-21'),
(86,18,8,'2025-02-08','2025-02-22'),
(92,19,9,'2025-02-09','2025-02-23'),
(96,20,10,'2025-02-10','2025-02-24'),

(102,21,1,'2025-03-01','2025-03-15'),
(107,22,2,'2025-03-02','2025-03-16'),
(4,23,3,'2025-03-03','2025-03-17'),
(8,24,4,'2025-03-04','2025-03-18'),
(14,25,5,'2025-03-05','2025-03-19'),
(18,26,6,'2025-03-06','2025-03-20'),
(22,27,7,'2025-03-07','2025-03-21'),
(28,28,8,'2025-03-08','2025-03-22'),
(34,29,9,'2025-03-09','2025-03-23'),
(40,30,10,'2025-03-10','2025-03-24'),

(44,31,1,'2025-04-01','2025-04-15'),
(48,32,2,'2025-04-02','2025-04-16'),
(52,33,3,'2025-04-03','2025-04-17'),
(58,34,4,'2025-04-04','2025-04-18'),
(64,35,5,'2025-04-05','2025-04-19'),
(70,36,6,'2025-04-06','2025-04-20'),
(74,37,7,'2025-04-07','2025-04-21'),
(80,38,8,'2025-04-08','2025-04-22'),
(84,39,9,'2025-04-09','2025-04-23'),
(88,40,10,'2025-04-10','2025-04-24'),

(94,41,1,'2025-05-01','2025-05-15'),
(98,42,2,'2025-05-02','2025-05-16'),
(104,43,3,'2025-05-03','2025-05-17'),
(108,44,4,'2025-05-04','2025-05-18'),
(6,45,5,'2025-05-05','2025-05-19'),
(12,46,6,'2025-05-06','2025-05-20'),
(16,47,7,'2025-05-07','2025-05-21'),
(24,48,8,'2025-05-08','2025-05-22'),
(30,49,9,'2025-05-09','2025-05-23'),
(36,50,10,'2025-05-10','2025-05-24');

-- 11. Returns
CREATE TABLE Returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    issue_id INT UNIQUE,
    return_date DATE NOT NULL,
    FOREIGN KEY (issue_id) REFERENCES Book_Issues(issue_id)
);
INSERT INTO Returns (issue_id, return_date) VALUES
(1,'2025-01-18'),
(2,'2025-01-19'),
(3,'2025-01-25'),
(4,'2025-01-21'),
(5,'2025-01-24'),
(6,'2025-01-23'),
(7,'2025-01-26'),
(8,'2025-01-27'),
(9,'2025-01-25'),
(10,'2025-01-30'),

(11,'2025-02-14'),
(12,'2025-02-18'),
(13,'2025-02-16'),
(14,'2025-02-20'),
(15,'2025-02-18'),
(16,'2025-02-25'),
(17,'2025-02-20'),
(18,'2025-02-21'),
(19,'2025-02-24'),
(20,'2025-02-26'),

(21,'2025-03-14'),
(22,'2025-03-15'),
(23,'2025-03-20'),
(24,'2025-03-17'),
(25,'2025-03-18'),
(26,'2025-03-25'),
(27,'2025-03-20'),
(28,'2025-03-21'),
(29,'2025-03-24'),
(30,'2025-03-22'),

(31,'2025-04-14'),
(32,'2025-04-17'),
(33,'2025-04-15'),
(34,'2025-04-16'),
(35,'2025-04-20'),
(36,'2025-04-18'),
(37,'2025-04-19'),
(38,'2025-04-23'),
(39,'2025-04-21'),
(40,'2025-04-22');
-- 12. Fines
CREATE TABLE Fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    issue_id INT UNIQUE,
    amount DECIMAL(10,2),
    paid_status ENUM('Paid','Unpaid') DEFAULT 'Unpaid',
    FOREIGN KEY (issue_id) REFERENCES Book_Issues(issue_id)
);
INSERT INTO Fines (issue_id, amount, paid_status) VALUES
(3, 20.00, 'Paid'),
(5, 10.00, 'Paid'),
(8, 15.00, 'Unpaid'),
(10, 30.00, 'Paid'),
(12, 25.00, 'Unpaid'),
(16, 35.00, 'Paid'),
(18, 10.00, 'Unpaid'),
(20, 20.00, 'Paid'),
(23, 15.00, 'Unpaid'),
(26, 40.00, 'Paid'),
(30, 25.00, 'Unpaid'),
(34, 10.00, 'Paid'),
(38, 20.00, 'Unpaid'),
(40, 15.00, 'Paid'),
(41, 50.00, 'Unpaid'),
(42, 45.00, 'Unpaid'),
(45, 60.00, 'Unpaid'),
(47, 35.00, 'Unpaid'),
(49, 55.00, 'Unpaid'),
(50, 70.00, 'Unpaid');

-- 13. Reservations
CREATE TABLE Reservations (
    reservation_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    student_id INT,
    reservation_date DATE,
    status ENUM('Pending','Approved','Cancelled') DEFAULT 'Pending',
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);
INSERT INTO Reservations (book_id, student_id, reservation_date, status) VALUES
(1, 5, '2025-06-01', 'Pending'),
(2, 8, '2025-06-02', 'Approved'),
(3, 12, '2025-06-03', 'Pending'),
(4, 15, '2025-06-04', 'Cancelled'),
(5, 20, '2025-06-05', 'Approved'),
(6, 25, '2025-06-06', 'Pending'),
(7, 30, '2025-06-07', 'Approved'),
(8, 35, '2025-06-08', 'Cancelled'),
(9, 40, '2025-06-09', 'Pending'),
(10, 45, '2025-06-10', 'Approved'),
(11, 50, '2025-06-11', 'Pending'),
(12, 1, '2025-06-12', 'Approved'),
(13, 2, '2025-06-13', 'Pending'),
(14, 3, '2025-06-14', 'Cancelled'),
(15, 4, '2025-06-15', 'Approved'),
(16, 6, '2025-06-16', 'Pending'),
(17, 7, '2025-06-17', 'Approved'),
(18, 9, '2025-06-18', 'Pending'),
(19, 10, '2025-06-19', 'Cancelled'),
(20, 11, '2025-06-20', 'Approved'),
(21, 13, '2025-06-21', 'Pending'),
(22, 14, '2025-06-22', 'Approved'),
(23, 16, '2025-06-23', 'Cancelled'),
(24, 17, '2025-06-24', 'Pending'),
(25, 18, '2025-06-25', 'Approved'),
(26, 19, '2025-06-26', 'Pending'),
(27, 21, '2025-06-27', 'Approved'),
(28, 22, '2025-06-28', 'Cancelled'),
(29, 23, '2025-06-29', 'Pending'),
(30, 24, '2025-06-30', 'Approved');
-- 14. Shelves
CREATE TABLE Shelves (
    shelf_id INT PRIMARY KEY AUTO_INCREMENT,
    shelf_number VARCHAR(20) NOT NULL,
    section VARCHAR(50)
);
INSERT INTO Shelves (shelf_number, section) VALUES
('A-01', 'Programming'),
('A-02', 'Programming'),
('A-03', 'Database'),
('A-04', 'Database'),
('A-05', 'Artificial Intelligence'),
('A-06', 'Machine Learning'),
('A-07', 'Data Science'),
('A-08', 'Cyber Security'),
('A-09', 'Networking'),
('A-10', 'Cloud Computing'),

('B-01', 'Operating Systems'),
('B-02', 'Software Engineering'),
('B-03', 'Algorithms'),
('B-04', 'Computer Architecture'),
('B-05', 'Mathematics'),
('B-06', 'Statistics'),
('B-07', 'Physics'),
('B-08', 'Chemistry'),
('B-09', 'Biology'),
('B-10', 'Environmental Studies'),

('C-01', 'Business'),
('C-02', 'Accounting'),
('C-03', 'Finance'),
('C-04', 'Economics'),
('C-05', 'Marketing'),
('C-06', 'Management'),
('C-07', 'Entrepreneurship'),
('C-08', 'Law'),
('C-09', 'Political Science'),
('C-10', 'History'),

('D-01', 'Geography'),
('D-02', 'Psychology'),
('D-03', 'Sociology'),
('D-04', 'Philosophy'),
('D-05', 'Education'),
('D-06', 'English Literature'),
('D-07', 'World Literature'),
('D-08', 'Journalism'),
('D-09', 'Mass Communication'),
('D-10', 'General Knowledge');

-- 15. Book_Locations
CREATE TABLE Book_Locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    copy_id INT UNIQUE,
    shelf_id INT,
    FOREIGN KEY (copy_id) REFERENCES Book_Copies(copy_id),
    FOREIGN KEY (shelf_id) REFERENCES Shelves(shelf_id)
); 
INSERT INTO Book_Locations (copy_id, shelf_id) VALUES
(1,1),(2,1),(3,2),(4,2),(5,3),(6,3),(7,4),(8,4),(9,5),(10,5),
(11,6),(12,6),(13,7),(14,7),(15,8),(16,8),(17,9),(18,9),(19,10),(20,10),
(21,11),(22,11),(23,12),(24,12),(25,13),(26,13),(27,14),(28,14),(29,15),(30,15),
(31,16),(32,16),(33,17),(34,17),(35,18),(36,18),(37,19),(38,19),(39,20),(40,20),
(41,21),(42,21),(43,22),(44,22),(45,23),(46,23),(47,24),(48,24),(49,25),(50,25),
(51,26),(52,26),(53,27),(54,27),(55,28),(56,28),(57,29),(58,29),(59,30),(60,30),
(61,31),(62,31),(63,32),(64,32),(65,33),(66,33),(67,34),(68,34),(69,35),(70,35),
(71,36),(72,36),(73,37),(74,37),(75,38),(76,38),(77,39),(78,39),(79,40),(80,40),
(81,1),(82,2),(83,3),(84,4),(85,5),(86,6),(87,7),(88,8),(89,9),(90,10),
(91,11),(92,12),(93,13),(94,14),(95,15),(96,16),(97,17),(98,18),(99,19),(100,20),
(101,21),(102,22),(103,23),(104,24),(105,25),(106,26),(107,27),(108,28),(109,29),(110,30);

-- ===========================
-- LIBRARY MANAGEMENT SYSTEM
-- 65 SQL QUERIES
-- ===========================

-- 1. Display All Students
SELECT * FROM Students;

-- 2. Students with Department Names
SELECT s.student_id, s.name, d.department_name
FROM Students s
JOIN Departments d ON s.department_id = d.department_id;

-- 3. Total Students
SELECT COUNT(*) AS total_students
FROM Students;

-- 4. Students in a Particular Department
SELECT *
FROM Students
WHERE department_id = 1;

-- 5. Students Without Library Cards
SELECT s.*
FROM Students s
LEFT JOIN Student_Cards sc
ON s.student_id = sc.student_id
WHERE sc.card_id IS NULL;

-- 6. Display All Books
SELECT * FROM Books;

-- 7. Books with Author Names
SELECT b.book_id, b.title, a.author_name
FROM Books b
JOIN Authors a ON b.author_id = a.author_id;

-- 8. Books with Category Names
SELECT b.book_id, b.title, c.category_name
FROM Books b
JOIN Categories c ON b.category_id = c.category_id;

-- 9. Books with Publisher Names
SELECT b.book_id, b.title, p.publisher_name
FROM Books b
JOIN Publishers p ON b.publisher_id = p.publisher_id;

-- 10. Books Published After 2015
SELECT *
FROM Books
WHERE publication_year > 2015;

-- 11. Available Books
SELECT *
FROM Book_Copies
WHERE status = 'Available';

-- 12. Issued Books
SELECT *
FROM Book_Copies
WHERE status = 'Issued';

-- 13. Reserved Books
SELECT *
FROM Book_Copies
WHERE status = 'Reserved';

-- 14. Lost Books
SELECT *
FROM Book_Copies
WHERE status = 'Lost';

-- 15. Count Available Copies Per Book
SELECT book_id, COUNT(*) AS available_copies
FROM Book_Copies
WHERE status = 'Available'
GROUP BY book_id;

-- 16. All Issued Books
SELECT * FROM Book_Issues;

-- 17. Books Issued by a Student
SELECT *
FROM Book_Issues
WHERE student_id = 1;

-- 18. Issue Details with Student Name
SELECT bi.issue_id,
       s.name,
       bi.issue_date,
       bi.due_date
FROM Book_Issues bi
JOIN Students s
ON bi.student_id = s.student_id;

-- 19. Monthly Issue Statistics
SELECT MONTH(issue_date) AS month,
       COUNT(*) AS total_issues
FROM Book_Issues
GROUP BY MONTH(issue_date);

-- 20. Total Books Issued
SELECT COUNT(*) AS total_books_issued
FROM Book_Issues;

-- 21. Returned Books
SELECT * FROM Returns;

-- 22. Books Not Yet Returned
SELECT *
FROM Book_Issues
WHERE issue_id NOT IN
(
    SELECT issue_id
    FROM Returns
);

-- 23. Return Details with Student Name
SELECT r.return_id,
       s.name,
       r.return_date
FROM Returns r
JOIN Book_Issues bi
ON r.issue_id = bi.issue_id
JOIN Students s
ON bi.student_id = s.student_id;

-- 24. All Fines
SELECT * FROM Fines;

-- 25. Unpaid Fines
SELECT *
FROM Fines
WHERE paid_status = 'Unpaid';

-- 26. Total Fine Amount
SELECT SUM(amount) AS total_fine_amount
FROM Fines;

-- 27. Highest Fine
SELECT MAX(amount) AS highest_fine
FROM Fines;

-- 28. Students with Fines
SELECT s.student_id,
       s.name,
       f.amount,
       f.paid_status
FROM Fines f
JOIN Book_Issues bi
ON f.issue_id = bi.issue_id
JOIN Students s
ON bi.student_id = s.student_id;

-- 29. All Reservations
SELECT * FROM Reservations;

-- 30. Pending Reservations
SELECT *
FROM Reservations
WHERE status = 'Pending';

-- 31. Reservation Details with Student Names
SELECT r.reservation_id,
       s.name,
       r.status,
       r.reservation_date
FROM Reservations r
JOIN Students s
ON r.student_id = s.student_id;

-- 32. Most Borrowed Books
SELECT b.book_id,
       b.title,
       COUNT(*) AS borrow_count
FROM Books b
JOIN Book_Copies bc
ON b.book_id = bc.book_id
JOIN Book_Issues bi
ON bc.copy_id = bi.copy_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC;

-- 33. Top 10 Readers
SELECT s.student_id,
       s.name,
       COUNT(*) AS books_borrowed
FROM Students s
JOIN Book_Issues bi
ON s.student_id = bi.student_id
GROUP BY s.student_id, s.name
ORDER BY books_borrowed DESC
LIMIT 10;

-- 34. Students with Overdue Books
SELECT s.student_id,
       s.name,
       bi.issue_id,
       bi.due_date
FROM Students s
JOIN Book_Issues bi
ON s.student_id = bi.student_id
LEFT JOIN Returns r
ON bi.issue_id = r.issue_id
WHERE r.issue_id IS NULL
AND bi.due_date < CURDATE();

-- 35. Books by Category Count
SELECT c.category_name,
       COUNT(b.book_id) AS total_books
FROM Categories c
LEFT JOIN Books b
ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_books DESC;

-- 36. Total Books
SELECT COUNT(*) AS Total_Books
FROM Books;

-- 37. Total Authors
SELECT COUNT(*) AS Total_Authors
FROM Authors;

-- 38. Total Publishers
SELECT COUNT(*) AS Total_Publishers
FROM Publishers;

-- 39. Total Categories
SELECT COUNT(*) AS Total_Categories
FROM Categories;

-- 40. Total Book Copies
SELECT COUNT(*) AS Total_Copies
FROM Book_Copies;

-- 41. Number of Books in Each Category
SELECT c.category_name, COUNT(b.book_id) AS Total_Books
FROM Categories c
LEFT JOIN Books b
ON c.category_id = b.category_id
GROUP BY c.category_name;

-- 42. Number of Books by Each Author
SELECT a.author_name, COUNT(b.book_id) AS Total_Books
FROM Authors a
LEFT JOIN Books b
ON a.author_id = b.author_id
GROUP BY a.author_name;

-- 43. Number of Books by Publisher
SELECT p.publisher_name, COUNT(b.book_id) AS Total_Books
FROM Publishers p
LEFT JOIN Books b
ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_name;

-- 44. List Students with Library Card Details
SELECT s.name, sc.card_id, sc.issue_date, sc.expiry_date
FROM Students s
JOIN Student_Cards sc
ON s.student_id = sc.student_id;

-- 45. Expired Library Cards
SELECT *
FROM Student_Cards
WHERE expiry_date < CURDATE();

-- 46. Books Published Before 2010
SELECT *
FROM Books
WHERE publication_year < 2010;

-- 47. Latest Published Books
SELECT *
FROM Books
ORDER BY publication_year DESC
LIMIT 10;

-- 48. Oldest Published Books
SELECT *
FROM Books
ORDER BY publication_year ASC
LIMIT 10;

-- 49. Books Issued by Each Librarian
SELECT l.name, COUNT(*) AS Total_Issues
FROM Librarians l
JOIN Book_Issues bi
ON l.librarian_id = bi.librarian_id
GROUP BY l.librarian_id;

-- 50. Most Active Librarian
SELECT l.name, COUNT(*) AS Total_Issues
FROM Librarians l
JOIN Book_Issues bi
ON l.librarian_id = bi.librarian_id
GROUP BY l.librarian_id
ORDER BY Total_Issues DESC
LIMIT 1;

-- 51. Average Fine Amount
SELECT AVG(amount) AS Average_Fine
FROM Fines;

-- 52. Total Paid Fine
SELECT SUM(amount) AS Paid_Fine
FROM Fines
WHERE paid_status='Paid';

-- 53. Total Unpaid Fine
SELECT SUM(amount) AS Unpaid_Fine
FROM Fines
WHERE paid_status='Unpaid';

-- 54. Student Having Highest Fine
SELECT s.name, f.amount
FROM Students s
JOIN Book_Issues bi
ON s.student_id=bi.student_id
JOIN Fines f
ON bi.issue_id=f.issue_id
ORDER BY f.amount DESC
LIMIT 1;

-- 55. Books Available on Shelf 1
SELECT bc.copy_id, b.title
FROM Book_Locations bl
JOIN Book_Copies bc
ON bl.copy_id=bc.copy_id
JOIN Books b
ON bc.book_id=b.book_id
WHERE bl.shelf_id=1;

-- 56. Shelf-wise Number of Books
SELECT shelf_id, COUNT(*) AS Total_Copies
FROM Book_Locations
GROUP BY shelf_id;

-- 57. Book Location Details
SELECT b.title, s.shelf_number, s.section
FROM Books b
JOIN Book_Copies bc
ON b.book_id=bc.book_id
JOIN Book_Locations bl
ON bc.copy_id=bl.copy_id
JOIN Shelves s
ON bl.shelf_id=s.shelf_id;

-- 58. Students Who Reserved Books
SELECT st.name, b.title
FROM Reservations r
JOIN Students st
ON r.student_id=st.student_id
JOIN Books b
ON r.book_id=b.book_id;

-- 59. Approved Reservations
SELECT *
FROM Reservations
WHERE status='Approved';

-- 60. Cancelled Reservations
SELECT *
FROM Reservations
WHERE status='Cancelled';

-- 61. Count Reservations by Status
SELECT status, COUNT(*) AS Total
FROM Reservations
GROUP BY status;

-- 62. Students Who Borrowed More Than One Book
SELECT s.name, COUNT(*) AS Borrow_Count
FROM Students s
JOIN Book_Issues bi
ON s.student_id=bi.student_id
GROUP BY s.student_id
HAVING COUNT(*) > 1;

-- 63. Book Titles with Their Shelf Numbers
SELECT b.title, s.shelf_number
FROM Books b
JOIN Book_Copies bc
ON b.book_id=bc.book_id
JOIN Book_Locations bl
ON bc.copy_id=bl.copy_id
JOIN Shelves s
ON bl.shelf_id=s.shelf_id;

-- 64. Search Book by Title
SELECT *
FROM Books
WHERE title LIKE '%Java%';

-- 65. Search Author by Name
SELECT *
FROM Authors
WHERE author_name LIKE '%Martin%';