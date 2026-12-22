SELECT `sales`.`when`, `salespeople`.`sname`, `users_registered`.`first_name`, `users_registered`.`family_name`, `users_foreign`.`country`, `users_foreign`.`phone`
  FROM `sales`,`salespeople`, `users_foreign`, `users_registered` 
  WHERE     `sales`.`user_id`                   = `users_registered`.`id`
        AND `sales`.`salesperson_id`            = `salespeople`.`id`
        AND `users_foreign`.`users_register_id` = `users_registered`.`id`