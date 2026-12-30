-- SQLite-3.54 uniprot.db-> .schema
-- CREATE TABLE SWISSENTRY (
-- 	accnumber VARCHAR(10) NOT NULL,
-- 	id VARCHAR(25) NOT NULL,
-- 	lastupd DATE NOT NULL DEFAULT CURRENT_DATE,
-- 	description VARCHAR(1000),
-- 	seq TEXT NOT NULL,
-- 	molweight NUMERIC(9,0) NOT NULL,
-- 	PRIMARY KEY (accnumber),
-- 	UNIQUE (id)
-- );
-- CREATE TABLE ACCNUMBERS (
-- 	main_accnumber VARCHAR(10) NOT NULL,
-- 	accnumber VARCHAR(10) NOT NULL,
-- 	PRIMARY KEY (main_accnumber,accnumber),
-- 	FOREIGN KEY (main_accnumber) REFERENCES SWISSENTRY (accnumber)
-- 		ON DELETE CASCADE ON UPDATE CASCADE
-- );



-- 0. Retrieve the first 10 registries

SELECT * FROM SWISSENTRY LIMIT 10;

-- 1. Retrieve an entry using its primary accession number

SELECT *
FROM SWISSENTRY
WHERE accnumber = 'Q6MTD4';

-- 2. Retrieve entries with a molecular weight between 30,000 and 90,000
-- BETWEEN includes both boundary values.

SELECT *
FROM SWISSENTRY
WHERE molweight >= 30000
AND molweight <= 90000;

SELECT count(accnumber)
FROM SWISSENTRY
WHERE molweight >= 30000
AND molweight <= 90000;

SELECT *
FROM SWISSENTRY
WHERE molweight BETWEEN 30000 AND 90000;

SELECT COUNT(accnumber)
FROM SWISSENTRY
WHERE molweight BETWEEN 30000 AND 90000;


-- 3. Retrieve entries whose description contains the word "kinase"
-- This searches for `kinase` anywhere in the description. SQLite's default `LIKE` behavior is case-insensitive for ASCII characters.

SELECT *
FROM SWISSENTRY
WHERE description LIKE '%kinase%';

SELECT count(accnumber)
FROM SWISSENTRY
WHERE description LIKE '%kinase%';


-- ## Aggregate queries

-- 4. Count the total number of UniProt entries
-- COUNT(), returns the total number of entries.

SELECT COUNT(*) AS total_entries
FROM SWISSENTRY;

-- 5. Count UniProt entries with sequences longer than 300 amino acids
-- LENGTH(), returns the number of characters in the sequence.

SELECT COUNT(*) AS entries_over_300_amino_acids
FROM SWISSENTRY
WHERE LENGTH(seq) > 300;

-- 6. Calculate the average sequence length

SELECT AVG(LENGTH(seq)) AS average_sequence_length
FROM SWISSENTRY;

-- 7. Find the maximum sequence length

SELECT MAX(LENGTH(seq)) AS maximum_sequence_length
FROM SWISSENTRY;

-- 8. Retrieve the identifier of the protein with the longest sequence

SELECT id
FROM SWISSENTRY
ORDER BY LENGTH(seq) DESC
LIMIT 1;

-- 9. Calculate the number of accession numbers associated with each entry
-- Since the `ACCNUMBERS` table stores the main accession number and its associated accession numbers, you can use:

SELECT
    main_accnumber,
    COUNT(accnumber) AS accession_number_count
FROM ACCNUMBERS
GROUP BY main_accnumber;

-- ## Summary of all queries

-- | Requirement                   | SQL function / operation |
-- | ----------------------------- | ------------------------ |
-- | Search by accession number    | `WHERE`                  |
-- | Molecular weight range        | `BETWEEN`                |
-- | Description contains kinase   | `LIKE`                   |
-- | Total number of entries       | `COUNT()`                |
-- | Sequences longer than 300     | `LENGTH()` + `COUNT()`   |
-- | Average sequence length       | `AVG()`                  |
-- | Maximum sequence length       | `MAX()`                  |
-- | Protein with longest sequence | `ORDER BY` + `LIMIT`     |
-- | Accession numbers per entry   | `GROUP BY` + `COUNT()`   |

