SELECT `sales`.`when`, `salespeople`.`sname`,
                `users_registered`.`first_name`, 
                `users_registered`.`family_name`
  FROM `sales`,  `salespeople`, `users_registered`
  WHERE `sales`.`user_id`        = `users_registered`.`id`
    AND `sales`.`salesperson_id` = `salespeople`.`id`