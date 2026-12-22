SELECT `users_registered`.*
  FROM `users_registered`
  WHERE `users_registered`.`id` = (
      SELECT `sales`.`user_id`
        FROM `sales`
        WHERE `sales`.`when` = '2021-11-26 12:55:53' 
  );