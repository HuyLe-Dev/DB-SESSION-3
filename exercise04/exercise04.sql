CREATE TABLE users (
    user_id INT AUTO_INCREMENT,          
    username VARCHAR(50) UNIQUE,         
    password VARCHAR(255) NOT NULL,      
    email VARCHAR(100) UNIQUE,           
    status VARCHAR(20) DEFAULT 'ACTIVE', 
    
    PRIMARY KEY (user_id)                
);

ALTER TABLE users
ADD CONSTRAINT chk_user_status 
CHECK (status IN ('ACTIVE', 'INACTIVE', 'BANNED'));

DROP TABLE IF EXISTS users;