CREATE DATABASE Buoi6_lt_7;

CREATE SCHEMA session6;

SET search_path TO session6;

CREATE TABLE department
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE employee
(
    id            SERIAL PRIMARY KEY,
    full_name     VARCHAR(100),
    department_id INT,
    salary        NUMERIC(10, 2)
);
INSERT INTO department (name)
VALUES ('Phòng Giám Đốc'),
       ('Phòng Kỹ Thuật'),
       ('Phòng Kinh Doanh'),
       ('Phòng Kế Toán'),
       ('Phòng Nhân Sự'),
       ('Phòng Marketing');



INSERT INTO employee (full_name, salary, department_id)
VALUES ('Nguyễn Văn A', 20000000, 1),
       ('Trần Thị B', 24000000, 1),
       ('Phạm Văn C', 15000000, 2),
       ('Lê Thị D', 9000000, 3),
       ('Hoàng Văn E', 8000000, 3),
       ('Ngô Thị F', 7000000, 4);

-- 1. Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
SELECT e.full_name, e.salary, d.name
FROM employee e
         JOIN department d on d.id = e.department_id;
-- 2. Tính lương trung bình của từng phòng ban, hiển thị:
-- department_name
-- avg_salary
-- Gợi ý: dùng GROUP BY và bí danh cột
SELECT d.name        as department_name,
       avg(e.salary) as avg_salary
FROM employee e
         JOIN department d on e.department_id = d.id
GROUP BY d.name;
-- 4. Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)
SELECT d.name        as department_name,
       avg(e.salary) as avg_salary
FROM employee e
         JOIN department d on e.department_id = d.id
GROUP BY d.name
HAVING avg(e.salary) > 10000000;
-- 5. Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE employee.id IS NULL)
SELECT
    d.id,
    d.name
FROM department d
         LEFT JOIN employee e on d.id = e.department_id
WHERE e.id IS NULL;