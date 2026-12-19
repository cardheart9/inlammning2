-- YH 2025 Victor

-- tar bort db om den finns redan
DROP DATABASE IF EXISTS bokhandel;

-- skapar databasen
CREATE DATABASE bokhandel ;

-- använder databasen
USE bokhandel ;

-- skapar kund tabel
CREATE table Kunder (
KundID INT AUTO_INCREMENT PRIMARY KEY, -- primary key = säger att varje rad ska ha unikt nummer och inte tomt medans auto_incriment lägger ny unikt nummer för varje ny rad som blir inserted
Namn   VARCHAR(100),
Epost VARCHAR(100),
Adress VARCHAR(100),
telefon VARCHAR(20)
);

-- skapar bocker tabel
create table Bocker (
ISBN VARCHAR(20) PRIMARY KEY, -- behöver inte auto increment eftersom isbn fixar själv nummer som är unika
titel VARCHAR(255),
forfattare VARCHAR(100),
pris DECIMAL (10,2),
lagerstatus INT
);

-- skapar beställningar tabellen
create table bestallningar  (
Ordernummer INT AUTO_INCREMENT PRIMARY KEY,
Datum DATE,
Totalbelopp DECIMAL(10,2),
KundID INT,
FOREIGN KEY (KundID) REFERENCES Kunder(KundID) -- kundid INT förvarar datan som kommer från kunder tabellen. 
);

-- Skapar tabelen för orderrad
CREATE TABLE Orderrader (
Ordernummer INT,
ISBN VARCHAR(20),
Antal INT,
RadID INT AUTO_INCREMENT PRIMARY KEY,
FOREIGN KEY (Ordernummer) REFERENCES bestallningar (Ordernummer),   -- foreignkey (egen kolumn) references peka på tabel ( peka på kolumn) 
FOREIGN KEY (ISBN) REFERENCES Bocker (ISBN) 					    -- eftersom vi inte vet orderrnummer och hur många (finns inte datan i denna tabellen)  så pekar vi på de stället de finns
                                                                    -- foreign key säger bara till om de finns nåt att hämta och ordernummer inte förvarar datan
);

-- insert 
-- måste vara i ordning för att foreign keys tar data från nån annan så datan visas, om en tabel tar info från nån annan så måste target tabellen va först för att host tabellen ska få visa sin data
-- dom tabellerna som inte har foreign keys i sig behöver inte vara i ordning 

INSERT INTO Kunder (Namn, Epost, Adress, Telefon)
	VALUES
		  ("charlie", "charlie22@gmail.com", "banangatan", "0735223482"),
          ("kalle", "kalle22@gmail.com", "vasagatan", "0735023482"),
          ("yasmin", "yasmin22@gmail.com", "ägggatan", "0735253489");
    

INSERT INTO Bocker (ISBN, titel, forfattare, pris, lagerstatus)
	VALUES
		  ('192837', 'jordenrunt', 'jules verne', 150, 1), -- inga apostråfer på siffror
		  ('125280', 'dune', 'bob saget', 300, 2),
		  ('169216', 'karlmarx', 'engels', 500, 7);
          
INSERT INTO bestallningar (Datum, Totalbelopp, KundID)
    VALUES
		 ('2025-08-18', 150, 1),
         ('2025-08-19', 600, 2),
         ('2025-08-22', 1500, 3);

INSERT INTO Orderrader (Ordernummer, ISBN, Antal)
    VALUES
    (1, '192837', 1),
    (2, '125280', 2),
    (3, '169216', 3);

-- select 
SELECT * FROM Kunder;


-- moment 1: mer testdata
-- olle har ingen beställning, charlie får 3 stycken (behövs för left join och having)
INSERT INTO Kunder (Namn, Epost, Adress, Telefon)  -- insert into = lägg till ny rad i Kunder, parentesen = kolumnerna som fylls i
	VALUES ("olle", "olle22@gmail.com", "kungsgatan", "0735999999");  -- values = värdena i samma ordning som kolumnerna, kundid fixas av auto_increment (olle = 4)

INSERT INTO bestallningar (Datum, Totalbelopp, KundID)  -- lägg till nya rader i bestallningar
    VALUES  -- values = värdena, en parentes = en ny beställning
         ('2025-08-23', 300, 1),  -- datum, belopp 300, kundid 1 = charlie (ordernummer 4 fixas av auto_increment)
         ('2025-08-24', 500, 1);  -- charlie igen (ordernummer 5)

INSERT INTO Orderrader (Ordernummer, ISBN, Antal)  -- lägg till rader i Orderrader = vilka böcker som är i en beställning
    VALUES  -- values = värdena
    (4, '125280', 1),  -- beställning 4 har 1 st bok med isbn 125280 = dune
    (5, '169216', 1);  -- beställning 5 har 1 st bok med isbn 169216 = karlmarx

-- moment 2: hämta, filtrera, sortera
SELECT * FROM Kunder;  -- select = visa, * = alla kolumner, from = från vilken tabell
SELECT * FROM bestallningar;  -- visar alla rader och kolumner i bestallningar

SELECT * FROM Kunder WHERE Namn = "charlie";  -- where = filtrera, visar bara raderna där Namn är charlie
SELECT * FROM Kunder WHERE Epost = "kalle22@gmail.com";  -- where = visar bara raden där Epost är kalles

