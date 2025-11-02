alter session set current_schema=candidaturas;

Select * from alunosexames;
Select * from candidatos;
Select * from escolas;
Select * from candidaturas;
Select * from colocacoes;
Select * from estabelecimentossup;
Select * from cursos;

--1
select nome,mediasec from candidatos;

--2
select count(Distinct idcandidato) from candidatos;

--3
select avg(mediasec)/10 from candidatos;

--4


--5
select sexo, count(Idcandidato)
from candidatos
group by sexo;

--6
select count(distinct Idcandidato)
from alunosexames
where fase=2 and ano=2023;


--8
(select idcandidato from candidaturas where estab=0904)
intersect 
(select idcandidato from candidaturas where estab=0902);

--10
(select idcandidato from candidatos)
minus
(select idcandidato from colocacoes);

--11
select nome, nomeescola
from candidatos inner join escolas using (escola);

--12
select nome, nomeEscola, descrConcelho
from candidatos inner join escolas using(escola, concelho, distrito)
                inner join concelhos using(concelho, distrito);
                
--13
select ordem as "chupei pica", nomecurso as vagina, nomeestab as cu, notacand/ordem as penis
from candidatos
                  inner join candidaturas using (idcandidato)
                  inner join estabelecimentosSup using (estab) 
                  inner join cursos using (curso)
where NOME = 'RIGOBERTO P. O.' order by ordem asc;

select T.*, S.*
from candidatos T, candidatos S
where 
    T.idcandidato != S.idcandidato
    and T.escola = S.escola
    and T.sexo = S.sexo
    and T.mediasec = S.mediasec;

/*
select numero,
    case 
         when sexo='M' then 'Senhor ' || nome
         when sexo='F' then 'Senhora ' || nome
    end as titNome
from alunos
*/ 



