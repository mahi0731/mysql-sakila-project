USE sakila;

-- Q3: CTE + Window Function: Top 3 customers per store by spending
WITH customer_spend AS (
    SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name, 
           s.store_id, SUM(p.amount) AS total_spent,
           DENSE_RANK() OVER (PARTITION BY s.store_id ORDER BY SUM(p.amount) DESC) AS spend_rank
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    JOIN store s ON c.store_id = s.store_id
    GROUP BY c.customer_id, s.store_id
)
SELECT * FROM customer_spend WHERE spend_rank <= 3;

-- Q4: Actors who acted together in >2 films using self-join
SELECT a1.first_name AS actor1_first, a1.last_name AS actor1_last,
       a2.first_name AS actor2_first, a2.last_name AS actor2_last,
       COUNT(*) AS films_together
FROM film_actor fa1
JOIN film_actor fa2 ON fa1.film_id = fa2.film_id AND fa1.actor_id < fa2.actor_id
JOIN actor a1 ON fa1.actor_id = a1.actor_id
JOIN actor a2 ON fa2.actor_id = a2.actor_id
GROUP BY a1.actor_id, a2.actor_id
HAVING COUNT(*) > 2
ORDER BY films_together DESC LIMIT 10;

-- Q5: Month-over-month revenue growth using LAG
SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month,
       SUM(amount) AS monthly_revenue,
       LAG(SUM(amount)) OVER (ORDER BY DATE_FORMAT(payment_date, '%Y-%m')) AS prev_month_revenue,
       ROUND(100.0 * (SUM(amount) - LAG(SUM(amount)) OVER (ORDER BY DATE_FORMAT(payment_date, '%Y-%m'))) 
             / LAG(SUM(amount)) OVER (ORDER BY DATE_FORMAT(payment_date, '%Y-%m')), 2) AS growth_pct
FROM payment 
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY month;