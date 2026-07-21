# Xpedia Flight Booking — Full Stack (replicated from akellorich/myxpedia)

This is a full-stack replica of https://github.com/akellorich/myxpedia, rebuilt
against your own 13-table schema and stored procedures instead of the original
repo's raw SQL. Same architecture: PDO wrapper in `models/db.php`, one
model + controller pair per table, Bootstrap/jQuery pages that talk to the
controllers over AJAX and render JSON.

## 1. Set up the database

Run these two files **in order** against a MySQL/MariaDB server, exactly as
their headers say ("run this entire file in one go"):

```
database/01_create_all_tables.sql
database/02_create_all_procedures.sql
```

Note: I fixed one bug in `02_create_all_procedures.sql` — `sp_Flight_Get` and
`sp_Flight_Filter` originally aliased the destination-city join as `DESC`,
which is a reserved MySQL keyword regardless of case and would throw a syntax
error. It's renamed to `dstC` here.

The tables script creates a schema with no `CREATE DATABASE` statement, so
create/select the database first, e.g.:

```sql
CREATE DATABASE expediaflightbooking;
USE expediaflightbooking;
SOURCE database/01_create_all_tables.sql;
SOURCE database/02_create_all_procedures.sql;
```

## 2. Configure the connection

`models/db.php` connects with:

```php
servername   = "localhost"
databasename = "expediaflightbooking"
username     = "root"
password     = ""
```

Edit those five lines in `connect()` to match your environment.

## 3. Run it

Drop the `myxpedia/` folder into your PHP web root (needs PHP 7.4+ with
`pdo_mysql` enabled) and open `index.php` (redirects to `dashboard.php`).
No `composer install` or build step needed — jQuery/Bootstrap/Font Awesome
load from CDN.

## Structure

```
models/         db.php + one *Model class per table (calls your sp_* procs)
controllers/    one AJAX endpoint per table (action=save|get|delete|filter|check)
js/             common.js (shared helpers), navigation.js (nav bar), one script per table
css/xpedia.css  small stylesheet layered on top of Bootstrap
database/       your two SQL files (01 tables, 02 procedures)
*.html          one CRUD page per table (list + add/edit modal)
dashboard.php   landing page linking to all modules
index.php       redirects to dashboard.php
```

## Notes / things worth knowing

- **Airline logos**: `sp_Airline_Save` takes a 3rd `AirlineLogo` blob param, so
  the Airline page saves the name first (via `sp_Airline_SaveDetails` for
  edits, or `sp_Airline_Save` with a null logo for new rows), then uploads a
  logo separately as multipart form data if you pick a file. `getlogo`
  streams the blob back as an image.
- **Dropdowns**: any field that's a foreign key (e.g. City's Country, Flight's
  Airport/City/Airline) is populated by calling that entity's own `get`
  action on page load.
- **Cascading dependencies**: delete order matters because of your foreign
  keys — e.g. you can't delete a Country that still has Cities, or a Flight
  that has FlightBookings. The procedures don't cascade, so those deletes
  will fail at the database level; the UI just shows a generic error in that
  case. Let me know if you'd like friendlier "this is still in use" messaging.
- I did not have access to the original repo's `city.html`/`country.js`
  contents beyond `country.html`, so the HTML/JS here follows that one
  file's pattern consistently across all 13 modules rather than being a
  byte-for-byte copy of files I couldn't read.
