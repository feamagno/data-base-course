alter session set current_schema = CANDIDATURAS;

--1
select nome, mediasec
from candidatos;

--2
select count(*)
from candidatos;

--3
select avg(mediaSec)/10
from candidatos;

--4
select count(distinct escola)
from candidatos;

--5
select sexo, count(*)
from candidatos
group by sexo;

--6
select count(distinct idcandidato)
from alunosexames
where fase=2 and ano = 2023;

--7
select count(distinct curso), sum(vagas)
from ofertas
where estab = 0903;

--8
select distinct A.idcandidato
from candidaturas A, candidaturas B
where A.estab = 0902 and B.estab = 0904
    and A.idcandidato = B.idcandidato;

--ou

--8
(select idCandidato from candidaturas where estab = 0902)
intersect
(select idCandidato from candidaturas where estab = 0904);

--9
select max(notaCand)
from candidaturas
where estab = 0903;

--10
(select idcandidato from candidaturas where idcandidato is not null)
except
(select idcandidato from colocacoes);

--11
select nome, nomeEscola
from candidatos inner join escolas using (escola);

--12
select nome, nomeEscola, candidatos.concelho 
from candidatos 
        inner join escolas on (escolas.escola = candidatos.escola and 
            escolas.concelho = candidatos.concelho and
            escolas.distrito = candidatos.distrito);


select *
from candidatos inner join escolas using (escola);

--13
select nomecurso, nomeestab, notacand
from candidatos inner join candidaturas using (idcandidato)
                inner join cursos using (curso)
                inner join estabelecimentosSup using (estab)
where idcandidato = 53376
order by ordem;

--14
select nomecurso, nomeestab, notacand
from candidatos inner join candidaturas using (idcandidato)
                inner join cursos using (curso)
                inner join estabelecimentosSup using (estab)
where NOME = 'FELIPE D. A. M.'
order by ordem;

--15
select NOME, nomeexame
from alunosexames 
    inner join exames using (exame)
    inner join candidatos using (idcandidato)
where idcandidato = 53376 or NOME = 'FELIPE D. A. M.'
order by NOME;

--16
select curso, NOME
from colocacoes
    inner join candidatos using (idcandidato)
where NOME like '%AFONSO%';

--17
select nomecurso, avg(mediasec)
from candidaturas 
    inner join candidatos using (idcandidato) 
    inner join cursos using (curso) 
    where estab = 0903
group by nomecurso
order by avg(mediasec) desc;

--18
select nomecurso, count(distinct escola)
from candidaturas
    inner join candidatos using (idcandidato)
    inner join cursos using (curso)
    where estab = 0903
group by nomecurso;

--19
select descrconting, count(*)
from colocacoes inner join contingentes using (conting)
group by descrconting;

--20
select nomecurso, avg(mediasec)/10
from colocacoes 
    inner join candidatos using (idcandidato)
    inner join cursos using (curso)
    where estab = 0903
group by nomecurso order by avg(mediasec)/10 desc;


-- estudos
select count(*)
from candidaturas;

select count (distinct estab)
from candidaturas;

select count(estab)
from candidaturas
group by estab;

select count(estab)
from candidaturas
group by estab
having count(*) > 100;

select count(estab), avg(idcandidato)
from candidaturas
where idcandidato > 120000
group by estab
having count(*) > 100;

select estab, avg(notacand)
from candidaturas
group by estab;

select * 
from exames, concelhos; --7416

select *
from exames; --24

select *
from concelhos; --309

select *
from candidatos natural inner join escolas;

select *
from candidatos inner join escolas on 
candidatos.escola = escolas.escola;

select *
from concelhos right outer join escolas on
concelhos.concelho = escolas.concelho;

select distrito
from concelhos;

-- todos distritos que possuem 
-- algum distrito menor que ele
select C.distrito
from concelhos C, concelhos T
where C.distrito > T.distrito;

-- pega o menor concelho de cada distrito
select * from(
    (
        (select concelho from concelhos)
        minus
        (select C.concelho
        from concelhos C inner join concelhos T 
        on C.distrito = T.distrito and C.concelho > T.concelho)
    ) natural inner join concelhos
);

-- pega todos os concelhos que tem algum concelho menor no seu distrito
(select C.concelho
from concelhos C inner join concelhos T 
on C.distrito = T.distrito and C.concelho > T.concelho);

-- if statement
select idcandidato, 
case when sexo = 'M' then 'Senhor ' || nome
        when sexo = 'F' then 'Senhora ' || nome
end as titNome
from candidatos;

-- refazendo a ficha pq sou masoquista
--1
select nome, mediasec
from candidatos;
--2
select count(*)
from candidatos;
--3
select avg(mediasec)/10
from candidatos;
--4
select count (distinct escola)
from candidatos;
--5
select sexo, count(*) as viados
from candidatos 
group by sexo;
--6
select count(distinct idcandidato)
from alunosexames
where ano = 2023 and fase = 2;
--7
select count(distinct curso), sum(vagas)
from ofertas 
    inner join cursos using (curso)
    inner join estabelecimentossup using (estab)
