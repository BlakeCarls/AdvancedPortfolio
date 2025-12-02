-- Find the actor_id, first_name, and last_name of all actors who have never been in a Sports film.
-- Order your results by actor_id in descending order.

-- Put query for Q4 here

SELECT
    actor.actor_id,
    actor.first_name,
    actor.last_name
FROM actor
WHERE NOT EXISTS (
    SELECT 1
    FROM film_actor
    JOIN film_category
        ON film_actor.film_id = film_category.film_id
    JOIN category
        ON film_category.category_id = category.category_id
    WHERE film_actor.actor_id = actor.actor_id
        AND category.name = 'Sports'
)
ORDER BY actor.actor_id DESC;