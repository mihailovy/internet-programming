SELECT `users_registered`.*, `users_foreign`.`country` 
    FROM `users_registered`, `users_foreign`
    WHERE  `users_registered`.`id` = `users_foreign`.`user_id`;