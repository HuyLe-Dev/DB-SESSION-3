CREATE TABLE classes (
    class_id VARCHAR(20) NOT NULL,
    class_name VARCHAR(100) NOT NULL,
    academic_year VARCHAR(20),
    
    PRIMARY KEY (class_id)
);

CREATE TABLE students (
    student_id VARCHAR(20) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(10),
    class_id VARCHAR(20) NOT NULL,
    
    PRIMARY KEY (student_id),
    

    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);