where estab = 0903;
--8
select distinct idcandidato
from candidaturas T inner join candidaturas D using (idcandidato)
where T.estab = 0902 and D.estab = 0904;
--8.1
(select idcandidato from candidaturas
where estab = 0902)
intersect
(select idcandidato from candidaturas
where estab = 0904);
--9
select max(notacand)
from candidaturas
where estab = 0903;
--10
(select idcandidato from candidatos) 
minus 
(select idcandidato from colocacoes);
--11
select nome, nomeescola
from candidatos inner join escolas using (escola);
--12
select distinct nome, nomeescola, descrconcelho
from candidatos 
    inner join escolas using (escola, distrito, concelho)
    inner join concelhos using (distrito, concelho);
--13
select nomecurso, nomeestab, notacand
from candidaturas 
    inner join cursos using (curso)
    inner join estabelecimentossup using (estab)
where idcandidato = 53376
order by ordem;
--14
select nome, nomecurso, nomeestab, notacand, mediasec
from candidaturas
    inner join cursos using (curso)
    inner join estabelecimentossup using (estab)
    inner join (select idcandidato, nome, mediasec from candidatos) using (idcandidato)
where nome = 'FELIPE D. A. M.'
order by ordem;

--15
select fase, ano, nomeexame, nome, mediasec
from candidatos
    inner join alunosexames using (idcandidato)
    inner join exames using (exame)
where idcandidato = 53376;

select fase, ano, nomeexame, nome, mediasec
from candidatos
    inner join alunosexames using (idcandidato)
    inner join exames using (exame)
where nome = 'FELIPE D. A. M.';

--16
select nome, nomeestab
from colocacoes
    inner join candidatos using (idcandidato)
    inner join estabelecimentossup using (estab)
where 
    nome like '%AFONSO%';
--17
select nomecurso, avg(mediasec)/10
from candidaturas
    inner join (select idcandidato, mediasec from candidatos) using (idcandidato)
    inner join (select curso, nomecurso from cursos) using (curso)
where estab = 0903
group by curso, nomecurso;
--18
select nomecurso, count (distinct escola)
from candidaturas 
    inner join (select idcandidato, escola from candidatos) using (idcandidato)
    inner join (select curso, nomecurso from cursos) using (curso)
where estab = 0903
group by curso, nomecurso;
--19
select conting, descrconting, count(distinct idcandidato)
from colocacoes
    inner join contingentes using (conting)
group by conting, descrconting
order by conting ;

-- entrei pelo normal bando de pnc
select nome, descrconting
from candidatos
    inner join colocacoes using (idcandidato)
    inner join contingentes using(conting)
where nome = 'FELIPE D. A. M.';

--20
--Quais as médias das notas do secundário dos candidatos colocados em
--cada um dos cursos da FCT, indicando o nome do curso? (Note que na
--FCT não há dois cursos com o mesmo nome).
select nomecurso, avg(mediasec)/10
from colocacoes
    inner join (select idcandidato, mediasec from candidatos) using (idcandidato)
    inner join (select curso, nomecurso from cursos) using (curso)
where estab = '0903'
group by nomecurso
order by avg(mediasec) desc;

--21
-- descobrir media de entrada para informatica
select nomecurso, avg(notacand)/10
from colocacoes
    inner join (select curso, nomecurso from cursos) using (curso)
    inner join (select idcandidato, notacand from candidaturas) using (idcandidato)
where estab = '0903'
group by nomecurso
order by avg(notacand) desc;

select nomecurso, (min(notacand)/10) as p
from colocacoes
    inner join (select curso, nomecurso from cursos) using (curso)
    inner join (select idcandidato, notacand from candidaturas) using (idcandidato)
where estab = '0903' and conting = 1
group by nomecurso
order by min(notacand) desc;

-- precisa criar esse min_grade pq a gente tem que "renomear" a menor nota de candidatura
-- com o nome de notacand para conseguir comparar usando o inner join using ()

-- as duas primeiras linhas podiam ser:
with min_grade (tenis, sapato, colher) as (
    select curso, nomecurso, min(notacand)
--with min_grade as (
 --   select curso as tenis, nomecurso as sapato, min(notacand) as colher
    from colocacoes
        inner join (select curso, nomecurso from cursos) using (curso)
        inner join (select idcandidato, notacand from candidaturas) using (idcandidato)
    where estab = '0903' and conting = 1
    group by curso, nomecurso
)
select sapato, colher/10, nome
from min_grade
    inner join candidaturas on (candidaturas.curso = min_grade.tenis and candidaturas.notacand = min_grade.colher)
    inner join candidatos using (idcandidato)
order by notacand;


-- usando inner join on :
select nomecurso, notacand/10, nome
from (select curso, nomecurso, min(notacand) as minnota
    from colocacoes
        inner join (select curso, nomecurso from cursos) using (curso)
        inner join (select idcandidato, notacand from candidaturas) using (idcandidato)
    where estab = '0903' and conting = 1
    group by curso, nomecurso) T
    inner join candidaturas on (candidaturas.curso = T.curso and candidaturas.notacand = T.minnota)
    inner join candidatos using (idcandidato)
order by notacand;




