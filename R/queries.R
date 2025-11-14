# Question 1: Films with rating PG and rental_duration > 5
library(data.table)

film <- fread("data/film.csv")  # You'll add the real file later

q1_films_pg <- film[
  rating == "PG" & rental_duration > 5,
  .(film_id, title, rating, rental_duration)
]

q1_films_pg