# Northwind-Sales-Details

Query: Order Analysis (NorthwindData)

Description
This query retrieves detailed sales order information for a specific customer, employee, date range, and product. It combines multiple tables (Orders, Customers, Employees, Territories, Shippers, Suppliers, Categories, and Products) to provide a full view of the order.

Key Features

Parameters used:

@ParCustomerID → Customer filter

@ParEmployeeID → Employee filter

@StartDate, @EndDate → Date range filter

@Item → Product filter

Joins across multiple entities: Customers, Employees, Territories, Shippers, Suppliers, Categories, and Products.

Uses STRING_AGG() to list all employee territories.

Calculates Net Sales = (UnitPrice * Quantity) - Discount.

Output Columns

Order ID, Order Date, Shipping Date

Customer name & address

Employee full name & territories

Shipper name

Supplier name

Product category & product name

Price, Quantity, Discount

Net Sales

Use Case
✅ Useful for sales reporting and business analysis when you need a 360° view of an order, including the customer, employee, supplier, and financial details.
