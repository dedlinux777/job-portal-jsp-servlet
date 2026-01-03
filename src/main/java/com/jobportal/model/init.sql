use job_portal;

CREATE TABLE jobs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    company VARCHAR(150) NOT NULL,
    location VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    description TEXT NOT NULL
);
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL default 'user',
    qualification VARCHAR(100)
);
INSERT INTO users (name, email, password, role, qualification)
VALUES ('Admin', 'admin@gmail.com', 'admin@121', 'admin', 'NA');
INSERT INTO jobs (title, company, location, category, description)
VALUES (
    'Java Developer',
    'ABC Technologies',
    'Bangalore',
    'IT',
    'Looking for a Java developer with Spring and JDBC experience.'
);

-- executed after above snippets
use job_portal;
-- ALTER TABLE jobs
-- ADD status VARCHAR(20) DEFAULT 'Active',
-- ADD publish_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
use job_portal;
desc users;
desc jobs;