alter session set current_schema = candidaturas;

-- ficha 2

--1
with
Todas as (select count(escola) as T from escolas),
ComCand as (select count(distinct escola) as C from candidatos)
select T-C
from Todas, ComCand;

-- or
select count(*)
from (
    (
        (select escola from escolas)
        minus
        (select escola from candidatos)
    )natural inner join escolas
);

-- or
select count(*)
from escolas
where escola not in (select escola from candidatos);

-- or

--aqui tem as escolas que TEM um candidato
select count(distinct escola)
from escolas inner join candidatos using(escola);

--aqui tem as que NAO tem candidato
select count(*)
from escolas left join candidatos using (escola) 
where idcandidato is null;


--2
select nomeescola, count(*)
from escolas inner join candidatos using (escola)
group by escola, nomeescola
order by count(*) desc;

select nomeescola, numcand
from escolas inner join (
            select escola, count(idcandidato) as numcand from candidatos group by escola
        )
    using(escola)
    order by numcand desc;
    

/*
group by escola
order by count(idcandidato);
*/

--3
select nomeEscola, NumCand
from escolas left join (
    select escola, count(idcandidato) as numcand
    from candidatos
    group by escola
) using (escola)
order by numcand desc nulls last;

--4
with
Cand as (
    select idCandidato, nome, distrito, descrdistrito
    from colocacoes inner join candidatos using(idcandidato)
                    inner join distritos using(distrito)
),
Sup as (
    select idCandidato, distrito, descrdistrito
    from colocacoes inner join estabelecimentossup using(estab)
                    inner join distritos using(distrito)
)
select Cand.nome, Sup.descrdistrito as supdistrito, Cand.descrdistrito as canddistrito
from Cand, Sup
where Cand.idcandidato = Sup.idcandidato and
        Cand.distrito != Sup.distrito;


select nome, d2.descrDistrito, d1.descrDistrito
from candidatos inner join colocacoes using (idcandidato)
                inner join estabelecimetossup using(estab)
                inner join distritos d1 on (candidatos.distrito = d1.distritos)
                inner join distritos d2 on (estabelecimentossup.distrito=d2.distrito)
                where candidatos.distrito != estabelecimentossup.distrito;

--5
select * from distritos where descrdistrito like 'Setúbal';

select nomeescola
from candidatos inner join escolas using (escola)
where escolas.distrito = 15
group by escola, nomeescola
having count(*) > 30;

--6
select *
from(
        (select * from candidatos)
        minus
        (select A.* from candidatos A, candidatos B where A.idcandidato != B.idcandidato and A.mediasec < B.mediasec)
);

--7

select count(*)
from distritos;

select nomecurso
from (
        (
            select idcandidato, escola, curso
            from candidaturas inner join candidatos using (idcandidato)
            where estab = 0903
        )   
        inner join escolas using (escola) 
        inner join distritos using (distrito)
        inner join cursos using (curso)
    )
group by curso, nomecurso
having count(distinct distrito) = (select count(*) from distritos);








