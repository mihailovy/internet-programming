SELECT `users_registered`.*, `users_foreign`.`country`
  FROM `users_registered`
    LEFT OUTER JOIN `users_foreign`
    ON `users_foreign`.`users_register_id` = `users_registered`.`id`
