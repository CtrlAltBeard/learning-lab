# SQL / SQLite 🗄️

Query first, structure second. One small query language, learned through coursework and then immediately put to work in a real database.

## Progress so far

* **HYF week 3**: first SQL — `SELECT` / `FROM` / `WHERE` with comparison operators; 12 select-statement scenarios on a practice site; a local exercise site running a `books` table (add-a-book form, querystring page, cookies).
* **Personal database work** — a SQLite database that backs a running personal pipeline: designed the schema (word, translation, part of speech, added date, review state), insert-per-record, human-corrected rows via `UPDATE`, and a second reference database built from a large XML dictionary file.
* The daily tool for quick fixes: open the database, run one `UPDATE`, close it.

## Code & command reference

### Queries

* `SELECT column FROM table;` — read data.
* `SELECT * FROM table WHERE column = 'value';` — filter. Strings in straight single quotes.
* Operators: `=`, `<`, `>`, `<=`, `>=`, `<>`, `AND`, `OR`, `NOT`.
* `LIKE '%text%'` — pattern match; `%` = any characters.
* `ORDER BY column [ASC|DESC]`, `LIMIT n` — sort and take the top.
* `COUNT(*)`, `GROUP BY column` — aggregate.

### Structure

* `CREATE TABLE words (id INTEGER PRIMARY KEY, word TEXT, meaning TEXT, added_date TEXT, reviewed INTEGER);`
* `INSERT INTO words (word, meaning) VALUES ('krant', 'newspaper');`
* `UPDATE words SET meaning = 'newspaper' WHERE word = 'krant';` — never without a `WHERE`.
* `DELETE FROM words WHERE id = 3;` — same rule, stronger.

### SQLite CLI

* `sqlite3 mydb.db` — open a database file (creates it if missing).
* `.tables` — list tables; `.schema words` — show a table's definition.
* `.headers on` + `.mode column` — readable output.
* `.quit` — leave.

### From Python

* `import sqlite3`; `conn = sqlite3.connect(path)`; `cur = conn.cursor()`; `cur.execute(sql, (value,))` — parameters as a tuple, never string-interpolated.
* `conn.commit()` after writes — commit per record so an interrupted run loses one row, not the run.

## Lessons that stuck

* SQL answers are judged by result rows, not query text — many correct answers exist.
* Smart/curly quotes pasted from chat apps break SQL silently or loudly. Straight single quotes, always.
* One writer at a time for a database file that syncs between machines. Two writers over a syncing folder scramble it.
* The database file itself stays out of git; it's data, not source.
