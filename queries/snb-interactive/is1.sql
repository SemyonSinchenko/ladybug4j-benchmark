-- IS1. Profile of a person
SELECT
    n.firstName AS firstName,
    n.lastName AS lastName,
    n.birthday AS birthday,
    n.locationIP AS locationIP,
    n.browserUsed AS browserUsed,
    pl.dst AS cityId,
    n.gender AS gender,
    n.creationDate AS creationDate
FROM Person n
JOIN Person_IS_LOCATED_IN_City pl ON pl.src = n.id
WHERE n.id = $personId;
