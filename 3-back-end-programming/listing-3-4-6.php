<?php

// begin: update user
  function update()
  {
    $message = "";
    $userId  = $_SESSION['user']['id'];
    
    if (isset($_POST['useredit_submit']) ) {
      
      // За разлика от $user, тук са редактираните от потребителя данни:
      $userEdit = $_POST;
      
      /* валидация и филтрация на данните
      ...
      */
      // CRUD - Update, промяна на запис/ред в БД
      if (   !empty($userEdit['password']) 
         and !empty($userEdit['passwordRepeat'])
         and $userEdit['password'] == $userEdit['passwordRepeat']) {
        $sql    = "
        UPDATE `users`
          SET `firstname` = '".$userEdit['firstname']."',
              `family`    = '".$userEdit['family']   ."',
              `email`     = '".$userEdit['email']    ."',
              `gender`    = '".$userEdit['gender']   ."',
              `password`  = '".$userEdit['password'] ."'
          WHERE  `id` = $userId";
        $message = "Вие успешно променихте данните във Вашия профил и зададохте нова парола.";
      } else {
        $sql    = "
        UPDATE `users`
          SET `firstname` = '".$userEdit['firstname']."',
              `family`    = '".$userEdit['family']   ."',
              `email`     = '".$userEdit['email']    ."',
              `gender`    = '".$userEdit['gender']   ."'
          WHERE  `id` = $userId";
        $message = "Вие успешно променихте данните във Вашия профил.";
      }
      $query   = mysqli_query($this->db, $sql);
    }
    
    $sql    = "
      SELECT *
        FROM `users`
        WHERE  `id` = $userId";
    $query = mysqli_query($this->db, $sql);
    
    // Получавам резултата като асоциативен масив от базата данни
    $user  = mysqli_fetch_assoc($query);
    
    return array('user' => $user, 'message' => $message);
    
    // end: update user
  }