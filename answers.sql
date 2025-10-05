-- Library Management System Database
-- Description: Relational database schema with constraints and relationships

-- 1 Create Database
CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

-- 2️ Create Members Table (Library Users)
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(20) UNIQUE,
    address VARCHAR(255),
    registration_date DATE NOT NULL
);

-- 3️ Create Authors Table
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    bio TEXT
);

-- 4️ Create Books Table
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    publication_year YEAR,
    genre VARCHAR(100),
    total_copies INT NOT NULL DEFAULT 1,
    available_copies INT NOT NULL DEFAULT 1
);

-- 5️ Create BookAuthors Table (Many-to-Many: Books ↔ Authors)
CREATE TABLE BookAuthors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id) ON DELETE CASCADE
);

-- 6️ Create Borrowings Table (Track Book Loans)
CREATE TABLE Borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrowed_date DATE NOT NULL,
    due_date DATE NOT NULL,
    returned_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE
);

-- 7️ Create Librarians Table (One-to-One with Users, for example)
CREATE TABLE Librarians (
    librarian_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    hire_date DATE NOT NULL
);

-- 8️ Create Fines Table (Track overdue payments)
CREATE TABLE Fines (
    fine_id INT AUTO_INCREMENT PRIMARY KEY,
    borrowing_id INT NOT NULL UNIQUE,
    fine_amount DECIMAL(8,2) NOT NULL,
    paid BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (borrowing_id) REFERENCES Borrowings(borrowing_id) ON DELETE CASCADE
);

-- Optional: Sample Inserts (can be removed if not required)
INSERT INTO Members (first_name, last_name, email, phone_number, address, registration_date)
VALUES
('John', 'Doe', 'john@example.com', '0712345678', 'Nairobi', CURDATE()),
('Jane', 'Smith', 'jane@example.com', '0798765432', 'Mombasa', CURDATE());

INSERT INTO Authors (first_name, last_name, bio)
VALUES
('George', 'Orwell', 'Author of 1984 and Animal Farm'),
('Chinua', 'Achebe', 'Author of Things Fall Apart');

INSERT INTO Books (title, isbn, publication_year, genre, total_copies, available_copies)
VALUES
('1984', '9780451524935', 1949, 'Dystopian', 5, 5),
('Things Fall Apart', '9780385474542', 1958, 'Historical Fiction', 3, 3);

INSERT INTO BookAuthors (book_id, author_id)
VALUES
(1, 1),
(2, 2);
