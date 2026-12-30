-- dbo.vwFtVendasOnline fonte

CREATE OR ALTER VIEW [dbo].[vwFtVendasOnline] as

select
	DateOrder			as	'Data Venda',
	DateShip			as	'Data Envio',
	ProductKey			as	'ID Produto',
	CustomerKey			as	'ID Cliente',
	SalesOrderNumber	as	'No. Venda',
	UnitCost			as	'Custo Unitário',
	UnitPrice			as	'Preço Unitário',
	SalesQuantity		as	'Quantidade',
	DiscountAmount		as	'Valor Desconto',
	SalesAmount			as	'Valor Venda',
	TotalCost			as	'Valor Custo'
from OnlineSales;