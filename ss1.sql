CREATE DATABASE Session_I;
USE Session_I;
-- bài 1
CREATE TABLE Students (
	student_id VARCHAR(5) PRIMARY KEY,
    student_full_name VARCHAR(50) NOT NULL,
    student_birthday DATE NOT NULL,
    student_email VARCHAR(50) NOT NULL,
    student_phone VARCHAR(10) NOT NULL,
    student_gender VARCHAR(1) NOT NULL
);
-- bài 2
CREATE TABLE Subject (
	subject_id VARCHAR(5) PRIMARY KEY,
    subject_name VARCHAR(10) NOT NULL,
    subject_number_credit INT NOT NULL
);
-- bài 3
CREATE TABLE Class (
	class_id VARCHAR(5) PRIMARY KEY,
    class_name VARCHAR(10) NOT NULL,
    class_teacher VARCHAR(10) NOT NULL
);
CREATE TABLE Students (
	student_id VARCHAR(5) PRIMARY KEY,
    student_full_name VARCHAR(50) NOT NULL,
    student_birthday DATE NOT NULL,
    student_email VARCHAR(50) NOT NULL,
    student_phone VARCHAR(10) NOT NULL,
    student_gender VARCHAR(1) NOT NULL,
    class_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (class_id) REFERENCES Class(class_id)
);
-- bài 4
CREATE TABLE Book (
	book_id VARCHAR(5) PRIMARY KEY,
    book_name VARCHAR(10) NOT NULL,
    book_author VARCHAR(10) NOT NULL
);
CREATE TABLE Person (
	person_id VARCHAR(5) PRIMARY KEY,
    person_name VARCHAR(10) NOT NULL,
    person_phone VARCHAR(10) NOT NULL
);
CREATE TABLE Time_list (
	book_id VARCHAR(5) NOT NULL,
    person_id VARCHAR(5) NOT NULL,
    time_list_borow_date DATE NOT NULL,
    time_list_pay_date DATE NOT NULL,
    FOREIGN KEY (book_id) REFERENCES Book(book_id),
    FOREIGN KEY (person_id) REFERENCES Person(person_id)    
);
-- bài 5
CREATE TABLE Students (
	student_id varchar(5) primary key,
    student_name varchar(20) not null,
    student_birthday date not null,
    student_gender varchar(1) not null
);
CREATE TABLE Subjects (
	subject_id varchar(5) primary key,
    subject_name varchar(20) not null,
    subject_number_credit int not null
);
CREATE TABLE Register (
	student_id varchar(5) not null,
    subject_id varchar(5) not null,
    register_date date not null,
    primary key (student_id,subject_id),
    foreign key (student_id) references Students(student_id),
    foreign key (subject_id) references Subjects(subject_id)
);
-- bài 6
CREATE TABLE Customers (
	customer_id varchar(5) primary key,
    customer_name varchar(20)not null,
    customer_phone varchar(10) not null
);
CREATE TABLE Products (
	product_id varchar(5) primary key,
    product_name varchar(20) not null,
    product_price decimal(10,2) not null
    
);
CREATE TABLE Bill (
	bill_id varchar(5) primary key,
    bill_date date not null,
    total_price decimal(10,2) not null,
    customer_id varchar(5) not null,
    foreign key (customer_id) references Customers(customer_id)
);

CREATE TABLE Bill_detail (
	product_id varchar(5) not null,
    bill_id varchar(5) not null,
    quantity int not null,
    bill_detail_price decimal(10,2) not null,
    primary key (product_id,bill_id),
    foreign key (product_id) references Products(product_id),
    foreign key (bill_id) references Bill(bill_id)
);
