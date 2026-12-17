-- Remove the "New releases" note from RecordLibrary.Comments (requested by David 2026-12-16).
-- Run on prod:  sudo mysql -t wpkn_library < /opt/wpkn-record-library/migration/cleanup/2026_12_16_remove_new_releases_comment.sql
--
-- Removes only the phrase "New releases" (any capitalization) plus a following period
-- and spaces. Any other text in the field is kept, e.g.
--   "New releases. Debut album"                  -> "Debut album"
--   "New Releases. Local"                        -> "Local"   (local-artist flag kept)
--   "Reworking of Miles & Trane. New releases."  -> "Reworking of Miles & Trane."
--   "New Releases. "                             -> NULL      (nothing left)
-- All MediaTypes and Statuses. Safe to re-run: a second run finds 0 rows.

SELECT COUNT(*) AS rows_to_change
FROM RecordLibrary WHERE Comments REGEXP 'new releases';

-- Preview: every distinct before -> after.
SELECT Comments AS before_value,
       NULLIF(TRIM(REGEXP_REPLACE(Comments, 'new releases\\.?[[:space:]]*', '', 1, 0, 'i')), '') AS after_value,
       COUNT(*) AS n
FROM RecordLibrary WHERE Comments REGEXP 'new releases'
GROUP BY Comments ORDER BY n DESC, Comments;

START TRANSACTION;
UPDATE RecordLibrary
SET Comments = NULLIF(TRIM(REGEXP_REPLACE(Comments, 'new releases\\.?[[:space:]]*', '', 1, 0, 'i')), '')
WHERE Comments REGEXP 'new releases';
SELECT ROW_COUNT() AS rows_updated;
COMMIT;

SELECT COUNT(*) AS rows_still_matching_should_be_0
FROM RecordLibrary WHERE Comments REGEXP 'new releases';
