SELECT genre_name, COUNT(s.genre_id) FROM genreis g
LEFT JOIN singer_direction s ON g.genre_id = s.genre_id
group by genre_name

SELECT COUNT(song_id) FROM songs s
LEFT JOIN albums a ON s.album_id = a.album_id
WHERE a.album_year BETWEEN 2019 AND 2020

SELECT album_name, AVG(s.song_time) FROM albums a
LEFT JOIN songs s ON a.album_id = s.album_id
GROUP BY album_name, album_year
order by album_year

select executor_name from executors where executor_id not IN
(SELECT distinct e.executor_id FROM executors e
INNER JOIN authors_album aa ON e.executor_id = aa.executor_id
INNER JOIN albums a ON aa.album_id = a.album_id
where a.album_year in (2020)
GROUP BY e.executor_id, a.album_id
order by executor_id)


SELECT collection_name FROM collections c
INNER JOIN song_collections sc ON c.collection_id = sc.collection_id
INNER JOIN songs s ON sc.song_id = s.song_id
INNER JOIN albums a ON s.album_id = a.album_id
INNER JOIN authors_album aa ON a.album_id = aa.album_id
INNER JOIN executors e ON aa.executor_id = e.executor_id
where  executor_name = 'Zivert'
GROUP BY c.collection_id
order by collection_name

-- Если делать запрос вот так то он покажет все сборники, хотя по факту в сборнике присутствует не NILETTO, а Zivert и это их совместный альбом))

SELECT collection_name FROM collections c
INNER JOIN song_collections sc ON c.collection_id = sc.collection_id
INNER JOIN songs s ON sc.song_id = s.song_id
INNER JOIN albums a ON s.album_id = a.album_id
INNER JOIN authors_album aa ON a.album_id = aa.album_id
INNER JOIN executors e ON aa.executor_id = e.executor_id
where  executor_name = 'NILETTO'
GROUP BY c.collection_id
order by collection_name


