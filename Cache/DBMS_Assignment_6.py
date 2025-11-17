""" 
sudo mysql
password
create database name;
create user
    initially, run this in MySQL before executing the program:
    CREATE USER 'raj1'@'localhost' IDENTIFIED BY 'raj1';
    CREATE DATABASE assignment6;
    GRANT ALL PRIVILEGES ON assignment6.* TO 'raj1'@'localhost';

    create table 
"""

import mysql.connector
import tkinter as tk
from tkinter import messagebox

conn = mysql.connector.connect(
    host="localhost",
    user="raj1",
    password="raj1",
    database="assignment6"
)

cursor = conn.cursor()

def create_table():
    cursor.execute(
        """
            CREATE TABLE IF NOT EXISTS STUDENT(
                ROLL INT PRIMARY KEY AUTO_INCREMENT,
                NAME VARCHAR(100),
                EMAIL VARCHAR(100),
                AGE INT,
                COURSE VARCHAR(100)
            )
        """
    )
    conn.commit()
    messagebox.showinfo("IMPORTANT", "Table created successfully!")

def insert_Record():
    name = name_entry.get()
    email = email_entry.get()
    age = age_entry.get()
    course = course_entry.get()

    if name == "" or email == "" or age == "" or course == "":
        messagebox.showinfo("ERROR", "All fields required!")
        return
    
    cursor.execute(
        "INSERT INTO STUDENT(NAME, EMAIL, AGE, COURSE) VALUES(%s, %s, %s, %s)",
        (name, email, int(age), course)
    )
    conn.commit()
    messagebox.showinfo("Success!", "Record inserted successfully!")
    clear_fields()

def update_record():
    name = name_entry.get()
    email = email_entry.get()
    age = age_entry.get()
    course = course_entry.get()
    id = id_entry.get()

    if name == "" or email == "" or age == "" or course == "" or id == "":
        messagebox.showinfo("ERROR", "All fields required!")
        return
    
    cursor.execute(
        "UPDATE STUDENT SET NAME=%s, EMAIL=%s, AGE=%s, COURSE=%s WHERE ROLL=%s",
        (name, email, int(age), course, int(id))
    )
    conn.commit()
    messagebox.showinfo("Success!", "Record updated successfully!")
    clear_fields()

def delete_record():
    id = id_entry.get()

    if id == "":
        messagebox.showinfo("ERROR", "Roll number required!")
        return
    
    cursor.execute("DELETE FROM STUDENT WHERE ROLL=%s", (int(id),))
    conn.commit()
    messagebox.showinfo("Success!", "Record deleted successfully!")
    clear_fields()

def clear_fields():
    id_entry.delete(0, tk.END)
    course_entry.delete(0, tk.END)
    name_entry.delete(0, tk.END)
    email_entry.delete(0, tk.END)
    age_entry.delete(0, tk.END)

def fetch_all_records():
    cursor.execute("SELECT * FROM STUDENT")
    rows = cursor.fetchall()

    display_box.delete(1.0, tk.END)
    
    if not rows:
        display_box.insert(tk.END, "No records to display!")
        return
    
    for record in rows:
        display_box.insert(
            tk.END,
            f"Roll No: {record[0]} \nName: {record[1]} \nEmail: {record[2]} \nAge: {record[3]} \nCourse: {record[4]}\n\n"
        )

root = tk.Tk()
root.title("Student Management System")
root.resizable(False, False)
root.geometry("800x8000")

tk.Label(root, text="Welcome to student management system!").pack()

tk.Label(root, text="Student roll no.:").pack()
id_entry = tk.Entry(root)
id_entry.pack()

tk.Label(root, text="Student name:").pack()
name_entry = tk.Entry(root)
name_entry.pack()

tk.Label(root, text="Student age:").pack()
age_entry = tk.Entry(root)
age_entry.pack()

tk.Label(root, text="Student email:").pack()
email_entry = tk.Entry(root)
email_entry.pack()

tk.Label(root, text="Student course").pack()
course_entry = tk.Entry(root)
course_entry.pack()

tk.Label(root, text="All records: ").pack()
display_box = tk.Text(root, height=15, width=50)
display_box.pack()

tk.Button(root, text="Create table?", command=create_table, width=50).pack(pady=5)
tk.Button(root, text="Insert record?", command=insert_Record, width=50).pack(pady=5)
tk.Button(root, text="Update record?", command=update_record, width=50).pack(pady=5)
tk.Button(root, text="Delete record?", command=delete_record, width=50).pack(pady=5)
tk.Button(root, text="Show all records?", command=fetch_all_records, width=50).pack(pady=5)

root.mainloop()

cursor.close()
conn.close()
