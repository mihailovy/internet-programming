SELECT * 
  FROM users_registered
  WHERE `family_name` LIKE "%гд%"
    AND `first_name`  LIKE "%гд%"
  ORDER BY `register_date` ASC