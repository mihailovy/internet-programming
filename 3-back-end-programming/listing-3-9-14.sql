SELECT `id`, `family_name`, `first_name`, `last_login`
  FROM `users_registered`
  WHERE `last_login` > '2020-03-27 00:00:01'
  ORDER BY `family_name`, `first_name` DESC