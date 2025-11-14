# Question 1: Films with rating PG and rental_duration > 5
library(data.table)

film <- fread("data/film.csv")  # You'll add the real file later

q1_films_pg <- film[
  rating == "PG" & rental_duration > 5,
  .(film_id, title, rating, rental_duration)
]

q1_films_pg

# Question 2: Average rental rate of films, grouped by rating
# (Assumes 'film' data.table is already loaded as in Question 1)

q2_avg_rental_rate <- film[
  , .(avg_rental_rate = mean(rental_rate)), 
  by = rating
]

q2_avg_rental_rate
