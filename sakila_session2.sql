-- =========================================
-- SAKILA DATABASE ASSIGNMENT
-- Topics: Indexing, Stored Procedures, Input/Output Parameters
-- =========================================

USE sakila;

-- =========================================
-- 🔹 INDEXING
-- =========================================

-- Q1: Create an index on customer email
CREATE INDEX idx_customer_email
ON customer(email);

-- Q2: Create a composite index on film (rental_rate, length)
CREATE INDEX idx_film_rate_length
ON film(rental_rate, length);

-- Q3: Drop the index on customer email
DROP INDEX idx_customer_email ON customer;


-- =========================================
-- 🔹 STORED PROCEDURES (INPUT)
-- =========================================

DELIMITER $$

CREATE PROCEDURE GetFilmsByRating(IN film_rating VARCHAR(10))
BEGIN
    SELECT film_id, title, rating
    FROM film
    WHERE rating = film_rating;
END $$

DELIMITER ;

CALL GetFilmsByRating('PG');


-- =========================================
-- 🔹 STORED PROCEDURES (INPUT + OUTPUT)
-- =========================================

DELIMITER $$

CREATE PROCEDURE CountFilmsByRating(
    IN film_rating VARCHAR(10),
    OUT total_films INT
)
BEGIN
    SELECT COUNT(*) INTO total_films
    FROM film
    WHERE rating = film_rating;
END $$

DELIMITER ;

CALL CountFilmsByRating('PG', @film_count);
SELECT @film_count;


-- =========================================
-- 🔹 STORED PROCEDURES (MULTIPLE INPUTS)
-- =========================================

DELIMITER $$

CREATE PROCEDURE GetFilmsByRateRange(
    IN min_rate DECIMAL(5,2),
    IN max_rate DECIMAL(5,2)
)
BEGIN
    SELECT film_id, title, rental_rate
    FROM film
    WHERE rental_rate BETWEEN min_rate AND max_rate;
END $$

DELIMITER ;

CALL GetFilmsByRateRange(1.00, 3.00);


-- =========================================
-- 🔹 STORED PROCEDURES (AGGREGATION + OUTPUT)
-- =========================================

DELIMITER $$

CREATE PROCEDURE GetCustomerTotalPayment(
    IN cust_id INT,
    OUT total_amount DECIMAL(10,2)
)
BEGIN
    SELECT SUM(amount) INTO total_amount
    FROM payment
    WHERE customer_id = cust_id;
END $$

DELIMITER ;

CALL GetCustomerTotalPayment(1, @total_amount);
SELECT @total_amount;


-- =========================================
-- 🔹 STORED PROCEDURES (JOIN)
-- =========================================

DELIMITER $$

CREATE PROCEDURE GetCustomerFilms(IN cust_id INT)
BEGIN
    SELECT f.title
    FROM rental r
    JOIN inventory i ON r.inventory_id = i.inventory_id
    JOIN film f ON i.film_id = f.film_id
    WHERE r.customer_id = cust_id;
END $$

DELIMITER ;

CALL GetCustomerFilms(1);

-- =========================================
-- END OF FILE
-- =========================================
