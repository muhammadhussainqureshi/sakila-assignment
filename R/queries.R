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

# Question 3: Count total number of films in each language

# Join film with language on language_id
film_lang <- merge(
  film,
  language,
  by = "language_id",
  all.x = TRUE
)

q3_films_per_lang <- film_lang[
  , .(film_count = .N),
  by = name  # 'name' is the language name column
]

q3_films_per_lang

# Question 4: List customers' names and the store they belong to

q4_customer_store <- customer[
  , .(customer_id, first_name, last_name, store_id)
]

q4_customer_store

# Question 5: Display payment amount, date, and staff member

payment_staff <- merge(
  payment,
  staff[, .(staff_id, first_name, last_name)],
  by = "staff_id",
  all.x = TRUE
)

q5_payment_info <- payment_staff[
  , .(
    payment_id,
    amount,
    payment_date,
    staff_first = first_name,
    staff_last  = last_name
  )
]

q5_payment_info

# Question 6: Find the films that are not rented

# film_ids that have at least one rental
rented_films <- unique(
  inventory[rental, on = "inventory_id", nomatch = 0L]$film_id
)

# Films that are NOT in rented_films
q6_unrented_films <- film[
  !film_id %in% rented_films,
  .(film_id, title, rating, rental_duration)
]

q6_unrented_films

# Question 7: Plot a graph - Average rental rate by rating

# Make sure q2_avg_rental_rate exists (from Question 2)
barplot(
  height    = q2_avg_rental_rate$avg_rental_rate,
  names.arg = q2_avg_rental_rate$rating,
  main      = "Average Rental Rate by Film Rating",
  xlab      = "Rating",
  ylab      = "Average Rental Rate"
)

# Question 7: Plot a graph - Average rental rate by rating

# Make sure q2_avg_rental_rate exists (from Question 2)
barplot(
  height    = q2_avg_rental_rate$avg_rental_rate,
  names.arg = q2_avg_rental_rate$rating,
  main      = "Average Rental Rate by Film Rating",
  xlab      = "Rating",
  ylab      = "Average Rental Rate"
)