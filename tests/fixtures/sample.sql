-- sample.sql: Sybase ASE fixture

CREATE TABLE dbo.Orders (
    order_id   INT NOT NULL,
    customer   VARCHAR(100),
    total      DECIMAL(10,2)
)

CREATE VIEW dbo.ActiveOrders AS
    SELECT * FROM dbo.Orders WHERE total > 0

CREATE PROCEDURE dbo.PlaceOrder
    @customer VARCHAR(100),
    @total    DECIMAL(10,2)
AS
BEGIN
    INSERT INTO dbo.Orders (customer, total) VALUES (@customer, @total)
    EXEC dbo.NotifyCustomer @customer
END

CREATE FUNCTION dbo.OrderCount(@customer VARCHAR(100))
RETURNS INT
AS
BEGIN
    RETURN (SELECT COUNT(*) FROM dbo.Orders WHERE customer = @customer)
END

CREATE TRIGGER dbo.AfterOrderInsert ON dbo.Orders
AFTER INSERT
AS
BEGIN
    EXEC dbo.AuditLog 'Order inserted'
END
