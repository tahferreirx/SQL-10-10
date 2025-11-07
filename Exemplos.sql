use games;

select count(*) as publicado_Nintendo 
from vendas where publicado = "Nintendo";

use games;
select count(*) as total_vendas_japão from vendas
where plataforma = "X360";

use games;
select sum(JP_vendas) as Vendas_Japão from vendas;

use games;
select avg(EU_vendas) as Média_de_Europa from vendas;

use games;
select min(outras_vendas) as menos_valor from vendas
where outras_vendas > 10;

use games;
select max(outras_vendas) as menos_valor from vendas
where outras_vendas > 10;

use mercado;
select categoria, sum(Quantidade) as Quantidade_em_Estoque
from produto group by categoria;

use mercado;
select categoria, sum(Quantidade) as Quantidade_em_Estoque
from produto group by categoria
having sum(quantidade) > 15000;

use games;
select * from vendas limit 10 offset 999;