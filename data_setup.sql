-- database_setup

CREATE DATABASE sales_analysis;

USE sales_analysis;

CREATE TABLE sales_data_analysis (
    OrderNumber INT,
    QuantityOrdered INT,
    PriceEach DECIMAL(10,2),
    OrderLineNumber INT,
    Sales DECIMAL(10,2),
    OrderDate DATE,
    Status VARCHAR(50),
    ProductLine VARCHAR(100),
    ProductCode VARCHAR(50),
    CustomerName VARCHAR(255),
    City VARCHAR(100),
    Country VARCHAR(100),
    Territory VARCHAR(100),
    DealSize VARCHAR(50)
);


/*
Dataset imported from Kaggle CSV:
sales_data_sample.csv

Import performed using MySQL Workbench
Table Name: sales_data_analysis
*/