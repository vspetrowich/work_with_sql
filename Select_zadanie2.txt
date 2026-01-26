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
	WHERE collection_year>2017 AND collection_year=<2021

SELECT executor_name FROM executors
	WHERE executor_name NOT LIKE '% %'

SELECT song_name FROM songs
	WHERE (song_name LIKE '%Мой%') OR (song_name LIKE '%мой%')
	OR (song_name LIKE '%My%') OR(song_name LIKE '%my%')