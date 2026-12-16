# Kare-Kare to English Words Translator

**Developer:** Mohammed Adamu Adam  
**Project category:** NLP / Machine Learning and Predictive Analytics  
**Copyright © 2026 Mohammed Adamu Adam. All Rights Reserved.**

> Developed by Mohammed Adamu Adam — Promoting Kare-Kare Language Preservation Through Artificial Intelligence and Technology.

## Project overview
A PHP/MySQL web dictionary and translation interface based on the supplied `kdataset.xlsx`. The workbook contains one sheet and two columns (`English`, `Karai-karai`), with 199 data rows. Whitespace is normalized in the included CSV export; source vocabulary and mappings are otherwise retained. The dataset contains a duplicate pair and multiple legitimate-looking one-to-many mappings, which this project preserves rather than silently discarding.

## Translation methodology and limitations
The first implementation is dictionary-based. It checks exact Kare-Kare expressions first, then attempts longest-expression matching against dictionary entries for longer input. Ambiguous entries return their recorded English alternatives. Sentence input is therefore a best-effort dictionary phrase composition, **not** a trained machine-translation model and not a guarantee of grammatical English. No machine-learning model is claimed or included because the supplied bilingual word list alone does not establish sentence-aligned training data.

The uploaded workbook labels its language column `Karai-karai`; the project uses Kare-Kare as its display name following the developer's confirmation that this is the intended language. Keep the original workbook as the archival source.

## Technologies
- HTML5, CSS3, JavaScript Fetch API
- PHP 8+ with PDO
- MySQL / MariaDB
- XAMPP for Windows local hosting
- Optional Python/Pandas for future dataset analysis and preprocessing

## Folder structure
- `index.html` — public homepage and translator
- `assets/` — CSS and JavaScript
- `api/translate.php` — exact and phrase dictionary lookup
- `api/suggestions.php` — dictionary suggestions
- `admin/` — login, dashboard, dictionary maintenance and CSV import
- `config/database.php` — database connection settings
- `database/database.sql` — database schema
- `dataset/kdataset_cleaned.csv` — normalized export of the uploaded workbook

## Local installation (XAMPP / Windows)
1. Install XAMPP with Apache, PHP 8+, and MySQL/MariaDB.
2. Copy the `kare-kare-translator` folder into `C:\xampp\htdocs\`.
3. Start Apache and MySQL from the XAMPP Control Panel.
4. Open phpMyAdmin and import `database/database.sql` (or run it in the SQL tab). This creates `kare_kare_translator` and its tables.
5. Open `config/database.php`. Set `DB_HOST`, `DB_NAME`, `DB_USER`, and `DB_PASS` for your local database. The defaults are the usual fresh-XAMPP settings; change them if yours differ.
6. Import the dictionary CSV using the admin import page, or import records with a trusted database import process. The included CSV is `dataset/kdataset_cleaned.csv`.
7. Visit `http://localhost/kare-kare-translator/admin/setup-admin.php`. Create a unique username and a password of at least 12 characters. **Delete `admin/setup-admin.php` from the server immediately after creating the first administrator.**
8. Visit `http://localhost/kare-kare-translator/` to use the translator, and `http://localhost/kare-kare-translator/admin/login.php` for administration.

## Dataset import
The built-in upload page currently accepts CSV with headers exactly `English` and `Karai-karai`, maximum 5 MB. In Excel, use **Save As → CSV UTF-8** before uploading. The included CSV is already prepared from the supplied workbook. Re-imports append records; they do not delete existing rows or deduplicate ambiguous mappings. Review import reports and duplicate entries before repeated imports.

For direct `.xlsx` upload, add PhpSpreadsheet via Composer and implement its reader in `admin/import-dataset.php`; this starter package intentionally avoids assuming that dependency is installed on XAMPP.

## Security notes
- Passwords are stored using `password_hash()` and checked with `password_verify()`.
- PDO prepared statements are used for user-supplied SQL values.
- Admin pages require a session; login regenerates the session ID.
- State-changing admin forms use CSRF tokens.
- Output is HTML-escaped.
- Configure HTTPS, strong database credentials, backups, and server-side upload limits before public deployment. Do not expose `config/database.php` or setup scripts publicly.
- Add rate limiting, audit logging, stronger role management, and production error logging before a public launch.

## Testing checklist
1. Import the database schema and CSV.
2. Confirm dictionary count in the admin dashboard.
3. Search a known dataset item such as `Kara` and confirm the recorded English meaning appears.
4. Search an ambiguous item such as `Cawu` and confirm its recorded alternatives are shown.
5. Try an unknown word and confirm the not-found message appears.
6. Try a multiword phrase and review the unmatched-text notice; phrase composition is not full sentence translation.
7. Confirm translation history is recorded.
8. Confirm logged-out visitors cannot access the dashboard or dictionary manager.
9. Add and delete a test dictionary row in the admin area.
10. Test mobile layout and browser console/network errors.

## Deployment
Use PHP 8+ shared hosting or a VPS with MySQL/MariaDB. Upload the project, create a production database and restricted database user, update credentials outside the public web root where possible, import the schema and CSV, create the first admin, delete setup scripts, enable HTTPS, configure backups and PHP upload limits, and test all routes. Do not publish the admin credentials. A public URL can only be provided after hosting has actually been configured; this package is not deployed.

## Future improvements
- Direct Excel import with PhpSpreadsheet.
- Duplicate review and merge workflow.
- Edit functionality and pagination for dictionary records.
- Better fuzzy suggestions (e.g. Levenshtein distance) and search analytics.
- Verified pronunciation/audio and example sentences where supplied by language experts.
- Sentence-aligned corpus collection and expert evaluation before training a true NLP/MT model.
- User accounts, roles, rate limiting, backups and production monitoring.

## Developer contact
- Mohammed Adamu Adam
- Phone: 08035208366
- Email: shagyadamu@gmail.com
- Social: @shagy_adamu
- LinkedIn: https://www.linkedin.com/in/mohammed-adamu-adam-080252374/

## Quick local preview (without MySQL)

The public translator can now run in a local preview mode using the cleaned CSV dictionary. This lets you test the homepage and word lookup before setting up MySQL.

### Windows
1. Extract the project folder.
2. Double-click `run_local.bat` (requires XAMPP/PHP or PHP on your PATH).
3. Open `http://127.0.0.1:8000/` if it does not open automatically.
4. Try the supplied dictionary examples: `Kara`, `Guye`, `Yasi`, `Taimako`, or `Na nasikau`.
5. Keep the command window open while testing. Close it to stop the server.

In preview mode, translations read directly from `dataset/kdataset_cleaned.csv`; translation history is written best-effort to `dataset/translation_history.jsonl`. The administrator area and persistent dictionary management still require the MySQL database to be configured and imported as described below.

### Preview validation performed
- Homepage responds successfully over the PHP development server (HTTP 200).
- Translation API successfully returns dataset-backed results for `Kara` → `Hi`, `Guye` → `Run`, `Yasi` → `Fire`, and `Na nasikau` → `I see / I looked`.
- Unknown input returns a clear not-found response.
- PHP syntax checks passed for the translation endpoint and the checked administrator pages.
- This is a local functional check, not a claim of full browser, MySQL, security, or production deployment testing.
