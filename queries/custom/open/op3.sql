SELECT count(*) AS friends, min(f) AS minFriend, max(f) AS maxFriend
FROM (SELECT dst AS f FROM Person_KNOWS_Person WHERE src = $personId
      UNION ALL
      SELECT src FROM Person_KNOWS_Person WHERE dst = $personId);
