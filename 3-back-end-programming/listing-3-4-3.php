<?php

// Methods / методи

  function __construct($db) // Конструктор на обекта
  {
    $this->db = $db;
    
    // Зареждане на моделите
    include ("model/User_model.php"); 
    
    // Създаваме нов обект от клас User_model
    $this->User_Model = new User_model($this->db);
  }