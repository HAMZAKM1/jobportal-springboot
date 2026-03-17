DROP DATABASE IF EXISTS jobportal;
CREATE DATABASE jobportal;

USE jobportal;

CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    password VARCHAR(100),
    role VARCHAR(20)
);

CREATE TABLE jobs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    company VARCHAR(100),
    location VARCHAR(100),
    salary DOUBLE,
    description TEXT
);

INSERT INTO users (username, password, role)
VALUES ('hamza','1234','APPLICANT');

INSERT INTO jobs (title, company, location, salary, description)
VALUES ('Java Developer','TechCorp','Riyadh',18000,'Spring Boot developer');
mysql> SOURCE C:/springboot/jobportal/jobportal/jobportal.sql;
Query OK, 5 rows affected (3.347 sec)

Query OK, 1 row affected (0.060 sec)

Query OK, 0 rows affected (0.012 sec)

Query OK, 0 rows affected (0.283 sec)

Query OK, 0 rows affected (0.250 sec)

Query OK, 1 row affected (0.094 sec)

Query OK, 1 row affected (0.057 sec)

mysql> SELECT * FROM users;
+----+----------+----------+-----------+
| id | username | password | role      |
+----+----------+----------+-----------+
|  1 | hamza    | 1234     | APPLICANT |
+----+----------+----------+-----------+
1 row in set (0.726 sec)

mysql> SELECT * FROM jobs;
+----+----------------+----------+----------+--------+-----------------------+
| id | title          | company  | location | salary | description           |
+----+----------------+----------+----------+--------+-----------------------+
|  1 | Java Developer | TechCorp | Riyadh   |  18000 | Spring Boot developer |
+----+----------------+----------+----------+--------+-----------------------+
1 row in set (0.080 sec)

mysql>
