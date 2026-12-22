SELECT `users_registered`.*, `users_foreign`.`country`
  FROM `users_registered`
    INNER JOIN `users_foreign`
    ON `users_foreign`.`user_id` = `users_registered`.`id`