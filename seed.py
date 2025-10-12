import psycopg2
from faker import Faker
import random


fake = Faker()


conn = psycopg2.connect(
    dbname="student_db",
    user="postgres",
    password="1234",  
    host="localhost",
    port="5432"
)
cur = conn.cursor()


group_ids = []
print("🔧 Створюємо групи...")
for i in range(3):
    cur.execute("INSERT INTO groups (name) VALUES (%s) RETURNING id;", (f"Group {i+1}",))
    group_ids.append(cur.fetchone()[0])


teacher_ids = []
print("👨‍🏫 Створюємо викладачів...")
for _ in range(5):
    cur.execute("INSERT INTO teachers (full_name) VALUES (%s) RETURNING id;", (fake.name(),))
    teacher_ids.append(cur.fetchone()[0])


subject_ids = []
print("📚 Створюємо предмети...")
for i in range(8):
    cur.execute("INSERT INTO subjects (name, teacher_id) VALUES (%s, %s) RETURNING id;",
                (f"Subject {i+1}", random.choice(teacher_ids)))
    subject_ids.append(cur.fetchone()[0])


student_ids = []
print("🧑‍🎓 Створюємо студентів...")
for _ in range(50):
    cur.execute("INSERT INTO students (full_name, group_id) VALUES (%s, %s) RETURNING id;",
                (fake.name(), random.choice(group_ids)))
    student_ids.append(cur.fetchone()[0])


print("📝 Створюємо оцінки...")
for student_id in student_ids:
    for _ in range(random.randint(15, 20)):
        cur.execute("INSERT INTO grades (student_id, subject_id, grade, date_received) VALUES (%s, %s, %s, %s);",
                    (
                        student_id,
                        random.choice(subject_ids),
                        random.randint(4, 10),
                        fake.date_between(start_date='-6m', end_date='today')
                    ))


conn.commit()
cur.close()
conn.close()
print("✅ Готово! Дані успішно вставлені.")