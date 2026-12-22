SELECT `users_registered`.*, `users_foreign`.`country`
  FROM `users_registered`
    LEFT OUTER JOIN `users_foreign`
      ON `users_foreign`.`user_id` = `users_registered`.`id`

UNION 

SELECT `users_registered`.*, `users_foreign`.`country`
  FROM `users_registered`
    RIGHT OUTER JOIN `users_foreign`
      ON `users_foreign`.`user_id` = `users_registered`.`id`;