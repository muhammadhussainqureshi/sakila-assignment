library(data.table)

# Load Sakila tables
film      <- fread("data/film.csv")
language  <- fread("data/language.csv")
customer  <- fread("data/customer.csv")
store     <- fread("data/store.csv")
staff     <- fread("data/staff.csv")
payment   <- fread("data/payment.csv")
rental    <- fread("data/rental.csv")
inventory <- fread("data/inventory.csv")
