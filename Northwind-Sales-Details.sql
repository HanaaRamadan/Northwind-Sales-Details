DECLARE @ParCustomerID nvarchar(40) = 'VINET',
        @ParEmployeeID int = 5,
        @StartDate datetime = '1996-07-04',
        @EndDate datetime = '1996-09-30',
        @Item nvarchar(40) = 'Queso Cabrales';

SELECT 
    o.OrderID AS [order id],
    o.OrderDate AS [orderdate],
    c.ContactName AS [customername],
    c.Address AS [customeraddress],
    e.FirstName + ' ' + e.LastName AS [employee full name],
    STRING_AGG(t.TerritoryDescription, ', ') AS [Territory names], -- ??????? ????????
    o.ShipName AS [shipper name],
    o.ShippedDate AS [shipping date],
    s.ContactName AS [supplier name],
    cat.CategoryName AS [product category],
    p.ProductName AS [product name],
    od.UnitPrice AS [price],
    od.Quantity AS [quantity],
    od.Discount AS [discount],
    (od.UnitPrice * od.Quantity) - od.Discount AS [net sales]
FROM Orders o
INNER JOIN Customers c ON c.CustomerID = o.CustomerID
INNER JOIN Employees e ON e.EmployeeID = o.EmployeeID
INNER JOIN EmployeeTerritories et ON et.EmployeeID = e.EmployeeID
INNER JOIN Territories t ON t.TerritoryID = et.TerritoryID
INNER JOIN Shippers sh ON sh.ShipperID = o.ShipVia
INNER JOIN [Order Details] od ON od.OrderID = o.OrderID
INNER JOIN Products p ON p.ProductID = od.ProductID
INNER JOIN Suppliers s ON s.SupplierID = p.SupplierID
INNER JOIN Categories cat ON cat.CategoryID = p.CategoryID
WHERE o.CustomerID = @ParCustomerID 
  AND o.EmployeeID = @ParEmployeeID
  AND o.OrderDate BETWEEN @StartDate AND @EndDate
  AND p.ProductName = @Item
GROUP BY o.OrderID, o.OrderDate, c.ContactName, c.Address, e.FirstName, e.LastName,
         o.ShipName, o.ShippedDate, s.ContactName, cat.CategoryName,
         p.ProductName, od.UnitPrice, od.Quantity, od.Discount;
