---Create the fact sales table
SELECT
  Row_ID,
  Order_ID,
  CAST(Order_Date AS DATE) AS Order_Date,
  CAST(Ship_Date AS DATE) AS Ship_Date,
  Ship_Mode,
  Customer_ID,
  Product_ID,
  Sales,
  Units,
  Gross_Profit,
  Cost
  INTO Fact_Sales
  FROM Candy_Sales