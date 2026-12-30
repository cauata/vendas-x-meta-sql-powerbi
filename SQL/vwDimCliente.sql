-- dbo.vwDimCliente fonte

CREATE OR ALTER VIEW [dbo].[vwDimCliente] as
select
	c.CustomerKey	as 'ID Cliente',
	c.CustomerType	as 'Tipo',
	case
		when c.CustomerType = 'Person' then CONCAT(c.FirstName,' ',c.LastName) 
		else c.CompanyName
	end as 'Nome',
	g.ContinentName		as 'Continente',
	g.RegionCountryName as 'País',
	g.StateProvinceName	as 'Estado',
	g.CityName			as 'Cidade'

from Customer c
left join [Geography] g on g.GeographyKey = c.GeographyKey;