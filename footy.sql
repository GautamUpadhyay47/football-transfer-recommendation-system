create database football;
use football;

select * from f2;

SELECT player,
       squad,
       gls
FROM f2
ORDER BY gls DESC
LIMIT 10;

SELECT
    player,
    squad,
    age,
    tkl,
    blocks,
    (tkl  +blocks) AS defensive_score
FROM players
WHERE pos LIKE '%MF%'
    AND MP >= 20
ORDER BY defensive_score DESC
LIMIT 20;

ALTER TABLE f2
CHANGE COLUMN `int` inter INT;


SELECT
    player,
    squad,
    age,
    gls,
    ast,
    xG,
    xAG,
    prgC,
    KP,
    (gls + ast) AS goal_contributions
FROM players
WHERE pos LIKE '%FW%'
    AND age <= 27
    AND starts >= 15
ORDER BY
    goal_contributions DESC,
    xg DESC
LIMIT 10;

SELECT
    player,
    squad,
    age,
    tkl,
    blocks,
    prgC,
    prgP,

    (
        tkl * 2 +
        blocks +
        prgP * 0.5 +
        prgP * 0.4
    ) AS replacement_score

FROM players

WHERE
    pos LIKE '%MF%'
    AND squad <> 'Nottingham Forest'
    AND age <= 26
    AND starts >= 15

ORDER BY replacement_score DESC
LIMIT 15;


SELECT
    player,
    squad,
    gls,
    ast,
    KP,
    prgP,
    

    (
        gls * 4 +
        ast* 3 +
        KP * 0.5 +
        prgP * 0.3
    ) AS creativity_score

FROM players
WHERE pos LIKE '%MF%' and comp like '%eng premier league'
ORDER BY creativity_score DESC
LIMIT 15;