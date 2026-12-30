
sqldf("SELECT SchoolType, TestScore_Math
       FROM students
       WHERE TestScore_Math > 90
       LIMIT 10")

sqldf("SELECT Gender, GPA
       FROM students
       WHERE StudyHoursPerWeek > 10
       LIMIT 10")

sqldf("SELECT SchoolType, AVG(TestScore_Math) AS avg_math
       FROM students
       GROUP BY SchoolType")

sqldf("SELECT Gender , AVG(GPA) AS avg_gpa
      FROM students
      GROUP BY Gender")

sqldf("SELECT ParentalEducation, AVG(TestScore_Math) AS avg_math
      FROM students
      GROUP BY ParentalEducation
      ORDER BY avg_math DESC")


#for students who study more than 10 hours a week,
#show the average GPA for each school type, highest first.

sqldf("SELECT SchoolType , AVG(GPA) as avg_gpa
      FROM students
      WHERE StudyHoursPerWeek>10
      GROUP BY SchoolType
      ORDER BY avg_gpa DESC")

sqldf("SELECT ParentalEducation, COUNT(*) AS total, AVG(GPA) AS avg_gpa
       FROM students
       GROUP BY ParentalEducation
       HAVING AVG(TestScore_Math) > 75")

#for each RaceEthnicity group, show the number of students,
#keeping only groups with more than 50,000 students, largest first.
sqldf("SELECT RaceEthnicity, COUNT(*) AS no_of_students
      FROM students
      GROUP BY RaceEthnicity
      HAVING COUNT(RaceEthnicity) > 50000
      ORDER BY no_of_students DESC")


