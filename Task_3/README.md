# Task 3 — SQL Injection on DVWA (Low Security)

> ⚠️ **Scope note:** This exercise was performed exclusively against a local, intentionally vulnerable instance of DVWA (Damn Vulnerable Web Application) running on `localhost` via XAMPP/LAMP. SQL Injection techniques must never be used against systems you do not own or have explicit written authorization to test.

## 1. Environment Setup

### Windows (XAMPP)
1. Install [XAMPP](https://www.apachefriends.org/) and start **Apache** and **MySQL** from the control panel.
2. Clone DVWA into the web root:
   ```
   git clone https://github.com/digininja/DVWA.git C:\xampp\htdocs\dvwa
   ```
3. Copy `config/config.inc.php.dist` → `config/config.inc.php` and set:
   ```php
   $_DVWA['db_server']   = '127.0.0.1';
   $_DVWA['db_database'] = 'dvwa';
   $_DVWA['db_user']     = 'root';
   $_DVWA['db_password'] = '';   // default XAMPP MySQL root has no password
   ```
4. In `php.ini`, confirm `mysqli` and `gd` extensions are enabled; set `allow_url_include = On`.
5. Browse to `http://localhost/dvwa/setup.php` → click **Create / Reset Database**.
6. Log in at `http://localhost/dvwa/login.php` with the default credentials `admin` / `password`.

### Linux (LAMP)
1. `sudo apt install apache2 mysql-server php libapache2-mod-php php-mysqli php-gd`
2. `git clone https://github.com/digininja/DVWA.git /var/www/html/dvwa`
3. Edit `config/config.inc.php` the same way as above, pointing at your local MySQL instance.
4. `sudo systemctl start apache2 mysql`
5. Same `setup.php` → `login.php` flow as above.

### Setting Security Level
- After logging in, open **DVWA Security** in the left-hand menu.
- Select **Low**, click **Submit**.
- Confirm the banner at the top of the page reads "Security Level: low".

## 2. What is SQL Injection?

SQL Injection (SQLi) is a vulnerability that occurs when an application takes user-supplied input and inserts it directly into a SQL query string without properly validating, escaping, or separating it from the query's logic. Because the database cannot tell the difference between "data" and "code" once they've been concatenated together, an attacker can craft input that changes the structure and meaning of the query itself — for example, turning a query that should return one row into one that returns every row in a table, or appending an entirely separate query (`UNION SELECT`) to pull data from other tables the application never intended to expose.

It is one of the oldest and most common web vulnerabilities (it's been on the OWASP Top 10 for nearly two decades) because the underlying mistake — string-building SQL from untrusted input — is easy to make and easy to overlook.

## 3. The Vulnerable Code (DVWA Low)

DVWA's low-security SQL Injection page builds its query like this (simplified):

```php
$id = $_REQUEST['id'];
$query = "SELECT first_name, last_name FROM users WHERE user_id = '$id';";
$result = mysqli_query($GLOBALS["___mysqli_ston"], $query);
```

The `id` parameter — whatever the user types into the "User ID" box — is dropped straight into the query string with no sanitization, no escaping, and no parameter binding. This is the entire vulnerability.

## 4. Exploitation Walkthrough

Navigate to **SQL Injection** in the DVWA menu. The form has a single text field ("User ID:") that normally accepts a number like `1`, `2`, etc.

### Payload 1 — Boolean-based bypass: `' OR '1'='1`

Entered into the User ID field, the resulting query becomes:

```sql
SELECT first_name, last_name FROM users WHERE user_id = '' OR '1'='1';
```

Because `'1'='1'` always evaluates to true, the `OR` clause makes the `WHERE` condition true for **every row** in the `users` table, regardless of the actual `user_id`. Instead of returning one user, the page returns the first and last names of **all users in the database** — a textbook data-exposure result from a single quote and a tautology.

**See:** `screenshots/payload1_result.png`

### Payload 2 — UNION-based extraction: `' UNION SELECT user, password FROM users -- -`

Entered into the field, the query becomes:

```sql
SELECT first_name, last_name FROM users WHERE user_id = '' UNION SELECT user, password FROM users -- -';
```

The trailing `-- -` comments out the rest of the original query (the stray trailing quote), and `UNION SELECT` appends a second, attacker-controlled query whose results are combined with the first. Because the `users` table has a `user` and `password` column, this payload causes the page to display **usernames and password hashes** directly on the page — data that was never meant to be reachable from this form.

**See:** `screenshots/payload2_result.png`

(A third, optional payload — `' UNION SELECT table_name, column_name FROM information_schema.columns WHERE table_name='users' -- -` — can be used to enumerate the table's column names before crafting the UNION SELECT above, demonstrating schema discovery.)

## 5. Why These Payloads Work

Both payloads exploit the same root cause: **user input is concatenated into the SQL string instead of being treated as data.** The single quote (`'`) in the payload closes the string literal the developer intended to wrap the input in, which lets everything after it be interpreted as SQL syntax rather than as a value. From there:

- `OR '1'='1'` manipulates the query's *logic* (the `WHERE` clause).
- `UNION SELECT ...` manipulates the query's *scope* by attaching an entirely separate, attacker-chosen `SELECT` statement.

Because DVWA (Low) performs no input validation, no escaping, and uses string concatenation rather than parameter binding, the database has no way to distinguish the attacker's injected SQL from the application's intended query.

## 6. Data Exposed

| Payload | Data exposed |
|---|---|
| `' OR '1'='1` | First and last names of every user in the `users` table (full table dump instead of one record) |
| `' UNION SELECT user, password FROM users -- -` | Usernames and password hashes for every account in the `users` table |

## 7. How to Fix It (Prevention)

The correct fix is to **never build SQL queries by concatenating untrusted input**. Instead:

1. **Use parameterized queries / prepared statements.** The query structure is sent to the database separately from the data, so user input can never change the query's meaning:
   ```php
   $stmt = $mysqli->prepare("SELECT first_name, last_name FROM users WHERE user_id = ?");
   $stmt->bind_param("s", $id);
   $stmt->execute();
   $result = $stmt->get_result();
   ```
2. **Use an ORM or query builder** that generates parameterized SQL under the hood (e.g., Doctrine, Eloquent, SQLAlchemy).
3. **Apply least privilege** to the database account the web app uses (no access to `information_schema`, no unnecessary table grants) so that even if injection occurs, the blast radius is limited.
4. **Validate and type-check input** (e.g., cast `user_id` to an integer) as defense-in-depth — this should never be the *only* protection, but it helps.
5. **Use a Web Application Firewall (WAF)** as an additional layer, not a replacement for fixing the code.
6. **Hash passwords properly** (e.g., bcrypt/argon2) so that even if a password column is exposed via injection, the values aren't usable in plaintext.

For a deeper technical reference, see PortSwigger's Web Security Academy: https://portswigger.net/web-security/sql-injection