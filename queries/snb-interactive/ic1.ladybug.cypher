MATCH (p:Person {id: $personId})-[path:KNOWS* SHORTEST 1..3]-(friend:Person {firstName: $firstName})
       WHERE NOT p=friend
       WITH min(length(path)) AS distance, friend
ORDER BY
    distance ASC,
    friend.lastName ASC,
    friend.id ASC
LIMIT 20

MATCH (friend)-[:IS_LOCATED_IN]->(friendCity:City)
OPTIONAL MATCH (friend)-[studyAt:STUDY_AT]->(uni:University)-[:IS_LOCATED_IN]->(uniCity:City)
WITH friend, list_transform(list_sort(collect(
    CASE
        WHEN uni IS NULL THEN null
        ELSE uni.name + '\u0001' + CAST(studyAt.classYear AS STRING) + '\u0001' + uniCity.name
    END )), x -> string_split(x, '\u0001')) AS unis, friendCity, distance

OPTIONAL MATCH (friend)-[workAt:WORK_AT]->(company:Company)-[:IS_LOCATED_IN]->(companyCountry:Country)
WITH friend, list_transform(list_sort(collect(
    CASE
        WHEN company IS NULL then null
        ELSE company.name + '\u0001' + CAST(workAt.workFrom AS STRING) + '\u0001' + companyCountry.name
    END )), x -> string_split(x, '\u0001')) AS companies, unis, friendCity, distance

RETURN
    friend.id AS friendId,
    friend.lastName AS friendLastName,
    distance AS distanceFromPerson,
    friend.birthday AS friendBirthday,
    friend.creationDate AS friendCreationDate,
    friend.gender AS friendGender,
    friend.browserUsed AS friendBrowserUsed,
    friend.locationIP AS friendLocationIp,
    friend.email AS friendEmails,
    friend.speaks AS friendLanguages,
    friendCity.name AS friendCityName,
    unis AS friendUniversities,
    companies AS friendCompanies
ORDER BY
    distanceFromPerson ASC,
    friendLastName ASC,
    friendId ASC
LIMIT 20
