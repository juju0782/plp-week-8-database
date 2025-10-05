# 📚 Library Management System (MySQL Database)

## 📌 Project Overview
This project is a **relational database design and implementation** for a Library Management System using **MySQL**.  
It demonstrates the use of well-structured tables, relationships, and constraints to manage library operations such as book records, authors, members, borrowing activities, fines, and librarians.

---

## 🎯 **Objectives**
- Design a normalized relational database.
- Implement **Primary Key**, **Foreign Key**, **UNIQUE**, and **NOT NULL** constraints.
- Demonstrate **One-to-One**, **One-to-Many**, and **Many-to-Many** relationships.
- Provide a clean `.sql` script to create and populate the database.

---

## 🧱 **Database Schema**
**Database Name:** `library_management`

### Main Tables
| Table          | Description                                              |
|---------------|-----------------------------------------------------------|
| `Members`     | Stores library users' personal information.               |
| `Authors`     | Stores author details.                                   |
| `Books`       | Stores information about books in the library.           |
| `BookAuthors` | Links books and authors (Many-to-Many relationship).     |
| `Borrowings`  | Tracks book loans to members.                            |
| `Librarians`  | Stores librarian information.                            |
| `Fines`       | Tracks fines for overdue borrowed books.                 |

---

## 🧠 **Relationships**
- **One-to-Many**  
  - `Members` → `Borrowings` (One member can borrow many books)
  - `Books` → `Borrowings` (One book can have many borrowing records)

- **Many-to-Many**  
  - `Books` ↔ `Authors` via `BookAuthors` table

- **One-to-One**  
  - `Borrowings` → `Fines` (One borrowing can have at most one fine)