SELECT * FROM Bocker ORDER BY pris;  -- order by = sortera, efter kolumnen pris, lägst först

-- moment 3: ändra och ta bort
UPDATE Kunder  -- update = ändra befintliga rader i tabellen Kunder
SET Epost = "charlie.ny@gmail.com"  -- set = vilken kolumn som ändras och vilket nytt värde den får
WHERE KundID = 1;  -- where = vilken rad som ändras (kundid 1 = charlie), utan where ändras alla rader

START TRANSACTION;  -- start transaction = börja ett läge där ändringar går att ångra
DELETE FROM Kunder  -- delete from = ta bort rader från Kunder
WHERE KundID = 4;  -- where = vilken rad som tas bort, kundid 4 = olle (hela raden)
ROLLBACK;  -- rollback = ångra allt sen start transaction, olle finns kvar

-- moment 4: join och group by
SELECT * FROM Kunder  -- visa alla kolumner, börja med tabellen Kunder
INNER JOIN bestallningar ON Kunder.KundID = bestallningar.KundID;  -- inner join = koppla ihop med bestallningar, on = kopplas när kundid är samma, bara kunder som har beställt visas (olle syns inte)
-- visar bara kunder med bestälnningar

SELECT * FROM Kunder  -- visa alla kolumner, börja med tabellen Kunder
LEFT JOIN bestallningar ON Kunder.KundID = bestallningar.KundID;  -- left join = alla kunder visas, även olle som inte har beställt, hans beställningskolumner blir NULL (tomt)
-- visar alla kunder med beställningar + dom kundr som inte har beställningar (visar null)

SELECT KundID, COUNT(*)  -- visa kundid och count(*) = antal rader
FROM bestallningar  -- från tabellen bestallningar
GROUP BY KundID;  -- group by = samla raderna med samma kundid i en grupp, count räknar raderna i varje grupp

SELECT KundID, COUNT(*)  -- visa kundid och antal rader
FROM bestallningar  -- från tabellen bestallningar
GROUP BY KundID  -- samla raderna med samma kundid
HAVING COUNT(*) > 2;  -- having = filtrerar grupperna efter group by, visar bara dom med mer än 2 beställningar (charlie)

-- moment 5: index, constraint och triggers
CREATE INDEX idx_epost ON Kunder(Epost);  -- create index = skapar ett register på kolumnen Epost så sökning går snabbare, idx_epost = namnet

ALTER TABLE Bocker ADD CHECK (pris > 0);  -- alter table = ändra tabellen, add check = lägg till regel, pris måste vara över 0

CREATE TABLE kund_logg (  -- create table = skapar ny tabell där loggen sparas
LoggID INT AUTO_INCREMENT PRIMARY KEY,  -- unikt nummer för varje loggrad, räknas upp automatiskt
KundID INT  -- vilken kund som lades till (INT = heltal)
);

-- create triggers = skapar regel
-- after insert = när
-- for each.. = vad den gör
-- NEW = den nya raden som lades till

CREATE TRIGGER efter_ny_kund  -- create trigger = skapar en regel som körs automatiskt, efter_ny_kund = namnet
AFTER INSERT ON Kunder  -- after insert on = körs efter att en ny rad lagts till i Kunder
FOR EACH ROW INSERT INTO kund_logg (KundID) VALUES (NEW.KundID);  -- for each row = för varje ny rad, sparar nya kundens id (NEW.KundID) i kund_logg

CREATE TRIGGER efter_orderrad  -- skapar en regel som heter efter_orderrad
AFTER INSERT ON Orderrader  -- körs efter att en ny rad lagts till i Orderrader
FOR EACH ROW UPDATE Bocker SET lagerstatus = lagerstatus - NEW.Antal WHERE ISBN = NEW.ISBN;  -- för varje ny orderrad: lagerstatus minskar med antalet (NEW.Antal), where = bara på boken med samma isbn

-- testar triggers
INSERT INTO Kunder (Namn, Epost, Adress, Telefon)  -- lägger till ny kund så triggern efter_ny_kund körs
	VALUES ("nils", "nils22@gmail.com", "torget", "0735888888");

INSERT INTO Orderrader (Ordernummer, ISBN, Antal)  -- lägger till ny orderrad så triggern efter_orderrad körs
	VALUES (4, '125280', 1);  -- 1 st dune, lagret på dune ska gå från 2 till 1

SELECT * FROM kund_logg;  -- visar loggen, nils ska finnas där (olle inte, han lades till före triggern)
SELECT * FROM Bocker;  -- visar böckerna, dune ska ha lagerstatus 1

-- moment 6: backup och restore, 
-- backup: mysqldump -u root -p --set-gtid-purged=OFF --databases bokhandel > "%USERPROFILE%\Documents\bokhandel backup.sql"
-- mysqldump = sparar hela databasen i en sql-fil
-- restore (kör drop database bokhandel; i workbench först): mysql -u root -p < "%USERPROFILE%\Documents\bokhandel backup.sql"


-- köra i workbench för att testa backup funkar
-- DROP DATABASE bokhandel;

-- USE bokhandel;
-- SELECT * FROM Kunder;
-- SELECT * FROM kund_logg;
-- SELECT * FROM Bocker;
