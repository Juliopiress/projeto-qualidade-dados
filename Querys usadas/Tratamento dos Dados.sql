
# TRATAMENTO DOS DADOS 

#Agora aqui que vem a filtragem junto com a criação dá tabela a criação dá tabela onde tem apenas dados quebrados para padronizar com NOT_CONFIRMED
CREATE TABLE error_cafe_sales AS
SELECT
    CASE
        WHEN Item IS NULL
          OR TRIM(Item) = ''
          OR UPPER(TRIM(Item)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Item
    END AS Item,

    CASE
        WHEN Quantity IS NULL
          OR TRIM(Quantity) = ''
          OR UPPER(TRIM(Quantity)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Quantity
    END AS Quantity,
    
     CASE
        WHEN Prince_Per_Unit IS NULL
          OR TRIM(Prince_Per_Unit) = ''
          OR UPPER(TRIM(Prince_Per_Unit)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Prince_Per_Unit
    END AS Prince_Per_Unit,

      CASE
        WHEN Total_Spent IS NULL
          OR TRIM(Total_Spent) = ''
          OR UPPER(TRIM(Total_Spent)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Total_Spent
    END AS Total_Spent,
    
     CASE
        WHEN Payment_Method IS NULL
          OR TRIM(Payment_Method) = ''
          OR UPPER(TRIM(Payment_Method)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Payment_Method
    END AS Payment_Method,


  CASE
        WHEN Location IS NULL
          OR TRIM(Location) = ''
          OR UPPER(TRIM(Location)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Location
    END AS Location,
    
    CASE
        WHEN Transaction_Date IS NULL
          OR TRIM(Transaction_Date) = ''
          OR UPPER(TRIM(Transaction_Date)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Transaction_Date
    END AS Transaction_Date,
    
    CASE
        WHEN Transaction_ID IS NULL
          OR TRIM(Transaction_ID) = ''
          OR UPPER(TRIM(Transaction_ID)) IN ('ERROR', 'UNKNOWN')
        THEN 'NOT_CONFIRMED'
        ELSE Transaction_ID
    END AS Transaction_ID
    
    FROM dirty_cafe_sales;

#Aqui estou deletando todos os arquivos que estão bom para deixar só os arquivos que realmente devem fica na tabela de erros
DELETE FROM error_cafe_sales
WHERE Item != 'NOT_CONFIRMED'
  AND Total_Spent != 'NOT_CONFIRMED'
  AND Payment_Method != 'NOT_CONFIRMED'
  AND Location != 'NOT_CONFIRMED'
  AND Transaction_Date IS NOT NULL
  AND Transaction_ID != 'NOT_CONFIRMED';


#Agora vou apagar linhas a partir das taabelas que contém informação invalida
  DELETE FROM dirty_cafe_sales
  
  WHERE TRIM(Item) = '' 
  OR TRIM(Item) = 'ERROR'
  OR (Item) = 'UNKNOWN'

  OR TRIM(Total_Spent) = ''
  OR TRIM(Total_Spent) = 'ERROR'
  OR TRIM(Total_Spent) = 'UNKNOWN'
  
  OR TRIM(Payment_Method) = ''
  OR TRIM(Payment_Method) = 'ERROR'
  OR TRIM(Payment_Method) = 'UNKNOWN'
  
  OR TRIM(Location) = ''
  OR TRIM(Location) = 'ERROR'
  OR TRIM(Location) = 'UNKNOWN'
  
  OR Quantity = 0
  
   OR TRIM(Transaction_Date) = ''
  OR TRIM(Transaction_Date) = 'ERROR'
  OR TRIM(Transaction_Date) = 'UNKNOWN';
  
  
  #Agora mudei o nome dá tabela para ficar apenas os dados limpos nela  
  ALTER TABLE `estudos_slq`.`dirty_cafe_sales` 
RENAME TO  `estudos_slq`.`clean_cafe_sale`;
