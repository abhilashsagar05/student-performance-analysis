library(ggplot2)
some <- students[sample(nrow(students), 5000), ]
ggplot(some, aes(x = StudyHoursPerWeek, y = TestScore_Math)) +
  geom_point(alpha = 0.2) +
  geom_smooth(method = "lm")
# Link with maths scores
cor(students$StudyHoursPerWeek, students$TestScore_Math)   # about 0.30
cor(students$AttendanceRate, students$TestScore_Math)      # about 0.15
# Average maths score: without (0) and with (1) internet
aggregate(TestScore_Math ~ InternetAccess, data = students, FUN = mean)

aggregate(TestScore_Math ~ ParentalEducation, data = students, FUN = mean)

aggregate(TestScore_Math ~ PartTimeJob, data = students, FUN  = mean)

edu <- aggregate(TestScore_Math ~ ParentalEducation, data = students, FUN = mean)
edu$ParentalEducation <- factor(edu$ParentalEducation,
                                levels = c("LessThanHS", "HS", "SomeCollege", "BachelorsPlus"))

ggplot(edu, aes(x = ParentalEducation, y = TestScore_Math)) +
  geom_col() +
  labs(title = "Average maths score by parental education",
       y = "Average maths score")

# Spread of maths scores
ggplot(students, aes(x = TestScore_Math)) +
  geom_histogram(binwidth = 5) +
  labs(title = "Spread of maths scores", x = "Maths score", y = "Students")

# Study hours and GPA
ggplot(some, aes(x = StudyHoursPerWeek, y = GPA)) +
  geom_point(alpha = 0.2) +
  geom_smooth(method = "lm")
cor(students$StudyHoursPerWeek, students$GPA)   # about 0.38

# Maths scores by school type
ggplot(students, aes(x = SchoolType, y = TestScore_Math)) +
  geom_boxplot() +
  labs(title = "Maths scores by school type")