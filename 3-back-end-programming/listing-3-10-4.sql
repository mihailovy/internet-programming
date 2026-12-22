SELECT `users_registered`.*, `users_foreign`.`country`, `users_foreign`.`phone` AS `foreign_phone` 
   FROM `users_registered`, `users_foreign`
   WHERE  `users_registered`.`id` = `users_foreign`.`user_id`
   ORDER BY `users_foreign`.`country`