-- B3 final assignment queries (cleaned up from eindopracht.txt).
-- Parameters are set once at the top; change them to re-run other cases.

SET @klantnr = 5;
SET @bestemmingcode = 'RABAT';
SET @reisnr = 21;

-- a. Overzicht van alle reizen die een klant gemaakt heeft.
-- Handig voor het aanbieden van een nieuw reisprogramma.
SELECT
    k.Klantnr,
    k.Naam,
    b.Boekingnr,
    b.Boekdatum,
    r.Reisnr,
    r.Bestemmingcode,
    r.Vertrekdatum,
    r.Aantal_dagen,
    r.Prijs_per_persoon
FROM klant AS k
INNER JOIN boeking AS b ON b.Klantnr = k.Klantnr
INNER JOIN reis AS r ON r.Reisnr = b.Reisnr
WHERE k.Klantnr = @klantnr;

-- b. Wie is allemaal op een bepaalde bestemming geweest?
-- Handig voor reclamedoeleinden.
SELECT DISTINCT
    k.Klantnr,
    k.Naam,
    k.Woonplaats,
    r.Reisnr
FROM bestemming AS bst
INNER JOIN reis AS r ON r.Bestemmingcode = bst.Bestemmingcode
INNER JOIN boeking AS b ON b.Reisnr = r.Reisnr
INNER JOIN klant AS k ON k.Klantnr = b.Klantnr
WHERE bst.Bestemmingcode = @bestemmingcode;

-- c. Wie gaat er met een bepaalde reis mee? (handig voor de buschauffeur)
SELECT
    r.Reisnr,
    r.Vertrekdatum,
    r.Aantal_dagen,
    k.Klantnr,
    k.Naam,
    k.Adres,
    k.Postcode,
    k.Woonplaats
FROM reis AS r
INNER JOIN boeking AS b ON b.Reisnr = r.Reisnr
INNER JOIN klant AS k ON k.Klantnr = b.Klantnr
WHERE r.Reisnr = @reisnr;
