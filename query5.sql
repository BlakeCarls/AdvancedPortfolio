-- Find the film_title of all films which feature both UMA WOOD and FRED COSTNER
-- Order the results by film_title in descending order.
--  Warning: this is a tricky one and while the syntax is all things you know, you have to think a bit oustide the box 
--  to figure out how to get a table that shows pairs of actors in movies.

-- Put your query for Q5 here.
SELECT DISTINCT film.title AS film_title
FROM film
JOIN film_actor AS film_actor_1
    ON film.film_id = film_actor_1.film_id
JOIN actor AS actor_uma
    ON film_actor_1.actor_id = actor_uma.actor_id
    AND actor_uma.first_name = 'UMA'
    AND actor_uma.last_name = 'WOOD'
JOIN film_actor AS film_actor_2
    ON film.film_id = film_actor_2.film_id
JOIN actor AS actor_fred
    ON film_actor_2.actor_id = actor_fred.actor_id
    AND actor_fred.first_name = 'FRED'
    AND actor_fred.last_name = 'COSTNER'
ORDER BY film.title DESC;