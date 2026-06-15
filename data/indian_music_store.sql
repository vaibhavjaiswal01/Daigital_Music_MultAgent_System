BEGIN TRANSACTION;
CREATE TABLE Album (
    AlbumId INTEGER PRIMARY KEY,
    Title NVARCHAR(160) NOT NULL,
    ArtistId INTEGER NOT NULL,
    FOREIGN KEY (ArtistId) REFERENCES Artist (ArtistId)
);
INSERT INTO "Album" VALUES(1,'Arijit Essentials',1);
INSERT INTO "Album" VALUES(2,'Soulful Shreya',2);
INSERT INTO "Album" VALUES(3,'Rahman Classics',3);
INSERT INTO "Album" VALUES(4,'Lata Evergreen',4);
INSERT INTO "Album" VALUES(5,'Kishore Golden Hits',5);
INSERT INTO "Album" VALUES(6,'Sonu Nigam Romantic Collection',6);
INSERT INTO "Album" VALUES(7,'Neha Kakkar Party Mix',7);
INSERT INTO "Album" VALUES(8,'Udit Narayan Melodies',8);
INSERT INTO "Album" VALUES(9,'Alka Yagnik Duets',9);
INSERT INTO "Album" VALUES(10,'Kumar Sanu 90s Romance',10);
INSERT INTO "Album" VALUES(11,'Asha Bhosle Timeless',11);
INSERT INTO "Album" VALUES(12,'Mohit Chauhan Unplugged',12);
INSERT INTO "Album" VALUES(13,'Sunidhi Power Vocals',13);
INSERT INTO "Album" VALUES(14,'Jubin Nautiyal Love Notes',14);
INSERT INTO "Album" VALUES(15,'Armaan Malik Pop Diary',15);
INSERT INTO "Album" VALUES(16,'Atif Aslam Cross Border Hits',16);
INSERT INTO "Album" VALUES(17,'KK Heartlines',17);
INSERT INTO "Album" VALUES(18,'Shaan Easy Listening',18);
INSERT INTO "Album" VALUES(19,'Sukhwinder Singh Energy',19);
INSERT INTO "Album" VALUES(20,'Mika Singh Dance Floor',20);
INSERT INTO "Album" VALUES(21,'Badshah Rap Cuts',21);
INSERT INTO "Album" VALUES(22,'Honey Singh Club Mix',22);
INSERT INTO "Album" VALUES(23,'Darshan Raval Acoustic',23);
INSERT INTO "Album" VALUES(24,'Kanika Kapoor Party Star',24);
INSERT INTO "Album" VALUES(25,'Palak Muchhal Soft Melodies',25);
INSERT INTO "Album" VALUES(26,'Ankit Tiwari Intense',26);
INSERT INTO "Album" VALUES(27,'Vishal Dadlani Rock Bollywood',27);
INSERT INTO "Album" VALUES(28,'Shekhar Ravjiani Smooth Hits',28);
INSERT INTO "Album" VALUES(29,'Hariharan Ghazal Nights',29);
INSERT INTO "Album" VALUES(30,'SPB Southern Classics',30);
INSERT INTO "Album" VALUES(31,'Chithra Crystal Voice',31);
INSERT INTO "Album" VALUES(32,'Kailash Kher Sufi Soul',32);
INSERT INTO "Album" VALUES(33,'Papon Folk Fusion',33);
INSERT INTO "Album" VALUES(34,'Rahat Fateh Ali Khan Qawwali',34);
INSERT INTO "Album" VALUES(35,'Monali Thakur Fresh Hits',35);
INSERT INTO "Album" VALUES(36,'Jonita Gandhi Global Bollywood',36);
INSERT INTO "Album" VALUES(37,'Shankar Mahadevan Breathless',37);
INSERT INTO "Album" VALUES(38,'Neeti Mohan Pop Bollywood',38);
INSERT INTO "Album" VALUES(39,'Benny Dayal Groove',39);
INSERT INTO "Album" VALUES(40,'Rekha Bhardwaj Rustic Soul',40);
CREATE TABLE Artist (
    ArtistId INTEGER PRIMARY KEY,
    Name NVARCHAR(120)
);
INSERT INTO "Artist" VALUES(1,'Arijit Singh');
INSERT INTO "Artist" VALUES(2,'Shreya Ghoshal');
INSERT INTO "Artist" VALUES(3,'A. R. Rahman');
INSERT INTO "Artist" VALUES(4,'Lata Mangeshkar');
INSERT INTO "Artist" VALUES(5,'Kishore Kumar');
INSERT INTO "Artist" VALUES(6,'Sonu Nigam');
INSERT INTO "Artist" VALUES(7,'Neha Kakkar');
INSERT INTO "Artist" VALUES(8,'Udit Narayan');
INSERT INTO "Artist" VALUES(9,'Alka Yagnik');
INSERT INTO "Artist" VALUES(10,'Kumar Sanu');
INSERT INTO "Artist" VALUES(11,'Asha Bhosle');
INSERT INTO "Artist" VALUES(12,'Mohit Chauhan');
INSERT INTO "Artist" VALUES(13,'Sunidhi Chauhan');
INSERT INTO "Artist" VALUES(14,'Jubin Nautiyal');
INSERT INTO "Artist" VALUES(15,'Armaan Malik');
INSERT INTO "Artist" VALUES(16,'Atif Aslam');
INSERT INTO "Artist" VALUES(17,'KK');
INSERT INTO "Artist" VALUES(18,'Shaan');
INSERT INTO "Artist" VALUES(19,'Sukhwinder Singh');
INSERT INTO "Artist" VALUES(20,'Mika Singh');
INSERT INTO "Artist" VALUES(21,'Badshah');
INSERT INTO "Artist" VALUES(22,'Yo Yo Honey Singh');
INSERT INTO "Artist" VALUES(23,'Darshan Raval');
INSERT INTO "Artist" VALUES(24,'Kanika Kapoor');
INSERT INTO "Artist" VALUES(25,'Palak Muchhal');
INSERT INTO "Artist" VALUES(26,'Ankit Tiwari');
INSERT INTO "Artist" VALUES(27,'Vishal Dadlani');
INSERT INTO "Artist" VALUES(28,'Shekhar Ravjiani');
INSERT INTO "Artist" VALUES(29,'Hariharan');
INSERT INTO "Artist" VALUES(30,'S. P. Balasubrahmanyam');
INSERT INTO "Artist" VALUES(31,'K. S. Chithra');
INSERT INTO "Artist" VALUES(32,'Kailash Kher');
INSERT INTO "Artist" VALUES(33,'Papon');
INSERT INTO "Artist" VALUES(34,'Rahat Fateh Ali Khan');
INSERT INTO "Artist" VALUES(35,'Monali Thakur');
INSERT INTO "Artist" VALUES(36,'Jonita Gandhi');
INSERT INTO "Artist" VALUES(37,'Shankar Mahadevan');
INSERT INTO "Artist" VALUES(38,'Neeti Mohan');
INSERT INTO "Artist" VALUES(39,'Benny Dayal');
INSERT INTO "Artist" VALUES(40,'Rekha Bhardwaj');
CREATE TABLE Customer (
    CustomerId INTEGER PRIMARY KEY,
    FirstName NVARCHAR(40) NOT NULL,
    LastName NVARCHAR(20) NOT NULL,
    Company NVARCHAR(80),
    Address NVARCHAR(70),
    City NVARCHAR(40),
    State NVARCHAR(40),
    Country NVARCHAR(40),
    PostalCode NVARCHAR(10),
    Phone NVARCHAR(24),
    Fax NVARCHAR(24),
    Email NVARCHAR(60) NOT NULL,
    SupportRepId INTEGER,
    FOREIGN KEY (SupportRepId) REFERENCES Employee (EmployeeId)
);
INSERT INTO "Customer" VALUES(1,'Vaibhav','Jaiswal',NULL,'HSR Layout','Bengaluru','Karnataka','India','560102','+91 98765 43210',NULL,'vaibhav@example.com',3);
INSERT INTO "Customer" VALUES(2,'Aarav','Sharma',NULL,'Saket','New Delhi','Delhi','India','110017','+91 98111 22222',NULL,'aarav.sharma@example.com',4);
INSERT INTO "Customer" VALUES(3,'Isha','Patel',NULL,'Satellite','Ahmedabad','Gujarat','India','380015','+91 98222 33333',NULL,'isha.patel@example.com',5);
INSERT INTO "Customer" VALUES(4,'Kabir','Rao',NULL,'Jubilee Hills','Hyderabad','Telangana','India','500033','+91 98333 44444',NULL,'kabir.rao@example.com',6);
INSERT INTO "Customer" VALUES(5,'Anika','Verma',NULL,'Powai','Mumbai','Maharashtra','India','400076','+91 98444 55555',NULL,'anika.verma@example.com',7);
INSERT INTO "Customer" VALUES(6,'Riya','Nair',NULL,'Vyttila','Kochi','Kerala','India','682019','+91 98555 66666',NULL,'riya.nair@example.com',8);
INSERT INTO "Customer" VALUES(7,'Vivaan','Gupta',NULL,'Gomti Nagar','Lucknow','Uttar Pradesh','India','226010','+91 98666 77777',NULL,'vivaan.gupta@example.com',9);
INSERT INTO "Customer" VALUES(8,'Meera','Das',NULL,'Salt Lake','Kolkata','West Bengal','India','700091','+91 98777 88888',NULL,'meera.das@example.com',10);
INSERT INTO "Customer" VALUES(9,'Aditya','Menon',NULL,'Indiranagar','Bengaluru','Karnataka','India','560038','+91 98888 99999',NULL,'aditya.menon@example.com',11);
INSERT INTO "Customer" VALUES(10,'Tara','Gill',NULL,'Sector 17','Chandigarh','Chandigarh','India','160017','+91 98999 00000',NULL,'tara.gill@example.com',12);
INSERT INTO "Customer" VALUES(11,'Nisha','Bose',NULL,'Park Street','Kolkata','West Bengal','India','700016','+91 98000 11111',NULL,'nisha.bose@example.com',11);
INSERT INTO "Customer" VALUES(12,'Rohan','Kapoor',NULL,'Civil Lines','New Delhi','Delhi','India','110054','+91 97000 22222',NULL,'rohan.kapoor@example.com',12);
INSERT INTO "Customer" VALUES(13,'Kavya','Reddy',NULL,'Banjara Hills','Hyderabad','Telangana','India','500034','+91 96000 33333',NULL,'kavya.reddy@example.com',1);
INSERT INTO "Customer" VALUES(14,'Dev','Kulkarni',NULL,'FC Road','Pune','Maharashtra','India','411004','+91 95000 44444',NULL,'dev.kulkarni@example.com',2);
INSERT INTO "Customer" VALUES(15,'Aisha','Khan',NULL,'Bandra West','Mumbai','Maharashtra','India','400050','+91 94000 55555',NULL,'aisha.khan@example.com',3);
INSERT INTO "Customer" VALUES(16,'Om','Joshi',NULL,'C Scheme','Jaipur','Rajasthan','India','302001','+91 93000 66666',NULL,'om.joshi@example.com',4);
CREATE TABLE Employee (
    EmployeeId INTEGER PRIMARY KEY,
    LastName NVARCHAR(20) NOT NULL,
    FirstName NVARCHAR(20) NOT NULL,
    Title NVARCHAR(30),
    ReportsTo INTEGER,
    BirthDate DATETIME,
    HireDate DATETIME,
    Address NVARCHAR(70),
    City NVARCHAR(40),
    State NVARCHAR(40),
    Country NVARCHAR(40),
    PostalCode NVARCHAR(10),
    Phone NVARCHAR(24),
    Fax NVARCHAR(24),
    Email NVARCHAR(60),
    FOREIGN KEY (ReportsTo) REFERENCES Employee (EmployeeId)
);
INSERT INTO "Employee" VALUES(1,'Mehra','Ananya','General Manager',NULL,'1981-02-12','2016-02-15','MG Road 10','Bengaluru','Karnataka','India','560001','+91 71 4000 1001',NULL,'ananya.mehra@indianmusic.example');
INSERT INTO "Employee" VALUES(2,'Iyer','Rohan','Support Lead',1,'1982-03-12','2017-03-15','Anna Salai 21','Chennai','Tamil Nadu','India','600002','+91 72 4000 1002',NULL,'rohan.iyer@indianmusic.example');
INSERT INTO "Employee" VALUES(3,'Khan','Sara','Support Representative',1,'1983-04-12','2018-04-15','Bandra West 5','Mumbai','Maharashtra','India','400050','+91 73 4000 1003',NULL,'sara.khan@indianmusic.example');
INSERT INTO "Employee" VALUES(4,'Kapoor','Vikram','Support Representative',1,'1984-05-12','2019-05-15','Civil Lines 7','New Delhi','Delhi','India','110054','+91 74 4000 1004',NULL,'vikram.kapoor@indianmusic.example');
INSERT INTO "Employee" VALUES(5,'Nair','Devika','Catalog Manager',2,'1985-06-12','20110-06-15','Marine Drive 2','Kochi','Kerala','India','682031','+91 75 4000 1005',NULL,'devika.nair@indianmusic.example');
INSERT INTO "Employee" VALUES(6,'Reddy','Arjun','Billing Specialist',2,'1986-07-12','20111-07-15','Banjara Hills 9','Hyderabad','Telangana','India','500034','+91 76 4000 1006',NULL,'arjun.reddy@indianmusic.example');
INSERT INTO "Employee" VALUES(7,'Das','Misha','Support Representative',2,'1987-08-12','20112-08-15','Salt Lake 3','Kolkata','West Bengal','India','700091','+91 77 4000 1007',NULL,'misha.das@indianmusic.example');
INSERT INTO "Employee" VALUES(8,'Kulkarni','Nikhil','Data Analyst',2,'1988-09-12','2015-09-15','FC Road 14','Pune','Maharashtra','India','411004','+91 78 4000 1008',NULL,'nikhil.kulkarni@indianmusic.example');
INSERT INTO "Employee" VALUES(9,'Joshi','Priya','Support Representative',2,'1989-01-12','2016-01-15','C Scheme 18','Jaipur','Rajasthan','India','302001','+91 79 4000 1009',NULL,'priya.joshi@indianmusic.example');
INSERT INTO "Employee" VALUES(10,'Bose','Ira','Music Curator',2,'1980-02-12','2017-02-15','Park Street 12','Kolkata','West Bengal','India','700016','+91 80 4000 1010',NULL,'ira.bose@indianmusic.example');
INSERT INTO "Employee" VALUES(11,'Gill','Kabir','Support Representative',2,'1981-03-12','2018-03-15','Sector 17','Chandigarh','Chandigarh','India','160017','+91 81 4000 1011',NULL,'kabir.gill@indianmusic.example');
INSERT INTO "Employee" VALUES(12,'Menon','Aditi','Operations Lead',2,'1982-04-12','2019-04-15','Indiranagar 4','Bengaluru','Karnataka','India','560038','+91 82 4000 1012',NULL,'aditi.menon@indianmusic.example');
CREATE TABLE Genre (
    GenreId INTEGER PRIMARY KEY,
    Name NVARCHAR(120)
);
INSERT INTO "Genre" VALUES(1,'Bollywood');
INSERT INTO "Genre" VALUES(2,'Classical');
INSERT INTO "Genre" VALUES(3,'Ghazal');
INSERT INTO "Genre" VALUES(4,'Indipop');
INSERT INTO "Genre" VALUES(5,'Romantic');
INSERT INTO "Genre" VALUES(6,'Dance');
INSERT INTO "Genre" VALUES(7,'Sufi');
INSERT INTO "Genre" VALUES(8,'Qawwali');
INSERT INTO "Genre" VALUES(9,'Folk');
INSERT INTO "Genre" VALUES(10,'Devotional');
INSERT INTO "Genre" VALUES(11,'Punjabi Pop');
INSERT INTO "Genre" VALUES(12,'Tamil Film');
INSERT INTO "Genre" VALUES(13,'Telugu Film');
INSERT INTO "Genre" VALUES(14,'Malayalam Film');
INSERT INTO "Genre" VALUES(15,'Bengali Modern');
INSERT INTO "Genre" VALUES(16,'Marathi Bhavgeet');
INSERT INTO "Genre" VALUES(17,'Rap');
INSERT INTO "Genre" VALUES(18,'Rock');
INSERT INTO "Genre" VALUES(19,'Fusion');
INSERT INTO "Genre" VALUES(20,'Semi-Classical');
INSERT INTO "Genre" VALUES(21,'Patriotic');
INSERT INTO "Genre" VALUES(22,'Unplugged');
INSERT INTO "Genre" VALUES(23,'Retro');
INSERT INTO "Genre" VALUES(24,'Wedding Songs');
CREATE TABLE Invoice (
    InvoiceId INTEGER PRIMARY KEY,
    CustomerId INTEGER NOT NULL,
    InvoiceDate DATETIME NOT NULL,
    BillingAddress NVARCHAR(70),
    BillingCity NVARCHAR(40),
    BillingState NVARCHAR(40),
    BillingCountry NVARCHAR(40),
    BillingPostalCode NVARCHAR(10),
    Total NUMERIC(10,2) NOT NULL,
    FOREIGN KEY (CustomerId) REFERENCES Customer (CustomerId)
);
INSERT INTO "Invoice" VALUES(1,1,'2026-01-04 12:30:00','HSR Layout','Bengaluru','Karnataka','India','560102',4.26);
INSERT INTO "Invoice" VALUES(2,2,'2026-02-07 12:30:00','Saket','New Delhi','Delhi','India','110017',2.97);
INSERT INTO "Invoice" VALUES(3,3,'2026-03-10 12:30:00','Satellite','Ahmedabad','Gujarat','India','380015',4.26);
INSERT INTO "Invoice" VALUES(4,4,'2026-04-13 12:30:00','Jubilee Hills','Hyderabad','Telangana','India','500033',2.97);
INSERT INTO "Invoice" VALUES(5,5,'2026-05-16 12:30:00','Powai','Mumbai','Maharashtra','India','400076',3.96);
INSERT INTO "Invoice" VALUES(6,6,'2026-06-19 12:30:00','Vyttila','Kochi','Kerala','India','682019',3.27);
INSERT INTO "Invoice" VALUES(7,7,'2026-07-22 12:30:00','Gomti Nagar','Lucknow','Uttar Pradesh','India','226010',3.96);
INSERT INTO "Invoice" VALUES(8,8,'2026-08-25 12:30:00','Salt Lake','Kolkata','West Bengal','India','700091',3.27);
INSERT INTO "Invoice" VALUES(9,9,'2026-09-01 12:30:00','Indiranagar','Bengaluru','Karnataka','India','560038',3.96);
INSERT INTO "Invoice" VALUES(10,10,'2026-10-04 12:30:00','Sector 17','Chandigarh','Chandigarh','India','160017',3.27);
INSERT INTO "Invoice" VALUES(11,11,'2026-11-07 12:30:00','Park Street','Kolkata','West Bengal','India','700016',4.26);
INSERT INTO "Invoice" VALUES(12,12,'2026-12-10 12:30:00','Civil Lines','New Delhi','Delhi','India','110054',2.97);
INSERT INTO "Invoice" VALUES(13,13,'2026-01-13 12:30:00','Banjara Hills','Hyderabad','Telangana','India','500034',3.96);
INSERT INTO "Invoice" VALUES(14,14,'2026-02-16 12:30:00','FC Road','Pune','Maharashtra','India','411004',4.26);
INSERT INTO "Invoice" VALUES(15,15,'2026-03-19 12:30:00','Bandra West','Mumbai','Maharashtra','India','400050',3.96);
INSERT INTO "Invoice" VALUES(16,16,'2026-04-22 12:30:00','C Scheme','Jaipur','Rajasthan','India','302001',4.26);
INSERT INTO "Invoice" VALUES(17,1,'2026-05-25 12:30:00','HSR Layout','Bengaluru','Karnataka','India','560102',4.26);
INSERT INTO "Invoice" VALUES(18,2,'2026-06-01 12:30:00','Saket','New Delhi','Delhi','India','110017',3.96);
INSERT INTO "Invoice" VALUES(19,3,'2026-07-04 12:30:00','Satellite','Ahmedabad','Gujarat','India','380015',4.26);
INSERT INTO "Invoice" VALUES(20,4,'2026-08-07 12:30:00','Jubilee Hills','Hyderabad','Telangana','India','500033',5.94);
CREATE TABLE InvoiceLine (
    InvoiceLineId INTEGER PRIMARY KEY,
    InvoiceId INTEGER NOT NULL,
    TrackId INTEGER NOT NULL,
    UnitPrice NUMERIC(10,2) NOT NULL,
    Quantity INTEGER NOT NULL,
    FOREIGN KEY (InvoiceId) REFERENCES Invoice (InvoiceId),
    FOREIGN KEY (TrackId) REFERENCES Track (TrackId)
);
INSERT INTO "InvoiceLine" VALUES(1,1,17,0.99,1);
INSERT INTO "InvoiceLine" VALUES(2,1,28,1.29,1);
INSERT INTO "InvoiceLine" VALUES(3,1,39,0.99,1);
INSERT INTO "InvoiceLine" VALUES(4,1,50,0.99,1);
INSERT INTO "InvoiceLine" VALUES(5,2,26,0.99,1);
INSERT INTO "InvoiceLine" VALUES(6,2,37,0.99,1);
INSERT INTO "InvoiceLine" VALUES(7,2,48,0.99,1);
INSERT INTO "InvoiceLine" VALUES(8,3,35,1.29,1);
INSERT INTO "InvoiceLine" VALUES(9,3,46,0.99,1);
INSERT INTO "InvoiceLine" VALUES(10,3,57,0.99,1);
INSERT INTO "InvoiceLine" VALUES(11,3,68,0.99,1);
INSERT INTO "InvoiceLine" VALUES(12,4,44,0.99,1);
INSERT INTO "InvoiceLine" VALUES(13,4,55,0.99,1);
INSERT INTO "InvoiceLine" VALUES(14,4,66,0.99,1);
INSERT INTO "InvoiceLine" VALUES(15,5,53,0.99,1);
INSERT INTO "InvoiceLine" VALUES(16,5,64,0.99,1);
INSERT INTO "InvoiceLine" VALUES(17,5,75,0.99,1);
INSERT INTO "InvoiceLine" VALUES(18,5,86,0.99,1);
INSERT INTO "InvoiceLine" VALUES(19,6,62,0.99,1);
INSERT INTO "InvoiceLine" VALUES(20,6,73,0.99,1);
INSERT INTO "InvoiceLine" VALUES(21,6,84,1.29,1);
INSERT INTO "InvoiceLine" VALUES(22,7,71,0.99,1);
INSERT INTO "InvoiceLine" VALUES(23,7,82,0.99,1);
INSERT INTO "InvoiceLine" VALUES(24,7,93,0.99,1);
INSERT INTO "InvoiceLine" VALUES(25,7,104,0.99,1);
INSERT INTO "InvoiceLine" VALUES(26,8,80,0.99,1);
INSERT INTO "InvoiceLine" VALUES(27,8,91,1.29,1);
INSERT INTO "InvoiceLine" VALUES(28,8,102,0.99,1);
INSERT INTO "InvoiceLine" VALUES(29,9,89,0.99,1);
INSERT INTO "InvoiceLine" VALUES(30,9,100,0.99,1);
INSERT INTO "InvoiceLine" VALUES(31,9,111,0.99,1);
INSERT INTO "InvoiceLine" VALUES(32,9,122,0.99,1);
INSERT INTO "InvoiceLine" VALUES(33,10,98,1.29,1);
INSERT INTO "InvoiceLine" VALUES(34,10,109,0.99,1);
INSERT INTO "InvoiceLine" VALUES(35,10,120,0.99,1);
INSERT INTO "InvoiceLine" VALUES(36,11,107,0.99,1);
INSERT INTO "InvoiceLine" VALUES(37,11,118,0.99,1);
INSERT INTO "InvoiceLine" VALUES(38,11,129,0.99,1);
INSERT INTO "InvoiceLine" VALUES(39,11,140,1.29,1);
INSERT INTO "InvoiceLine" VALUES(40,12,116,0.99,1);
INSERT INTO "InvoiceLine" VALUES(41,12,127,0.99,1);
INSERT INTO "InvoiceLine" VALUES(42,12,138,0.99,1);
INSERT INTO "InvoiceLine" VALUES(43,13,10,0.99,1);
INSERT INTO "InvoiceLine" VALUES(44,13,15,0.99,1);
INSERT INTO "InvoiceLine" VALUES(45,13,20,0.99,1);
INSERT INTO "InvoiceLine" VALUES(46,13,25,0.99,1);
INSERT INTO "InvoiceLine" VALUES(47,14,23,0.99,1);
INSERT INTO "InvoiceLine" VALUES(48,14,28,1.29,1);
INSERT INTO "InvoiceLine" VALUES(49,14,33,0.99,1);
INSERT INTO "InvoiceLine" VALUES(50,14,38,0.99,1);
INSERT INTO "InvoiceLine" VALUES(51,15,36,0.99,1);
INSERT INTO "InvoiceLine" VALUES(52,15,41,0.99,1);
INSERT INTO "InvoiceLine" VALUES(53,15,46,0.99,1);
INSERT INTO "InvoiceLine" VALUES(54,15,51,0.99,1);
INSERT INTO "InvoiceLine" VALUES(55,16,49,1.29,1);
INSERT INTO "InvoiceLine" VALUES(56,16,54,0.99,1);
INSERT INTO "InvoiceLine" VALUES(57,16,59,0.99,1);
INSERT INTO "InvoiceLine" VALUES(58,16,64,0.99,1);
INSERT INTO "InvoiceLine" VALUES(59,17,62,0.99,1);
INSERT INTO "InvoiceLine" VALUES(60,17,67,0.99,1);
INSERT INTO "InvoiceLine" VALUES(61,17,72,0.99,1);
INSERT INTO "InvoiceLine" VALUES(62,17,77,1.29,1);
INSERT INTO "InvoiceLine" VALUES(63,18,75,0.99,1);
INSERT INTO "InvoiceLine" VALUES(64,18,80,0.99,1);
INSERT INTO "InvoiceLine" VALUES(65,18,85,0.99,1);
INSERT INTO "InvoiceLine" VALUES(66,18,90,0.99,1);
INSERT INTO "InvoiceLine" VALUES(67,19,88,0.99,1);
INSERT INTO "InvoiceLine" VALUES(68,19,93,0.99,1);
INSERT INTO "InvoiceLine" VALUES(69,19,98,1.29,1);
INSERT INTO "InvoiceLine" VALUES(70,19,103,0.99,1);
INSERT INTO "InvoiceLine" VALUES(71,20,101,0.99,1);
INSERT INTO "InvoiceLine" VALUES(72,20,106,0.99,1);
INSERT INTO "InvoiceLine" VALUES(73,20,111,0.99,1);
INSERT INTO "InvoiceLine" VALUES(74,20,116,0.99,1);
INSERT INTO "InvoiceLine" VALUES(75,20,39,0.99,1);
INSERT INTO "InvoiceLine" VALUES(76,20,46,0.99,1);
CREATE TABLE MediaType (
    MediaTypeId INTEGER PRIMARY KEY,
    Name NVARCHAR(120)
);
INSERT INTO "MediaType" VALUES(1,'MPEG audio file');
INSERT INTO "MediaType" VALUES(2,'Protected AAC audio file');
INSERT INTO "MediaType" VALUES(3,'AAC audio file');
INSERT INTO "MediaType" VALUES(4,'FLAC audio file');
INSERT INTO "MediaType" VALUES(5,'WAV audio file');
INSERT INTO "MediaType" VALUES(6,'ALAC audio file');
INSERT INTO "MediaType" VALUES(7,'OGG Vorbis audio file');
INSERT INTO "MediaType" VALUES(8,'MP3 320 kbps audio file');
INSERT INTO "MediaType" VALUES(9,'Dolby Atmos audio file');
INSERT INTO "MediaType" VALUES(10,'Hi-Res audio file');
INSERT INTO "MediaType" VALUES(11,'Streaming preview');
INSERT INTO "MediaType" VALUES(12,'Live session audio file');
CREATE TABLE Playlist (
    PlaylistId INTEGER PRIMARY KEY,
    Name NVARCHAR(120)
);
INSERT INTO "Playlist" VALUES(1,'Bollywood Essentials');
INSERT INTO "Playlist" VALUES(2,'Romantic India');
INSERT INTO "Playlist" VALUES(3,'Party Hits India');
INSERT INTO "Playlist" VALUES(4,'Evergreen Classics');
INSERT INTO "Playlist" VALUES(5,'Sufi Soul');
INSERT INTO "Playlist" VALUES(6,'Indian Pop Fresh');
INSERT INTO "Playlist" VALUES(7,'Retro Legends');
INSERT INTO "Playlist" VALUES(8,'Wedding Sangeet');
INSERT INTO "Playlist" VALUES(9,'Monsoon Melodies');
INSERT INTO "Playlist" VALUES(10,'Road Trip India');
INSERT INTO "Playlist" VALUES(11,'Ghazal Evenings');
INSERT INTO "Playlist" VALUES(12,'Classical Touch');
INSERT INTO "Playlist" VALUES(13,'Punjabi Dance');
INSERT INTO "Playlist" VALUES(14,'Southern Film Hits');
INSERT INTO "Playlist" VALUES(15,'Acoustic India');
INSERT INTO "Playlist" VALUES(16,'Workout Bollywood');
CREATE TABLE PlaylistTrack (
    PlaylistId INTEGER NOT NULL,
    TrackId INTEGER NOT NULL,
    PRIMARY KEY (PlaylistId, TrackId),
    FOREIGN KEY (PlaylistId) REFERENCES Playlist (PlaylistId),
    FOREIGN KEY (TrackId) REFERENCES Track (TrackId)
);
INSERT INTO "PlaylistTrack" VALUES(1,1);
INSERT INTO "PlaylistTrack" VALUES(1,4);
INSERT INTO "PlaylistTrack" VALUES(1,7);
INSERT INTO "PlaylistTrack" VALUES(1,10);
INSERT INTO "PlaylistTrack" VALUES(1,13);
INSERT INTO "PlaylistTrack" VALUES(1,16);
INSERT INTO "PlaylistTrack" VALUES(1,19);
INSERT INTO "PlaylistTrack" VALUES(1,22);
INSERT INTO "PlaylistTrack" VALUES(1,25);
INSERT INTO "PlaylistTrack" VALUES(1,28);
INSERT INTO "PlaylistTrack" VALUES(1,31);
INSERT INTO "PlaylistTrack" VALUES(1,34);
INSERT INTO "PlaylistTrack" VALUES(1,37);
INSERT INTO "PlaylistTrack" VALUES(1,40);
INSERT INTO "PlaylistTrack" VALUES(1,43);
INSERT INTO "PlaylistTrack" VALUES(1,46);
INSERT INTO "PlaylistTrack" VALUES(1,49);
INSERT INTO "PlaylistTrack" VALUES(1,52);
INSERT INTO "PlaylistTrack" VALUES(2,11);
INSERT INTO "PlaylistTrack" VALUES(2,14);
INSERT INTO "PlaylistTrack" VALUES(2,17);
INSERT INTO "PlaylistTrack" VALUES(2,20);
INSERT INTO "PlaylistTrack" VALUES(2,23);
INSERT INTO "PlaylistTrack" VALUES(2,26);
INSERT INTO "PlaylistTrack" VALUES(2,29);
INSERT INTO "PlaylistTrack" VALUES(2,32);
INSERT INTO "PlaylistTrack" VALUES(2,35);
INSERT INTO "PlaylistTrack" VALUES(2,38);
INSERT INTO "PlaylistTrack" VALUES(2,41);
INSERT INTO "PlaylistTrack" VALUES(2,44);
INSERT INTO "PlaylistTrack" VALUES(2,47);
INSERT INTO "PlaylistTrack" VALUES(2,50);
INSERT INTO "PlaylistTrack" VALUES(2,53);
INSERT INTO "PlaylistTrack" VALUES(2,56);
INSERT INTO "PlaylistTrack" VALUES(2,59);
INSERT INTO "PlaylistTrack" VALUES(2,62);
INSERT INTO "PlaylistTrack" VALUES(3,21);
INSERT INTO "PlaylistTrack" VALUES(3,24);
INSERT INTO "PlaylistTrack" VALUES(3,27);
INSERT INTO "PlaylistTrack" VALUES(3,30);
INSERT INTO "PlaylistTrack" VALUES(3,33);
INSERT INTO "PlaylistTrack" VALUES(3,36);
INSERT INTO "PlaylistTrack" VALUES(3,39);
INSERT INTO "PlaylistTrack" VALUES(3,42);
INSERT INTO "PlaylistTrack" VALUES(3,45);
INSERT INTO "PlaylistTrack" VALUES(3,48);
INSERT INTO "PlaylistTrack" VALUES(3,51);
INSERT INTO "PlaylistTrack" VALUES(3,54);
INSERT INTO "PlaylistTrack" VALUES(3,57);
INSERT INTO "PlaylistTrack" VALUES(3,60);
INSERT INTO "PlaylistTrack" VALUES(3,63);
INSERT INTO "PlaylistTrack" VALUES(3,66);
INSERT INTO "PlaylistTrack" VALUES(3,69);
INSERT INTO "PlaylistTrack" VALUES(3,72);
INSERT INTO "PlaylistTrack" VALUES(4,31);
INSERT INTO "PlaylistTrack" VALUES(4,34);
INSERT INTO "PlaylistTrack" VALUES(4,37);
INSERT INTO "PlaylistTrack" VALUES(4,40);
INSERT INTO "PlaylistTrack" VALUES(4,43);
INSERT INTO "PlaylistTrack" VALUES(4,46);
INSERT INTO "PlaylistTrack" VALUES(4,49);
INSERT INTO "PlaylistTrack" VALUES(4,52);
INSERT INTO "PlaylistTrack" VALUES(4,55);
INSERT INTO "PlaylistTrack" VALUES(4,58);
INSERT INTO "PlaylistTrack" VALUES(4,61);
INSERT INTO "PlaylistTrack" VALUES(4,64);
INSERT INTO "PlaylistTrack" VALUES(4,67);
INSERT INTO "PlaylistTrack" VALUES(4,70);
INSERT INTO "PlaylistTrack" VALUES(4,73);
INSERT INTO "PlaylistTrack" VALUES(4,76);
INSERT INTO "PlaylistTrack" VALUES(4,79);
INSERT INTO "PlaylistTrack" VALUES(4,82);
INSERT INTO "PlaylistTrack" VALUES(5,41);
INSERT INTO "PlaylistTrack" VALUES(5,44);
INSERT INTO "PlaylistTrack" VALUES(5,47);
INSERT INTO "PlaylistTrack" VALUES(5,50);
INSERT INTO "PlaylistTrack" VALUES(5,53);
INSERT INTO "PlaylistTrack" VALUES(5,56);
INSERT INTO "PlaylistTrack" VALUES(5,59);
INSERT INTO "PlaylistTrack" VALUES(5,62);
INSERT INTO "PlaylistTrack" VALUES(5,65);
INSERT INTO "PlaylistTrack" VALUES(5,68);
INSERT INTO "PlaylistTrack" VALUES(5,71);
INSERT INTO "PlaylistTrack" VALUES(5,74);
INSERT INTO "PlaylistTrack" VALUES(5,77);
INSERT INTO "PlaylistTrack" VALUES(5,80);
INSERT INTO "PlaylistTrack" VALUES(5,83);
INSERT INTO "PlaylistTrack" VALUES(5,86);
INSERT INTO "PlaylistTrack" VALUES(5,89);
INSERT INTO "PlaylistTrack" VALUES(5,92);
INSERT INTO "PlaylistTrack" VALUES(6,51);
INSERT INTO "PlaylistTrack" VALUES(6,54);
INSERT INTO "PlaylistTrack" VALUES(6,57);
INSERT INTO "PlaylistTrack" VALUES(6,60);
INSERT INTO "PlaylistTrack" VALUES(6,63);
INSERT INTO "PlaylistTrack" VALUES(6,66);
INSERT INTO "PlaylistTrack" VALUES(6,69);
INSERT INTO "PlaylistTrack" VALUES(6,72);
INSERT INTO "PlaylistTrack" VALUES(6,75);
INSERT INTO "PlaylistTrack" VALUES(6,78);
INSERT INTO "PlaylistTrack" VALUES(6,81);
INSERT INTO "PlaylistTrack" VALUES(6,84);
INSERT INTO "PlaylistTrack" VALUES(6,87);
INSERT INTO "PlaylistTrack" VALUES(6,90);
INSERT INTO "PlaylistTrack" VALUES(6,93);
INSERT INTO "PlaylistTrack" VALUES(6,96);
INSERT INTO "PlaylistTrack" VALUES(6,99);
INSERT INTO "PlaylistTrack" VALUES(6,102);
INSERT INTO "PlaylistTrack" VALUES(7,61);
INSERT INTO "PlaylistTrack" VALUES(7,64);
INSERT INTO "PlaylistTrack" VALUES(7,67);
INSERT INTO "PlaylistTrack" VALUES(7,70);
INSERT INTO "PlaylistTrack" VALUES(7,73);
INSERT INTO "PlaylistTrack" VALUES(7,76);
INSERT INTO "PlaylistTrack" VALUES(7,79);
INSERT INTO "PlaylistTrack" VALUES(7,82);
INSERT INTO "PlaylistTrack" VALUES(7,85);
INSERT INTO "PlaylistTrack" VALUES(7,88);
INSERT INTO "PlaylistTrack" VALUES(7,91);
INSERT INTO "PlaylistTrack" VALUES(7,94);
INSERT INTO "PlaylistTrack" VALUES(7,97);
INSERT INTO "PlaylistTrack" VALUES(7,100);
INSERT INTO "PlaylistTrack" VALUES(7,103);
INSERT INTO "PlaylistTrack" VALUES(7,106);
INSERT INTO "PlaylistTrack" VALUES(7,109);
INSERT INTO "PlaylistTrack" VALUES(7,112);
INSERT INTO "PlaylistTrack" VALUES(8,71);
INSERT INTO "PlaylistTrack" VALUES(8,74);
INSERT INTO "PlaylistTrack" VALUES(8,77);
INSERT INTO "PlaylistTrack" VALUES(8,80);
INSERT INTO "PlaylistTrack" VALUES(8,83);
INSERT INTO "PlaylistTrack" VALUES(8,86);
INSERT INTO "PlaylistTrack" VALUES(8,89);
INSERT INTO "PlaylistTrack" VALUES(8,92);
INSERT INTO "PlaylistTrack" VALUES(8,95);
INSERT INTO "PlaylistTrack" VALUES(8,98);
INSERT INTO "PlaylistTrack" VALUES(8,101);
INSERT INTO "PlaylistTrack" VALUES(8,104);
INSERT INTO "PlaylistTrack" VALUES(8,107);
INSERT INTO "PlaylistTrack" VALUES(8,110);
INSERT INTO "PlaylistTrack" VALUES(8,113);
INSERT INTO "PlaylistTrack" VALUES(8,116);
INSERT INTO "PlaylistTrack" VALUES(8,119);
INSERT INTO "PlaylistTrack" VALUES(8,122);
INSERT INTO "PlaylistTrack" VALUES(9,81);
INSERT INTO "PlaylistTrack" VALUES(9,84);
INSERT INTO "PlaylistTrack" VALUES(9,87);
INSERT INTO "PlaylistTrack" VALUES(9,90);
INSERT INTO "PlaylistTrack" VALUES(9,93);
INSERT INTO "PlaylistTrack" VALUES(9,96);
INSERT INTO "PlaylistTrack" VALUES(9,99);
INSERT INTO "PlaylistTrack" VALUES(9,102);
INSERT INTO "PlaylistTrack" VALUES(9,105);
INSERT INTO "PlaylistTrack" VALUES(9,108);
INSERT INTO "PlaylistTrack" VALUES(9,111);
INSERT INTO "PlaylistTrack" VALUES(9,114);
INSERT INTO "PlaylistTrack" VALUES(9,117);
INSERT INTO "PlaylistTrack" VALUES(9,120);
INSERT INTO "PlaylistTrack" VALUES(9,123);
INSERT INTO "PlaylistTrack" VALUES(9,126);
INSERT INTO "PlaylistTrack" VALUES(9,129);
INSERT INTO "PlaylistTrack" VALUES(9,132);
INSERT INTO "PlaylistTrack" VALUES(9,135);
INSERT INTO "PlaylistTrack" VALUES(10,91);
INSERT INTO "PlaylistTrack" VALUES(10,94);
INSERT INTO "PlaylistTrack" VALUES(10,97);
INSERT INTO "PlaylistTrack" VALUES(10,100);
INSERT INTO "PlaylistTrack" VALUES(10,103);
INSERT INTO "PlaylistTrack" VALUES(10,106);
INSERT INTO "PlaylistTrack" VALUES(10,109);
INSERT INTO "PlaylistTrack" VALUES(10,112);
INSERT INTO "PlaylistTrack" VALUES(10,115);
INSERT INTO "PlaylistTrack" VALUES(10,118);
INSERT INTO "PlaylistTrack" VALUES(10,121);
INSERT INTO "PlaylistTrack" VALUES(10,124);
INSERT INTO "PlaylistTrack" VALUES(10,127);
INSERT INTO "PlaylistTrack" VALUES(10,130);
INSERT INTO "PlaylistTrack" VALUES(10,133);
INSERT INTO "PlaylistTrack" VALUES(10,136);
INSERT INTO "PlaylistTrack" VALUES(10,139);
INSERT INTO "PlaylistTrack" VALUES(10,142);
INSERT INTO "PlaylistTrack" VALUES(10,145);
INSERT INTO "PlaylistTrack" VALUES(11,101);
INSERT INTO "PlaylistTrack" VALUES(11,104);
INSERT INTO "PlaylistTrack" VALUES(11,107);
INSERT INTO "PlaylistTrack" VALUES(11,110);
INSERT INTO "PlaylistTrack" VALUES(11,113);
INSERT INTO "PlaylistTrack" VALUES(11,116);
INSERT INTO "PlaylistTrack" VALUES(11,119);
INSERT INTO "PlaylistTrack" VALUES(11,122);
INSERT INTO "PlaylistTrack" VALUES(11,125);
INSERT INTO "PlaylistTrack" VALUES(11,128);
INSERT INTO "PlaylistTrack" VALUES(11,131);
INSERT INTO "PlaylistTrack" VALUES(11,134);
INSERT INTO "PlaylistTrack" VALUES(11,137);
INSERT INTO "PlaylistTrack" VALUES(11,140);
INSERT INTO "PlaylistTrack" VALUES(11,143);
INSERT INTO "PlaylistTrack" VALUES(11,146);
INSERT INTO "PlaylistTrack" VALUES(11,149);
INSERT INTO "PlaylistTrack" VALUES(11,152);
INSERT INTO "PlaylistTrack" VALUES(11,155);
INSERT INTO "PlaylistTrack" VALUES(12,111);
INSERT INTO "PlaylistTrack" VALUES(12,114);
INSERT INTO "PlaylistTrack" VALUES(12,117);
INSERT INTO "PlaylistTrack" VALUES(12,120);
INSERT INTO "PlaylistTrack" VALUES(12,123);
INSERT INTO "PlaylistTrack" VALUES(12,126);
INSERT INTO "PlaylistTrack" VALUES(12,129);
INSERT INTO "PlaylistTrack" VALUES(12,132);
INSERT INTO "PlaylistTrack" VALUES(12,135);
INSERT INTO "PlaylistTrack" VALUES(12,138);
INSERT INTO "PlaylistTrack" VALUES(12,141);
INSERT INTO "PlaylistTrack" VALUES(12,144);
INSERT INTO "PlaylistTrack" VALUES(12,147);
INSERT INTO "PlaylistTrack" VALUES(12,150);
INSERT INTO "PlaylistTrack" VALUES(12,153);
INSERT INTO "PlaylistTrack" VALUES(12,156);
INSERT INTO "PlaylistTrack" VALUES(12,159);
INSERT INTO "PlaylistTrack" VALUES(12,2);
INSERT INTO "PlaylistTrack" VALUES(12,5);
INSERT INTO "PlaylistTrack" VALUES(13,121);
INSERT INTO "PlaylistTrack" VALUES(13,124);
INSERT INTO "PlaylistTrack" VALUES(13,127);
INSERT INTO "PlaylistTrack" VALUES(13,130);
INSERT INTO "PlaylistTrack" VALUES(13,133);
INSERT INTO "PlaylistTrack" VALUES(13,136);
INSERT INTO "PlaylistTrack" VALUES(13,139);
INSERT INTO "PlaylistTrack" VALUES(13,142);
INSERT INTO "PlaylistTrack" VALUES(13,145);
INSERT INTO "PlaylistTrack" VALUES(13,148);
INSERT INTO "PlaylistTrack" VALUES(13,151);
INSERT INTO "PlaylistTrack" VALUES(13,154);
INSERT INTO "PlaylistTrack" VALUES(13,157);
INSERT INTO "PlaylistTrack" VALUES(13,160);
INSERT INTO "PlaylistTrack" VALUES(13,3);
INSERT INTO "PlaylistTrack" VALUES(13,6);
INSERT INTO "PlaylistTrack" VALUES(13,9);
INSERT INTO "PlaylistTrack" VALUES(13,12);
INSERT INTO "PlaylistTrack" VALUES(13,15);
INSERT INTO "PlaylistTrack" VALUES(14,131);
INSERT INTO "PlaylistTrack" VALUES(14,134);
INSERT INTO "PlaylistTrack" VALUES(14,137);
INSERT INTO "PlaylistTrack" VALUES(14,140);
INSERT INTO "PlaylistTrack" VALUES(14,143);
INSERT INTO "PlaylistTrack" VALUES(14,146);
INSERT INTO "PlaylistTrack" VALUES(14,149);
INSERT INTO "PlaylistTrack" VALUES(14,152);
INSERT INTO "PlaylistTrack" VALUES(14,155);
INSERT INTO "PlaylistTrack" VALUES(14,158);
INSERT INTO "PlaylistTrack" VALUES(14,1);
INSERT INTO "PlaylistTrack" VALUES(14,4);
INSERT INTO "PlaylistTrack" VALUES(14,7);
INSERT INTO "PlaylistTrack" VALUES(14,10);
INSERT INTO "PlaylistTrack" VALUES(14,13);
INSERT INTO "PlaylistTrack" VALUES(14,16);
INSERT INTO "PlaylistTrack" VALUES(14,19);
INSERT INTO "PlaylistTrack" VALUES(14,22);
INSERT INTO "PlaylistTrack" VALUES(14,25);
INSERT INTO "PlaylistTrack" VALUES(15,141);
INSERT INTO "PlaylistTrack" VALUES(15,144);
INSERT INTO "PlaylistTrack" VALUES(15,147);
INSERT INTO "PlaylistTrack" VALUES(15,150);
INSERT INTO "PlaylistTrack" VALUES(15,153);
INSERT INTO "PlaylistTrack" VALUES(15,156);
INSERT INTO "PlaylistTrack" VALUES(15,159);
INSERT INTO "PlaylistTrack" VALUES(15,2);
INSERT INTO "PlaylistTrack" VALUES(15,5);
INSERT INTO "PlaylistTrack" VALUES(15,8);
INSERT INTO "PlaylistTrack" VALUES(15,11);
INSERT INTO "PlaylistTrack" VALUES(15,14);
INSERT INTO "PlaylistTrack" VALUES(15,17);
INSERT INTO "PlaylistTrack" VALUES(15,20);
INSERT INTO "PlaylistTrack" VALUES(15,23);
INSERT INTO "PlaylistTrack" VALUES(15,26);
INSERT INTO "PlaylistTrack" VALUES(15,29);
INSERT INTO "PlaylistTrack" VALUES(15,32);
INSERT INTO "PlaylistTrack" VALUES(15,35);
INSERT INTO "PlaylistTrack" VALUES(16,151);
INSERT INTO "PlaylistTrack" VALUES(16,154);
INSERT INTO "PlaylistTrack" VALUES(16,157);
INSERT INTO "PlaylistTrack" VALUES(16,160);
INSERT INTO "PlaylistTrack" VALUES(16,3);
INSERT INTO "PlaylistTrack" VALUES(16,6);
INSERT INTO "PlaylistTrack" VALUES(16,9);
INSERT INTO "PlaylistTrack" VALUES(16,12);
INSERT INTO "PlaylistTrack" VALUES(16,15);
INSERT INTO "PlaylistTrack" VALUES(16,18);
INSERT INTO "PlaylistTrack" VALUES(16,21);
INSERT INTO "PlaylistTrack" VALUES(16,24);
INSERT INTO "PlaylistTrack" VALUES(16,27);
INSERT INTO "PlaylistTrack" VALUES(16,30);
INSERT INTO "PlaylistTrack" VALUES(16,33);
INSERT INTO "PlaylistTrack" VALUES(16,36);
INSERT INTO "PlaylistTrack" VALUES(16,39);
INSERT INTO "PlaylistTrack" VALUES(16,42);
INSERT INTO "PlaylistTrack" VALUES(16,45);
CREATE TABLE Track (
    TrackId INTEGER PRIMARY KEY,
    Name NVARCHAR(200) NOT NULL,
    AlbumId INTEGER,
    MediaTypeId INTEGER NOT NULL,
    GenreId INTEGER,
    Composer NVARCHAR(220),
    Milliseconds INTEGER NOT NULL,
    Bytes INTEGER,
    UnitPrice NUMERIC(10,2) NOT NULL,
    FOREIGN KEY (AlbumId) REFERENCES Album (AlbumId),
    FOREIGN KEY (GenreId) REFERENCES Genre (GenreId),
    FOREIGN KEY (MediaTypeId) REFERENCES MediaType (MediaTypeId)
);
INSERT INTO "Track" VALUES(1,'Tum Hi Ho',1,3,3,'Jatin-Lalit',230000,6440000,0.99);
INSERT INTO "Track" VALUES(2,'Channa Mereya',1,4,4,'Vishal-Shekhar',253000,7084000,0.99);
INSERT INTO "Track" VALUES(3,'Kesariya',1,5,5,'Shankar-Ehsaan-Loy',276000,7728000,0.99);
INSERT INTO "Track" VALUES(4,'Agar Tum Saath Ho',1,6,6,'Amit Trivedi',299000,8372000,0.99);
INSERT INTO "Track" VALUES(5,'Sun Raha Hai',2,4,4,'Vishal-Shekhar',247000,6916000,0.99);
INSERT INTO "Track" VALUES(6,'Deewani Mastani',2,5,5,'Shankar-Ehsaan-Loy',270000,7560000,0.99);
INSERT INTO "Track" VALUES(7,'Manwa Laage',2,6,6,'Amit Trivedi',293000,8204000,1.29);
INSERT INTO "Track" VALUES(8,'Teri Ore',2,7,7,'Anu Malik',316000,8848000,0.99);
INSERT INTO "Track" VALUES(9,'Jai Ho',3,5,5,'Shankar-Ehsaan-Loy',264000,7392000,0.99);
INSERT INTO "Track" VALUES(10,'Roja Jaaneman',3,6,6,'Amit Trivedi',287000,8036000,0.99);
INSERT INTO "Track" VALUES(11,'Kun Faya Kun',3,7,7,'Anu Malik',310000,8680000,0.99);
INSERT INTO "Track" VALUES(12,'Maa Tujhe Salaam',3,8,8,'Nadeem-Shravan',333000,9324000,0.99);
INSERT INTO "Track" VALUES(13,'Lag Jaa Gale',4,6,6,'Amit Trivedi',281000,7868000,0.99);
INSERT INTO "Track" VALUES(14,'Ajeeb Dastan Hai Yeh',4,7,7,'Anu Malik',304000,8512000,1.29);
INSERT INTO "Track" VALUES(15,'Tere Bina Zindagi Se',4,8,8,'Nadeem-Shravan',327000,9156000,0.99);
INSERT INTO "Track" VALUES(16,'Ek Pyar Ka Nagma Hai',4,9,9,'Pritam',350000,9800000,0.99);
INSERT INTO "Track" VALUES(17,'Roop Tera Mastana',5,7,7,'Anu Malik',298000,8344000,0.99);
INSERT INTO "Track" VALUES(18,'Pal Pal Dil Ke Paas',5,8,8,'Nadeem-Shravan',321000,8988000,0.99);
INSERT INTO "Track" VALUES(19,'Zindagi Ek Safar',5,9,9,'Pritam',344000,9632000,0.99);
INSERT INTO "Track" VALUES(20,'Mere Sapno Ki Rani',5,10,10,'A. R. Rahman',367000,10276000,0.99);
INSERT INTO "Track" VALUES(21,'Kal Ho Naa Ho',6,8,8,'Nadeem-Shravan',315000,8820000,1.29);
INSERT INTO "Track" VALUES(22,'Abhi Mujh Mein Kahin',6,9,9,'Pritam',338000,9464000,0.99);
INSERT INTO "Track" VALUES(23,'Sandese Aate Hain',6,10,10,'A. R. Rahman',361000,10108000,0.99);
INSERT INTO "Track" VALUES(24,'Suraj Hua Maddham',6,11,11,'Jatin-Lalit',384000,10752000,0.99);
INSERT INTO "Track" VALUES(25,'Kala Chashma',7,9,9,'Pritam',332000,9296000,0.99);
INSERT INTO "Track" VALUES(26,'London Thumakda',7,10,10,'A. R. Rahman',355000,9940000,0.99);
INSERT INTO "Track" VALUES(27,'Aankh Marey',7,11,11,'Jatin-Lalit',378000,10584000,0.99);
INSERT INTO "Track" VALUES(28,'Dilbar',7,12,12,'Vishal-Shekhar',401000,11228000,1.29);
INSERT INTO "Track" VALUES(29,'Pehla Nasha',8,10,10,'A. R. Rahman',349000,9772000,0.99);
INSERT INTO "Track" VALUES(30,'Mitwa',8,11,11,'Jatin-Lalit',372000,10416000,0.99);
INSERT INTO "Track" VALUES(31,'Papa Kehte Hain',8,12,12,'Vishal-Shekhar',395000,11060000,0.99);
INSERT INTO "Track" VALUES(32,'Jaadu Teri Nazar',8,1,13,'Shankar-Ehsaan-Loy',418000,11704000,0.99);
INSERT INTO "Track" VALUES(33,'Kuch Kuch Hota Hai',9,11,11,'Jatin-Lalit',366000,10248000,0.99);
INSERT INTO "Track" VALUES(34,'Tip Tip Barsa Paani',9,12,12,'Vishal-Shekhar',389000,10892000,0.99);
INSERT INTO "Track" VALUES(35,'Agar Tum Mil Jao',9,1,13,'Shankar-Ehsaan-Loy',412000,11536000,1.29);
INSERT INTO "Track" VALUES(36,'Taal Se Taal Mila',9,2,14,'Amit Trivedi',435000,12180000,0.99);
INSERT INTO "Track" VALUES(37,'Tujhe Dekha To',10,12,12,'Vishal-Shekhar',383000,10724000,0.99);
INSERT INTO "Track" VALUES(38,'Mera Dil Bhi Kitna Pagal Hai',10,1,13,'Shankar-Ehsaan-Loy',406000,11368000,0.99);
INSERT INTO "Track" VALUES(39,'Nazar Ke Samne',10,2,14,'Amit Trivedi',429000,12012000,0.99);
INSERT INTO "Track" VALUES(40,'Ek Ladki Ko Dekha',10,3,15,'Anu Malik',452000,12656000,0.99);
INSERT INTO "Track" VALUES(41,'Dum Maro Dum',11,1,13,'Shankar-Ehsaan-Loy',400000,11200000,0.99);
INSERT INTO "Track" VALUES(42,'Piya Tu Ab To Aaja',11,2,14,'Amit Trivedi',423000,11844000,1.29);
INSERT INTO "Track" VALUES(43,'Chura Liya Hai Tumne',11,3,15,'Anu Malik',446000,12488000,0.99);
INSERT INTO "Track" VALUES(44,'In Aankhon Ki Masti',11,4,16,'Nadeem-Shravan',469000,13132000,0.99);
INSERT INTO "Track" VALUES(45,'Tum Se Hi',12,2,14,'Amit Trivedi',417000,11676000,0.99);
INSERT INTO "Track" VALUES(46,'Masakali',12,3,15,'Anu Malik',440000,12320000,0.99);
INSERT INTO "Track" VALUES(47,'Pee Loon',12,4,16,'Nadeem-Shravan',463000,12964000,0.99);
INSERT INTO "Track" VALUES(48,'Jo Bhi Main',12,5,17,'Pritam',486000,13608000,0.99);
INSERT INTO "Track" VALUES(49,'Sheila Ki Jawani',13,3,15,'Anu Malik',434000,12152000,1.29);
INSERT INTO "Track" VALUES(50,'Kamli',13,4,16,'Nadeem-Shravan',457000,12796000,0.99);
INSERT INTO "Track" VALUES(51,'Beedi',13,5,17,'Pritam',480000,13440000,0.99);
INSERT INTO "Track" VALUES(52,'Dhoom Machale',13,6,18,'A. R. Rahman',203000,5684000,0.99);
INSERT INTO "Track" VALUES(53,'Raataan Lambiyan',14,4,16,'Nadeem-Shravan',451000,12628000,0.99);
INSERT INTO "Track" VALUES(54,'Lut Gaye',14,5,17,'Pritam',474000,13272000,0.99);
INSERT INTO "Track" VALUES(55,'Humnava Mere',14,6,18,'A. R. Rahman',197000,5516000,0.99);
INSERT INTO "Track" VALUES(56,'Tujhe Kitna Chahein Aur',14,7,19,'Jatin-Lalit',220000,6160000,1.29);
INSERT INTO "Track" VALUES(57,'Bol Do Na Zara',15,5,17,'Pritam',468000,13104000,0.99);
INSERT INTO "Track" VALUES(58,'Main Rahoon Ya Na Rahoon',15,6,18,'A. R. Rahman',191000,5348000,0.99);
INSERT INTO "Track" VALUES(59,'Wajah Tum Ho',15,7,19,'Jatin-Lalit',214000,5992000,0.99);
INSERT INTO "Track" VALUES(60,'Pehla Pyaar',15,8,20,'Vishal-Shekhar',237000,6636000,0.99);
INSERT INTO "Track" VALUES(61,'Tera Hone Laga Hoon',16,6,18,'A. R. Rahman',485000,13580000,0.99);
INSERT INTO "Track" VALUES(62,'Jeene Laga Hoon',16,7,19,'Jatin-Lalit',208000,5824000,0.99);
INSERT INTO "Track" VALUES(63,'Pehli Nazar Mein',16,8,20,'Vishal-Shekhar',231000,6468000,1.29);
INSERT INTO "Track" VALUES(64,'Tu Jaane Na',16,9,21,'Shankar-Ehsaan-Loy',254000,7112000,0.99);
INSERT INTO "Track" VALUES(65,'Yaaron',17,7,19,'Jatin-Lalit',202000,5656000,0.99);
INSERT INTO "Track" VALUES(66,'Zara Sa',17,8,20,'Vishal-Shekhar',225000,6300000,0.99);
INSERT INTO "Track" VALUES(67,'Khuda Jaane',17,9,21,'Shankar-Ehsaan-Loy',248000,6944000,0.99);
INSERT INTO "Track" VALUES(68,'Aankhon Mein Teri',17,10,22,'Amit Trivedi',271000,7588000,0.99);
INSERT INTO "Track" VALUES(69,'Chand Sifarish',18,8,20,'Vishal-Shekhar',219000,6132000,0.99);
INSERT INTO "Track" VALUES(70,'Jab Se Tere Naina',18,9,21,'Shankar-Ehsaan-Loy',242000,6776000,1.29);
INSERT INTO "Track" VALUES(71,'Behti Hawa Sa Tha Woh',18,10,22,'Amit Trivedi',265000,7420000,0.99);
INSERT INTO "Track" VALUES(72,'Tanha Dil',18,11,23,'Anu Malik',288000,8064000,0.99);
INSERT INTO "Track" VALUES(73,'Chaiyya Chaiyya',19,9,21,'Shankar-Ehsaan-Loy',236000,6608000,0.99);
INSERT INTO "Track" VALUES(74,'Jai Ho Reprise',19,10,22,'Amit Trivedi',259000,7252000,0.99);
INSERT INTO "Track" VALUES(75,'Haule Haule',19,11,23,'Anu Malik',282000,7896000,0.99);
INSERT INTO "Track" VALUES(76,'Dard E Disco',19,12,24,'Nadeem-Shravan',305000,8540000,0.99);
INSERT INTO "Track" VALUES(77,'Mauja Hi Mauja',20,10,22,'Amit Trivedi',253000,7084000,1.29);
INSERT INTO "Track" VALUES(78,'Subah Hone Na De',20,11,23,'Anu Malik',276000,7728000,0.99);
INSERT INTO "Track" VALUES(79,'Dhinka Chika',20,12,24,'Nadeem-Shravan',299000,8372000,0.99);
INSERT INTO "Track" VALUES(80,'Ganpat',20,1,1,'Pritam',322000,9016000,0.99);
INSERT INTO "Track" VALUES(81,'Genda Phool',21,11,23,'Anu Malik',270000,7560000,0.99);
INSERT INTO "Track" VALUES(82,'DJ Waley Babu',21,12,24,'Nadeem-Shravan',293000,8204000,0.99);
INSERT INTO "Track" VALUES(83,'Paagal',21,1,1,'Pritam',316000,8848000,0.99);
INSERT INTO "Track" VALUES(84,'Kar Gayi Chull',21,2,2,'A. R. Rahman',339000,9492000,1.29);
INSERT INTO "Track" VALUES(85,'Brown Rang',22,12,24,'Nadeem-Shravan',287000,8036000,0.99);
INSERT INTO "Track" VALUES(86,'Blue Eyes',22,1,1,'Pritam',310000,8680000,0.99);
INSERT INTO "Track" VALUES(87,'Angreji Beat',22,2,2,'A. R. Rahman',333000,9324000,0.99);
INSERT INTO "Track" VALUES(88,'Lungi Dance',22,3,3,'Jatin-Lalit',356000,9968000,0.99);
INSERT INTO "Track" VALUES(89,'Tera Zikr',23,1,1,'Pritam',304000,8512000,0.99);
INSERT INTO "Track" VALUES(90,'Chogada',23,2,2,'A. R. Rahman',327000,9156000,0.99);
INSERT INTO "Track" VALUES(91,'Hawa Banke',23,3,3,'Jatin-Lalit',350000,9800000,1.29);
INSERT INTO "Track" VALUES(92,'Mehrama',23,4,4,'Vishal-Shekhar',373000,10444000,0.99);
INSERT INTO "Track" VALUES(93,'Baby Doll',24,2,2,'A. R. Rahman',321000,8988000,0.99);
INSERT INTO "Track" VALUES(94,'Chittiyaan Kalaiyaan',24,3,3,'Jatin-Lalit',344000,9632000,0.99);
INSERT INTO "Track" VALUES(95,'Lovely',24,4,4,'Vishal-Shekhar',367000,10276000,0.99);
INSERT INTO "Track" VALUES(96,'Da Da Dasse',24,5,5,'Shankar-Ehsaan-Loy',390000,10920000,0.99);
INSERT INTO "Track" VALUES(97,'Prem Ratan Dhan Payo',25,3,3,'Jatin-Lalit',338000,9464000,0.99);
INSERT INTO "Track" VALUES(98,'Kaun Tujhe',25,4,4,'Vishal-Shekhar',361000,10108000,1.29);
INSERT INTO "Track" VALUES(99,'Meri Aashiqui',25,5,5,'Shankar-Ehsaan-Loy',384000,10752000,0.99);
INSERT INTO "Track" VALUES(100,'Jumme Ki Raat',25,6,6,'Amit Trivedi',407000,11396000,0.99);
INSERT INTO "Track" VALUES(101,'Galliyan',26,4,4,'Vishal-Shekhar',355000,9940000,0.99);
INSERT INTO "Track" VALUES(102,'Sunn Raha Hai Male',26,5,5,'Shankar-Ehsaan-Loy',378000,10584000,0.99);
INSERT INTO "Track" VALUES(103,'Tu Hai Ki Nahi',26,6,6,'Amit Trivedi',401000,11228000,0.99);
INSERT INTO "Track" VALUES(104,'Tay Hai',26,7,7,'Anu Malik',424000,11872000,0.99);
INSERT INTO "Track" VALUES(105,'Malhari',27,5,5,'Shankar-Ehsaan-Loy',372000,10416000,1.29);
INSERT INTO "Track" VALUES(106,'Balam Pichkari',27,6,6,'Amit Trivedi',395000,11060000,0.99);
INSERT INTO "Track" VALUES(107,'Jee Le Zaraa',27,7,7,'Anu Malik',418000,11704000,0.99);
INSERT INTO "Track" VALUES(108,'Dhan Te Nan',27,8,8,'Nadeem-Shravan',441000,12348000,0.99);
INSERT INTO "Track" VALUES(109,'Ishq Wala Love',28,6,6,'Amit Trivedi',389000,10892000,0.99);
INSERT INTO "Track" VALUES(110,'Bin Tere',28,7,7,'Anu Malik',412000,11536000,0.99);
INSERT INTO "Track" VALUES(111,'Zehnaseeb',28,8,8,'Nadeem-Shravan',435000,12180000,0.99);
INSERT INTO "Track" VALUES(112,'Meherbaan',28,9,9,'Pritam',458000,12824000,1.29);
INSERT INTO "Track" VALUES(113,'Tu Hi Re',29,7,7,'Anu Malik',406000,11368000,0.99);
INSERT INTO "Track" VALUES(114,'Nahin Samne',29,8,8,'Nadeem-Shravan',429000,12012000,0.99);
INSERT INTO "Track" VALUES(115,'Jhonka Hawa Ka',29,9,9,'Pritam',452000,12656000,0.99);
INSERT INTO "Track" VALUES(116,'Bharat Humko Jaan Se Pyara Hai',29,10,10,'A. R. Rahman',475000,13300000,0.99);
INSERT INTO "Track" VALUES(117,'Pehla Pehla Pyar',30,8,8,'Nadeem-Shravan',423000,11844000,0.99);
INSERT INTO "Track" VALUES(118,'Saathiya Tune Kya Kiya',30,9,9,'Pritam',446000,12488000,0.99);
INSERT INTO "Track" VALUES(119,'Mere Rang Mein',30,10,10,'A. R. Rahman',469000,13132000,1.29);
INSERT INTO "Track" VALUES(120,'Tere Mere Beech Mein',30,11,11,'Jatin-Lalit',192000,5376000,0.99);
INSERT INTO "Track" VALUES(121,'Kehna Hi Kya',31,9,9,'Pritam',440000,12320000,0.99);
INSERT INTO "Track" VALUES(122,'Yeh Haseen Vadiyan',31,10,10,'A. R. Rahman',463000,12964000,0.99);
INSERT INTO "Track" VALUES(123,'Kannalane',31,11,11,'Jatin-Lalit',486000,13608000,0.99);
INSERT INTO "Track" VALUES(124,'Piya Basanti',31,12,12,'Vishal-Shekhar',209000,5852000,0.99);
INSERT INTO "Track" VALUES(125,'Teri Deewani',32,10,10,'A. R. Rahman',457000,12796000,0.99);
INSERT INTO "Track" VALUES(126,'Saiyyan',32,11,11,'Jatin-Lalit',480000,13440000,1.29);
INSERT INTO "Track" VALUES(127,'Allah Ke Bande',32,12,12,'Vishal-Shekhar',203000,5684000,0.99);
INSERT INTO "Track" VALUES(128,'Ya Rabba',32,1,13,'Shankar-Ehsaan-Loy',226000,6328000,0.99);
INSERT INTO "Track" VALUES(129,'Moh Moh Ke Dhaage',33,11,11,'Jatin-Lalit',474000,13272000,0.99);
INSERT INTO "Track" VALUES(130,'Jiyein Kyun',33,12,12,'Vishal-Shekhar',197000,5516000,0.99);
INSERT INTO "Track" VALUES(131,'Kyon',33,1,13,'Shankar-Ehsaan-Loy',220000,6160000,0.99);
INSERT INTO "Track" VALUES(132,'Bulleya Reprise',33,2,14,'Amit Trivedi',243000,6804000,0.99);
INSERT INTO "Track" VALUES(133,'O Re Piya',34,12,12,'Vishal-Shekhar',191000,5348000,1.29);
INSERT INTO "Track" VALUES(134,'Tere Mast Mast Do Nain',34,1,13,'Shankar-Ehsaan-Loy',214000,5992000,0.99);
INSERT INTO "Track" VALUES(135,'Afreen Afreen',34,2,14,'Amit Trivedi',237000,6636000,0.99);
INSERT INTO "Track" VALUES(136,'Jag Ghoomeya',34,3,15,'Anu Malik',260000,7280000,0.99);
INSERT INTO "Track" VALUES(137,'Sawaar Loon',35,1,13,'Shankar-Ehsaan-Loy',208000,5824000,0.99);
INSERT INTO "Track" VALUES(138,'Moh Moh Ke Dhaage Female',35,2,14,'Amit Trivedi',231000,6468000,0.99);
INSERT INTO "Track" VALUES(139,'Zara Zara Touch Me',35,3,15,'Anu Malik',254000,7112000,0.99);
INSERT INTO "Track" VALUES(140,'Badri Ki Dulhania',35,4,16,'Nadeem-Shravan',277000,7756000,1.29);
INSERT INTO "Track" VALUES(141,'The Breakup Song',36,2,14,'Amit Trivedi',225000,6300000,0.99);
INSERT INTO "Track" VALUES(142,'Gilehriyaan',36,3,15,'Anu Malik',248000,6944000,0.99);
INSERT INTO "Track" VALUES(143,'Sau Tarah Ke',36,4,16,'Nadeem-Shravan',271000,7588000,0.99);
INSERT INTO "Track" VALUES(144,'Dil Ka Telephone',36,5,17,'Pritam',294000,8232000,0.99);
INSERT INTO "Track" VALUES(145,'Breathless',37,3,15,'Anu Malik',242000,6776000,0.99);
INSERT INTO "Track" VALUES(146,'Mitwa Reprise',37,4,16,'Nadeem-Shravan',265000,7420000,0.99);
INSERT INTO "Track" VALUES(147,'Dil Chahta Hai',37,5,17,'Pritam',288000,8064000,1.29);
INSERT INTO "Track" VALUES(148,'Kajra Re',37,6,18,'A. R. Rahman',311000,8708000,0.99);
INSERT INTO "Track" VALUES(149,'Jiya Re',38,4,16,'Nadeem-Shravan',259000,7252000,0.99);
INSERT INTO "Track" VALUES(150,'Nainowale Ne',38,5,17,'Pritam',282000,7896000,0.99);
INSERT INTO "Track" VALUES(151,'Ishq Wala Love Female',38,6,18,'A. R. Rahman',305000,8540000,0.99);
INSERT INTO "Track" VALUES(152,'Tune Maari Entriyaan',38,7,19,'Jatin-Lalit',328000,9184000,0.99);
INSERT INTO "Track" VALUES(153,'Badtameez Dil',39,5,17,'Pritam',276000,7728000,0.99);
INSERT INTO "Track" VALUES(154,'Lat Lag Gayee',39,6,18,'A. R. Rahman',299000,8372000,1.29);
INSERT INTO "Track" VALUES(155,'Pappu Cant Dance',39,7,19,'Jatin-Lalit',322000,9016000,0.99);
INSERT INTO "Track" VALUES(156,'Ude Dil Befikre',39,8,20,'Vishal-Shekhar',345000,9660000,0.99);
INSERT INTO "Track" VALUES(157,'Namak Ishq Ka',40,6,18,'A. R. Rahman',293000,8204000,0.99);
INSERT INTO "Track" VALUES(158,'Kabira Encore',40,7,19,'Jatin-Lalit',316000,8848000,0.99);
INSERT INTO "Track" VALUES(159,'Darling',40,8,20,'Vishal-Shekhar',339000,9492000,0.99);
INSERT INTO "Track" VALUES(160,'Genda Phool Folk',40,9,21,'Shankar-Ehsaan-Loy',362000,10136000,0.99);
COMMIT;
