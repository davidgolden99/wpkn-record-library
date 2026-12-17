-- New digital (DM) releases, batch 2026-12-12: 29 albums.
-- Source: /Volumes/Golden_Red/WPKN Library New Releases/2026_12_12_albums.csv
--         (Genre/Style hand-edited by David) plus 4 albums read from WAV tags / one-sheets.
-- Run on prod:  sudo mysql wpkn_library < /opt/wpkn-record-library/migration/new_releases/2026_12_12_new_releases.sql
--
-- Safe to re-run: an album already in the library as DM (same Artist + Title) is skipped,
-- and so is any row whose Genre isn't on the approved list. Each skip is reported.
-- LibraryNumber = next DM numbers after the current max, in artist order.
-- MediaType 4 (DM), Status 1 (Available), Section NULL (DM has no shelf).

CREATE TEMPORARY TABLE nr (
  seq INT PRIMARY KEY,
  Artist VARCHAR(255), Title VARCHAR(255), Genre VARCHAR(50), Style VARCHAR(255),
  Label VARCHAR(100), ReleaseYear INT, ReleaseDate DATE
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO nr (seq, Artist, Title, Genre, Style, Label, ReleaseYear, ReleaseDate) VALUES
  (1, 'Billy Bragg & Wilco', 'Mermaid Avenue: The Complete Sessions', 'Alternative', 'Americana', 'Craft Recordings, Concord', 2026, '2026-12-11'),
  (2, 'BILTEEZ, Ester Rada, Daniel Zamir, Michael Meital', 'BILTEEZ', 'Alternative', 'Indie rock & pop', 'Universal Music Israel', 2026, '2026-11-02'),
  (3, 'Brandon Sanders', 'The Game Changer', 'Jazz', NULL, 'Savant Records', 2026, '2026-11-04'),
  (4, 'Brownie McGhee', 'Brownie''s Blues (Remastered 2026)', 'Blues', NULL, 'Craft Recordings, Concord', 2026, '2026-12-06'),
  (5, 'Charles Brackeen', 'Rhythm X', 'Jazz', 'Free jazz, avant-garde jazz, post-bop', 'Mack Avenue/Strata-East', 2026, NULL),
  (6, 'Diana Krall', 'The Look Of Love (25th Anniversary Edition)', 'Jazz', NULL, 'Verve Records', 2026, '2026-11-20'),
  (7, 'Diana Silvers', 'Daughter of Sorts', 'Americana', NULL, 'Capitol Records', 2026, '2026-11-13'),
  (8, 'Gary Bartz NTU Troop', 'I''ve Known Rivers And Other Bodies (Remastered 2026 / Live At The Montreux Jazz Festival, Montreux, CHE / July 7, 1973)', 'Jazz', NULL, 'Craft Recordings, Concord', 2026, '2026-11-13'),
  (9, 'Gillian Welch & Dave Rawlings', 'The Hickory Show', 'Americana', NULL, 'Acony', 2026, '2026-11-03'),
  (10, 'Grace Graber', 'Grace Graber Catalog', 'Alternative', 'Christian pop-punk', 'Wings Music Group', 2026, '2026-12-11'),
  (11, 'Joan Watson-Jones', 'Love Sings', 'Jazz', NULL, 'Eye of Samantha Productions LLC', 2026, '2026-12-09'),
  (12, 'Joe Henderson Quintet', 'At The Lighthouse: If You''re Not Part Of The Solution, You''re Part Of The Problem (Deluxe Edition / Live at The Lighthouse, Hermosa Beach, CA / September 1970)', 'Jazz', NULL, 'Craft Recordings, Concord', 2026, '2026-12-04'),
  (13, 'Keith Jarrett', 'Roma', 'Jazz', NULL, 'ECM', 2026, '2026-11-06'),
  (14, 'Kim Cameron', 'No Regrets', 'Dance-Pop', NULL, 'Side FX Partners', 2026, '2026-11-27'),
  (15, 'Lenora Zenzalai Helm & Tribe Jazz Orchestra', 'For the Love of Big Band', 'Jazz', NULL, 'Zenzalai Music', 2023, '2023-12-24'),
  (16, 'Linda Ronstadt, Ann Savoy', 'Adieu False Heart', 'Americana', NULL, 'HighTone Records, Craft Recordings, Concord', 2026, '2026-11-20'),
  (17, 'Margo Price', 'Days Of Unrest', 'Americana', 'Outlaw country', 'Loma Vista, Concord', 2026, '2026-07-03'),
  (18, 'Miles Davis', 'Copenhagen Live 1969', 'Jazz', NULL, NULL, 2026, NULL),
  (19, 'Natalie Jean', 'The Things We Carry', 'Americana', 'Pop, jazz, R&B/soul', 'Natalie Jean Music', 2026, '2026-12-02'),
  (20, 'Pennan Brae', 'Rock Drops', 'Rock', 'indie, retro', 'Celluloid FM Records', 2026, '2026-12-07'),
  (21, 'Pete Rodríguez', 'Now! (Remastered 2026)', 'Latin', 'Boogaloo', 'Fania, Concord', 2026, '2026-11-13'),
  (22, 'Primary Influences', 'Primary Influences', 'Jazz', NULL, 'Cellar', 2026, NULL),
  (23, 'Primo Y Beebe', 'Dos Compadres', 'Latin', 'Ranchera and Conjunto', 'Freedom', 2026, '2026-12-01'),
  (24, 'Shamek Farrah', 'First Impressions (Deluxe Edition)', 'Jazz', 'Spiritual jazz, soul jazz, post-bop', 'Mack Avenue/Strata East', 2026, '2026-11-27'),
  (25, 'Sharon Lia Band', 'EXPANSE', 'Rock', 'Alt, symphonic, prog', 'Sharrick Records', 2026, '2026-12-08'),
  (26, 'Sonny Terry', 'Sonny''s Story (Remastered 2026)', 'Blues', NULL, 'Craft Recordings, Concord', 2026, '2026-12-06'),
  (27, 'The Rolling Stones', 'Foreign Tongues, Loose Lips', 'Rock', NULL, 'Capitol Records', 2026, '2026-11-30'),
  (28, 'Various Artists', 'ALEGRE RECORDS: THE LATIN SOUND OF NEW YORK (1961-1975) (Remastered 2026)', 'Latin', NULL, 'Craft Recordings, Concord', 2026, '2026-11-13'),
  (29, 'Zoë Pete Ford', 'One Of The Guys', 'Rock', 'Punkabilly', 'Carsick Loser, Silk Tree', 2026, '2026-11-27');

SELECT 'SKIP: already in library' AS note, n.Artist, n.Title
FROM nr n WHERE EXISTS (SELECT 1 FROM RecordLibrary r
                        WHERE r.MediaType = 4 AND r.Artist = n.Artist AND r.Title = n.Title);
SELECT 'SKIP: Genre not on approved list' AS note, n.Artist, n.Title, n.Genre
FROM nr n WHERE n.Genre NOT IN (SELECT Genre FROM Genre);

START TRANSACTION;
SELECT COALESCE(MAX(LibraryNumber), 0) INTO @base
FROM RecordLibrary WHERE MediaType = 4 FOR UPDATE;

INSERT INTO RecordLibrary
  (LibraryNumber, MediaType, Status, Artist, Title, Genre, Style, ReleaseYear, ReleaseDate, Label, Section)
SELECT @base + ROW_NUMBER() OVER (ORDER BY n.seq), 4, 1,
       n.Artist, n.Title, n.Genre, n.Style, n.ReleaseYear, n.ReleaseDate, n.Label, NULL
FROM nr n
WHERE n.Genre IN (SELECT Genre FROM Genre)
  AND NOT EXISTS (SELECT 1 FROM RecordLibrary r
                  WHERE r.MediaType = 4 AND r.Artist = n.Artist AND r.Title = n.Title)
ORDER BY n.seq;

SELECT ROW_COUNT() AS rows_inserted, @base + 1 AS first_library_number;
COMMIT;

SELECT r.ID, r.LibraryNumber, r.Artist, r.Title, r.Genre, r.Label, r.ReleaseDate
FROM RecordLibrary r
WHERE r.MediaType = 4 AND r.LibraryNumber > @base
ORDER BY r.LibraryNumber;

DROP TEMPORARY TABLE nr;
