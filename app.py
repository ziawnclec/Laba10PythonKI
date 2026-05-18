import psycopg2 # type: ignore
from tabulate import tabulate # type: ignore

conn = psycopg2.connect(
    host="localhost",
    database="bugs_db",
    user="user",
    password="password"
)

cur = conn.cursor()

def print_query(title, query, params=None):
    print(f"\n=== {title} ===")
    cur.execute(query, params or ())
    rows = cur.fetchall()
    colnames = [desc[0] for desc in cur.description]
    print(tabulate(rows, headers=colnames, tablefmt="grid"))

# 1. Критичні помилки
print_query(
    "Critical bugs",
    "SELECT * FROM bugs WHERE severity='critical' ORDER BY bug_id"
)

# 2. Кількість помилок по рівню
print_query(
    "Count by severity",
    "SELECT severity, COUNT(*) FROM bugs GROUP BY severity"
)

# 3. Вартість виправлення
print_query(
    "Fix cost",
    """
    SELECT f.fix_id, b.bug_id, f.duration * f.cost_per_day AS total_cost
    FROM fixes f
    JOIN bugs b ON f.bug_id = b.bug_id
    """
)

# 4. Параметризований запит
source = 'user'
print_query(
    "Bugs by source",
    "SELECT * FROM bugs WHERE source=%s",
    (source,)
)

# 5. Кількість по джерелу
print_query(
    "Count by source",
    "SELECT source, COUNT(*) FROM bugs GROUP BY source"
)

# 6. Перехресний запит
print_query(
    "Cross tab",
    """
    SELECT p.last_name,
           COUNT(CASE WHEN b.severity='critical' THEN 1 END) AS critical,
           COUNT(CASE WHEN b.severity='important' THEN 1 END) AS important,
           COUNT(CASE WHEN b.severity='minor' THEN 1 END) AS minor
    FROM fixes f
    JOIN programmers p ON f.programmer_id = p.programmer_id
    JOIN bugs b ON f.bug_id = b.bug_id
    GROUP BY p.last_name
    """
)

cur.close()
conn.close()
