-- Tạo bảng Sách
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100)
);

-- Tạo bảng Độc giả
CREATE TABLE readers (
    reader_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15)
);

CREATE TABLE borrowings (
    borrow_id INT PRIMARY KEY,   
    reader_id INT,
    book_id INT,
    borrow_date DATE,           
    return_date DATE,
    
    -- Thiết lập Khóa ngoại
    FOREIGN KEY (reader_id) REFERENCES readers(reader_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);