/*Exercício 1*/
use games;
select nome, vendas_globais
from vendas order by vendas_globais desc
limit 20;

/*Exercício 2*/
use games;
select sum(vendas_globais) as total_vendas_ps3
from vendas where plataforma = "PS3";

/*Exercício 3*/
use games;
select avg(JP_vendas) as Média_Vendas_Japão
from vendas;

/*Exercício 4*/
use games;
select count(*) as publicado_Nintendo 
from vendas where publicado = "Nintendo";

/*Exercício 6*/
use games;
select plataforma,
sum(vendas_globais) as total_vendas_globais
from vendas group by plataforma
order by total_vendas_globais desc;

/*Exercício 7*/
use games;
select genero,
avg(NA_vendas) as media_vendas_na,
avg(EU_vendas) as media_vendas_eu,
avg(JP_vendas) as media_vendas_jp,
avg(outras_vendas) as media_vendas_outras
from vendas group by genero
order by genero;

/*Exercício 8*/
use games;
select ano,
count(*) as total_jogos
from vendas group by ano
order by ano;

/*Exercício 9*/
use games;
select ano, plataforma,
sum(vendas_globais) as total_vendas_globais
from vendas group by ano, plataforma
order by ano, total_vendas_globais desc;