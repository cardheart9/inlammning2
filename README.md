# Inlämmnings uppgift 2 bokhandel

Victor Khatibi YH25

Detta är min inlämning för uppgift 2. Den bygger vidare på databasen från uppgift 1 (Bocker, Kunder, Bestallningar och Orderrader).  
Ny tabell är kund_logg, där en trigger sparar KundID när en ny kund läggs till.

I SQL-filen finns:

- testdata, SELECT, UPDATE, DELETE och ROLLBACK  
- JOIN, GROUP BY och HAVING  
- index, CHECK och två triggers  
- backup och restore  

Backupen finns i bokhandel backup.sql.


Reflektion

Design – fyra tabeller så att samma uppgifter inte upprepas. Orderrader är egen tabell för att en beställning kan ha flera böcker.

Annorlunda – jag skulle spara priset i Orderrader, annars blir gamla beställningar fel om en boks pris ändras.

100 000 kunder – sökningar blir långsammare eftersom MySQL läser alla rader, och JOIN och GROUP BY blir tyngre.

Optimering – index på epost (finns redan), index på namn om man söker ofta på det, och epost UNIQUE. Inte för många index, för det gör INSERT långsammare.
