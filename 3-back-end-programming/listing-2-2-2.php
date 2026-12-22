<?php

use Doctrine\ORM\EntityManager;

// Създаване на нов студент
$student = new Student();
$student->setName("Иван Петров");
$student->setAge(18);

// Записване в базата данни
$entityManager->persist($student);
$entityManager->flush();

// Извличане на всички студенти
$students = $entityManager->getRepository(Student::class)->findAll();
foreach ($students as $student) {
    echo $student->getName() . " - " . $student->getAge();
}