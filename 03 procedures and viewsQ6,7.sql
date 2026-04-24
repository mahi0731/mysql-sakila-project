USE sakila;

-- Q6: Stored Procedure: Get films by actor name
DELIMITER //
CREATE PROCEDURE GetFilmsByActor(IN actor_first VARCHAR(45), IN actor_last VARCHAR(45))
BEGIN
    SELECT f.title, f.release_year, f.rating
    FROM film f
    JOIN film_actor fa ON f.film_id = fa.film_id
    JOIN actor a ON fa.actor_id = a.actor_id
    WHERE a.first_name = actor_first AND a.last_name = actor_last;
END //
DELIMITER ;

-- Test it:
CALL GetFilmsByActor('PENELOPE','GUINESS');

-- Q7: View: Customer rental summary
CREATE VIEW customer_rental_summary AS
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(r.rental_id) AS total_rentals, SUM(p.amount) AS total_paid
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY c.customer_id;

-- Test view:
SELECT * FROM customer_rental_summary ORDER BY total_paid DESC LIMIT 5;