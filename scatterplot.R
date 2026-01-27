#!/usr/bin/env Rscript

# Генерация случайных данных для диаграммы рассеяния
set.seed(123)  # Для воспроизводимости
x <- rnorm(100, mean = 50, sd = 10)
y <- rnorm(100, mean = 50, sd = 10)

# Создание имени файла с помощью paste() и runif()
filename <- paste("scatterplot_", round(runif(1, 1000, 9999), 0), ".png", sep="")

# Построение диаграммы рассеяния
png(filename)
plot(x, y, 
     main = "Scatter Plot",
     xlab = "X Values",
     ylab = "Y Values",
     pch = 19,
     col = "blue")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", filename, "\n")