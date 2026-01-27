SELECT song_name, song_time FROM songs
	ORDER BY song_time DESC
	LIMIT 1
--или

SELECT song_name, song_time FROM songs s
where s.song_time in (select MAX(song_time) FROM songs)


SELECT song_name, song_time FROM songs
	WHERE song_time >= 210
	ORDER BY song_time DESC

SELECT collection_name, collection_year FROM collections
WHERE collection_year>2017 AND collection_year<2021

SELECT executor_name FROM executors
	WHERE executor_name NOT LIKE '% %'

SELECT song_name FROM songs
WHERE (SELECT string_to_array(lower(song_name), ' ')) && ARRAY['мой', 'my']

--или второй способ

SELECT song_name FROM songs                        
WHERE (SELECT lower(song_name)) ~ '^мой |^my | my | мой | my| мой'