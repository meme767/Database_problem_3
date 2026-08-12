BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "Customers" (
	"CustomerID"	integer,
	"Name"	text,
	"Remaining"	integer,
	PRIMARY KEY("CustomerID")
);
CREATE TABLE IF NOT EXISTS "installments" (
	"TransactionID"	INTEGER,
	"Amount"	INTEGER,
	"CustomerID"	INTEGER,
	"Date"	TEXT,
	PRIMARY KEY("TransactionID"),
	FOREIGN KEY("CustomerID") REFERENCES "Customers"("CustomerID")
);
INSERT INTO "Customers" ("CustomerID","Name","Remaining") VALUES (1111,'Hasan',4550),
 (2222,'Hiba',5700),
 (3333,'Mohamad',7200),
 (4444,'Hiba',9500),
 (5555,'Ibrahim',1550),
 (6666,'Ahmad',4650),
 (7777,'Hasan',4250),
 (8888,'Mohamad',NULL),
 (9999,'Ahmad',NULL);
INSERT INTO "installments" ("TransactionID","Amount","CustomerID","Date") VALUES (1,450,1111,'05-OCT-2020'),
 (2,300,2222,'09-NOV-2020'),
 (3,700,1111,'05-JUN-2020'),
 (4,300,3333,'15-OCT-2020'),
 (5,500,4444,'05-NOV-2020'),
 (6,450,5555,'05-NOV-2020'),
 (7,350,6666,'20-JUN-2020'),
 (8,250,7777,'05-NOV-2020'),
 (9,150,6666,'08-JUL-2020'),
 (10,400,5555,'25-NOV-2020'),
 (11,700,2222,'02-OCT-2020');
COMMIT;
