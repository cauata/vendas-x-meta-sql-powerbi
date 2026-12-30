-- dbo.vwFtEstoque fonte

CREATE OR ALTER VIEW [dbo].[vwFtEstoque] as

select
	DateKey			as 'Data Contagem',
	ProductKey		as 'ID Produto',
	SUM(OnHandQuantity) as 'Qtd Estoque'
from Inventory
group by DateKey, ProductKey;