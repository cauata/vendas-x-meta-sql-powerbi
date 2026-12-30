-- dbo.vwDimProduto fonte

CREATE OR ALTER VIEW [dbo].[vwDimProduto] as
select
	p.ProductKey				as 'ID Produto',
	p.ProductName				as 'Produto',
	p.BrandName					as 'Marca',
	ps.ProductSubcategoryKey	as 'ID Subcategoria',
	ps.ProductSubcategoryName	as 'Subcategoria',
	pc.ProductCategoryName		as 'Categoria'

from Product p
left join ProductSubcategory	ps on ps.ProductSubcategoryKey	= p.ProductSubcategoryKey
left join ProductCategory		pc on pc.ProductCategoryKey		= ps.ProductCategoryKey;