# PARTE 2 IDENTIFICAÇAÕ DOS PROBLEMAS 


#Com esse comando abaixo vou pegar a informação de algumas tabelas.
SELECT COUNT(Item) as 'Qtd Rep', Item
FROM dirty_cafe_sales
GROUP BY Item
HAVING COUNT(*) > 1;

#OBS: FIZ ESSE COMANDO ACIMA PARA TODAS AS COLUNAS DA TABELAS E IDENTIFIQUEI APENAS 3 TIPO DE ERROS SENDO ELES UNKNONW ERROR E STRING VAZIA

#ABAIXO VOU CONTAR QUANTOS TEM EM CADA COLUNA

#Aqui esse comando consigo ver de forma detalhada quantos dos  erros 
SELECT Item, COUNT(*)
AS Erros, `Total Spent`, COUNT(*) AS ERRROSS
FROM dirty_cafe_sales
WHERE Item  IN ('ERROR', 'UNKNOWN','')
GROUP BY Item, `Total Spent`;


#Comando para testar as colunas na conversão de seus dados
#Algumas colunas tem TEXT ao ínves de INT e TEXT ao invés de DATE

SELECT CAST(`Transaction Date` AS DATE) AS teste_data
FROM dirty_cafe_sales;

SELECT  CAST(`Total Spent` AS DECIMAL(10,2)) AS NEW_TOTAL_SPENT
FROM dirty_cafe_sales ;

