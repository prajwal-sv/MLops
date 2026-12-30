CREATE TABLE `sales` (
  `OrderID` int NOT NULL,
  `Product` varchar(50) DEFAULT NULL,INSERT INTO sales (OrderID, Product, Category, Quuantity, Price)
  VALUES (
      OrderID:int,
      'Product:varchar',
      'Category:varchar',
      Quuantity:int,
      'Price:decimal'
    );
  `Category` varchar(50) DEFAULT NULL,
  `Quuantity` int DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`OrderID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci