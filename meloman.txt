--добавляем данные в таблицу исполнители

INSERT INTO executors(executor_name) VALUES('Люся Чеботина');

INSERT INTO executors(executor_name) VALUES('ANNA ASTI');

INSERT INTO executors(executor_name) VALUES('Моя Мишель');

INSERT INTO executors(executor_name) VALUES('Pizza');

-- но лучше выполнять такие добавления данных с проверкой

INSERT INTO executors (executor_name)
SELECT 'Zivert' WHERE NOT EXISTS (
    SELECT 1 FROM executors WHERE executor_name = 'Zivert'
);

INSERT INTO executors (executor_name)
SELECT 'Dabro' WHERE NOT EXISTS (
    SELECT 1 FROM executors WHERE executor_name = 'Dabro'
);

INSERT INTO executors (executor_name)
SELECT 'Клава Кока' WHERE NOT EXISTS (
    SELECT 1 FROM executors WHERE executor_name = 'Клава Кока'
);

INSERT INTO executors (executor_name)
SELECT 'JONY' WHERE NOT EXISTS (
    SELECT 1 FROM executors WHERE executor_name = 'JONY'
);

INSERT INTO executors (executor_name)
SELECT 'NILETTO' WHERE NOT EXISTS (
    SELECT 1 FROM executors WHERE executor_name = 'NILETTO'
);

INSERT INTO executors (executor_name)
SELECT 'ANNA ASTI' WHERE NOT EXISTS (
    SELECT 1 FROM executors WHERE executor_name = 'ANNA ASTI'
);

-- Теперь добавляем данные в таблицу жанры 

INSERT INTO genreis (genre_name)
SELECT 'Поп-музыка' WHERE NOT EXISTS (
    SELECT 1 FROM genreis WHERE genre_name = 'Поп-музыка'
);

INSERT INTO genreis (genre_name)
SELECT 'R&B' WHERE NOT EXISTS (
    SELECT 1 FROM genreis WHERE genre_name = 'R&B'
);

INSERT INTO genreis (genre_name)
SELECT 'Поп-рок' WHERE NOT EXISTS (
    SELECT 1 FROM genreis WHERE genre_name = 'Поп-рок'
);

INSERT INTO genreis (genre_name)
SELECT 'Хип-хоп' WHERE NOT EXISTS (
    SELECT 1 FROM genreis WHERE genre_name = 'Хип-хоп'
);

INSERT INTO genreis (genre_name)
SELECT 'Дип-хаус' WHERE NOT EXISTS (
    SELECT 1 FROM genreis WHERE genre_name = 'Дип-хаус'
);

INSERT INTO genreis (genre_name)
SELECT 'Фанк' WHERE NOT EXISTS (
    SELECT 1 FROM genreis WHERE genre_name = 'Фанк'
);

INSERT INTO genreis (genre_name)
SELECT 'Данс-рок' WHERE NOT EXISTS (
    SELECT 1 FROM genreis WHERE genre_name = 'Данс-рок'
);

INSERT INTO genreis (genre_name)
SELECT 'Диско' WHERE NOT EXISTS (
    SELECT 1 FROM genreis WHERE genre_name = 'Диско'
);

-- Теперь заполним таблицу Альбомов

INSERT INTO albums (album_name, album_year)
VALUES('Краш - Single', 2020);

--но можно и спроверкой

INSERT INTO albums (album_name, album_year)
SELECT 'Краш - Single', 2020 WHERE NOT EXISTS (
    SELECT 1 FROM albums WHERE album_name = 'Краш - Single' AND album_year = 2020
);

INSERT INTO albums (album_name, album_year)
SELECT 'Юность', 2020 WHERE NOT EXISTS (
    SELECT 1 FROM albums WHERE album_name = 'Юность' AND album_year = 2020
);

INSERT INTO albums (album_name, album_year)
SELECT 'Всё решено', 2022 WHERE NOT EXISTS (
    SELECT 1 FROM albums WHERE album_name = 'Всё решено' AND album_year = 2022
);

INSERT INTO albums (album_name, album_year)
SELECT 'Мутки-2', 2024 WHERE NOT EXISTS (
    SELECT 1 FROM albums WHERE album_name = 'Мутки-2' AND album_year = 2024
);

INSERT INTO albums (album_name, album_year)
SELECT 'Основано на нереальных событиях', 2021 WHERE NOT EXISTS (
    SELECT 1 FROM albums WHERE album_name = 'Основано на нереальных событиях' AND album_year = 2021
);

INSERT INTO albums (album_name, album_year)
SELECT 'Дальше - больше', 2025 WHERE NOT EXISTS (
    SELECT 1 FROM albums WHERE album_name = 'Дальше - больше' AND album_year = 2025
);

INSERT INTO albums (album_name, album_year)
SELECT 'Не ищите во мне жанры', 2022 WHERE NOT EXISTS (
    SELECT 1 FROM albums WHERE album_name = 'Не ищите во мне жанры' AND album_year = 2022
);

-- теперь заполняем альбомы по их исполнителям

INSERT INTO authors_album (album_id, executor_id)
SELECT 1, 7 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 1 AND executor_id = 7
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 1, 9 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 1 AND executor_id = 9
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 2, 6 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 2 AND executor_id = 6
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 3, 5 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 3 AND executor_id = 5
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 3, 9 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 3 AND executor_id = 9
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 4, 5 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 4 AND executor_id = 5
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 4, 4 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 4 AND executor_id = 4
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 5, 4 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 5 AND executor_id = 4
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 6, 6 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 6 AND executor_id = 6
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 7, 8 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 7 AND executor_id = 8
);

INSERT INTO authors_album (album_id, executor_id)
SELECT 7, 2 WHERE NOT EXISTS (
    SELECT 1 FROM authors_album WHERE album_id = 7 AND executor_id = 2
);

-- теперь исполнители по жанрам

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 1, 1 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 1 AND genre_id = 1
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 2, 1 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 2 AND genre_id = 1
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 3, 8 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 3 AND genre_id = 8
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 3, 3 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 3 AND genre_id = 3
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 4, 6 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 4 AND genre_id = 6
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 4, 4 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 4 AND genre_id = 4
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 4, 1 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 4 AND genre_id = 1
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 5, 1 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 5 AND genre_id = 1
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 5, 7 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 5 AND genre_id = 7
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 6, 1 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 6 AND genre_id = 1
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 6, 5 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 6 AND genre_id = 5
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 7, 1 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 7 AND genre_id = 1
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 7, 4 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 7 AND genre_id = 4
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 8, 1 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 8 AND genre_id = 1
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 8, 2 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 8 AND genre_id = 2
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 9, 1 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 9 AND genre_id = 1
);

INSERT INTO singer_direction (executor_id, genre_id)
SELECT 9, 4 WHERE NOT EXISTS (
    SELECT 1 FROM singer_direction WHERE executor_id = 9 AND genre_id = 4
);

-- Добавляем треки

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Краш',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:51') AS sec), 1  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Краш' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:51') AS sec) AND album_id = 1 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Покинула чат',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:53') AS sec), 1  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Покинула чат' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:53') AS sec) AND album_id = 1 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Пьяную домой',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:34') AS sec), 1  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Пьяную домой' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:34') AS sec) AND album_id = 1 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Если тебе будет грустно',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:38') AS sec), 1  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Если тебе будет грустно' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:38') AS sec) AND album_id = 1 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Молодым',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:02') AS sec), 1  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Молодым' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:02') AS sec) AND album_id = 1 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Любимка',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:39') AS sec), 1  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Любимка' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:39') AS sec) AND album_id = 1 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Юность',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:39') AS sec), 2  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Юность' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:39') AS sec) AND album_id = 2 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'На часах ноль ноль',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:26') AS sec), 2  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'На часах ноль ноль' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:26') AS sec) AND album_id = 2 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Мой путь',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:05:49') AS sec), 2  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Мой путь' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:05:49') AS sec) AND album_id = 2 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Fly-2',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:22') AS sec), 3  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Fly-2' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:22') AS sec) AND album_id = 3 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Wake Up!',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:54') AS sec), 3  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Wake Up!' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:54') AS sec) AND album_id = 3 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Эгоистка',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:17') AS sec), 4  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Эгоистка' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:17') AS sec) AND album_id = 4 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Гудбай',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:53') AS sec), 4  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Гудбай' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:53') AS sec) AND album_id = 4 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Залипательно',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:04:37') AS sec), 4  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Залипательно' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:04:37') AS sec) AND album_id = 4 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Люблю',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:55') AS sec), 4  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Люблю' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:55') AS sec) AND album_id = 4 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Улыбка',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:04') AS sec), 5  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Улыбка' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:04') AS sec) AND album_id = 5 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Это хорошо',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:49') AS sec), 5  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Это хорошо' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:49') AS sec) AND album_id = 5 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Мерцала',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:00') AS sec), 5  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Мерцала' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:00') AS sec) AND album_id = 5 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Услышит весь район',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:16') AS sec), 6  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Услышит весь район' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:16') AS sec) AND album_id = 6 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Дальше-больше',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:32') AS sec), 6  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Дальше-больше' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:32') AS sec) AND album_id = 6 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Ты знаешь, мам',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:31') AS sec), 6  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Ты знаешь, мам' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:31') AS sec) AND album_id = 6 
);


INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Титры',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:23') AS sec), 7  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Титры' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:23') AS sec) AND album_id = 7 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Мой рай',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:00') AS sec), 7  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Мой рай' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:00') AS sec) AND album_id = 7 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Иголки',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:21') AS sec), 7  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Иголки' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:21') AS sec) AND album_id = 7 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Как любовь твою понять?',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:04:06') AS sec), 7  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Как любовь твою понять?' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:16') AS sec) AND album_id = 7 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'По барам',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:58') AS sec), 7  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'По барам' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:03:58') AS sec) AND album_id = 7 
);

INSERT INTO songs (song_name, song_time, album_id)
SELECT 'Повело',(SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:52') AS sec), 7  WHERE NOT EXISTS (
    SELECT 1 FROM songs WHERE song_name = 'Повело' AND song_time = (SELECT EXTRACT(EPOCH FROM INTERVAL '00:02:52') AS sec) AND album_id = 7 
);

--исполнители треков

INSERT INTO executors_song (song_id, executor_id)
SELECT 1, 7 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 1 AND executor_id = 7
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 1, 9 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 1 AND executor_id = 9
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 2, 7 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 2 AND executor_id = 7
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 3, 7 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 3 AND executor_id = 7
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 4, 9 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 4 AND executor_id = 9
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 5, 9 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 5 AND executor_id = 9
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 6, 9 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 6 AND executor_id = 9
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 7, 6 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 7 AND executor_id = 6
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 8, 6 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 8 AND executor_id = 6
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 9, 6 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 9 AND executor_id = 6
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 10, 5 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 10 AND executor_id = 5
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 10, 9 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 10 AND executor_id = 9
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 11, 5 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 11 AND executor_id = 5
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 12, 5 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 12 AND executor_id = 5
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 13, 5 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 13 AND executor_id = 5
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 14, 5 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 14 AND executor_id = 5
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 14, 4 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 14 AND executor_id = 4
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 15, 4 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 15 AND executor_id = 4
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 16, 4 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 16 AND executor_id = 4
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 17, 4 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 17 AND executor_id = 4
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 18, 4 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 18 AND executor_id = 4
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 19, 6 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 19 AND executor_id = 6
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 20, 6 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 20 AND executor_id = 6
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 21, 6 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 21 AND executor_id = 6
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 22, 8 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 22 AND executor_id = 8
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 23, 8 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 23 AND executor_id = 8
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 24, 8 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 24 AND executor_id = 8
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 25, 8 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 25 AND executor_id = 8
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 25, 2 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 25 AND executor_id = 2
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 26, 2 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 26 AND executor_id = 2
);

INSERT INTO executors_song (song_id, executor_id)
SELECT 27, 2 WHERE NOT EXISTS (
    SELECT 1 FROM executors_song WHERE song_id = 27 AND executor_id = 2
);

-- треки по жанрам

INSERT INTO genre_songs (song_id, genre_id)
SELECT 1, 4 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 1 AND genre_id = 4
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 2, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 2 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 3, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 3 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 4, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 4 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 5, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 5 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 6, 4 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 6 AND genre_id = 4
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 7, 5 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 7 AND genre_id = 5
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 8, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 8 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 9, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 9 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 10, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 10 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 11, 7 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 11 AND genre_id = 7
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 12, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 12 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 13, 7 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 13 AND genre_id = 7
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 14, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 14 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 15, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 15 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 16, 4 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 16 AND genre_id = 4
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 17, 6 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 17 AND genre_id = 6
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 18, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 18 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 19, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 19 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 20, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 20 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 21, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 21 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 22, 2 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 22 AND genre_id = 2
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 23, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 23 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 24, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 24 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 25, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 25 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 26, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 26 AND genre_id = 1
);

INSERT INTO genre_songs (song_id, genre_id)
SELECT 27, 1 WHERE NOT EXISTS (
    SELECT 1 FROM genre_songs WHERE song_id = 27 AND genre_id = 1
);

-- добавляем сборники песен

INSERT INTO collections (collection_name, collection_year)
SELECT 'Легенды 2020', 2020 WHERE NOT EXISTS (
    SELECT 1 FROM collections WHERE collection_name = 'Легенды 2020' AND collection_year = 2020
);

INSERT INTO collections (collection_name, collection_year)
SELECT 'Лучшее 2022', 2022 WHERE NOT EXISTS (
    SELECT 1 FROM collections WHERE collection_name = 'Лучшее 2022' AND collection_year = 2022
);

INSERT INTO collections (collection_name, collection_year)
SELECT 'Московский выпускной', 2023 WHERE NOT EXISTS (
    SELECT 1 FROM collections WHERE collection_name = 'Московский выпускной' AND collection_year = 2023
);

INSERT INTO collections (collection_name, collection_year)
SELECT 'Диско', 2024 WHERE NOT EXISTS (
    SELECT 1 FROM collections WHERE collection_name = 'Диско' AND collection_year = 2024
);

--треки в сборниках

INSERT INTO song_collections (collection_id, song_id)
SELECT 1, 1 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 1 AND song_id = 1
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 1, 3 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 1 AND song_id = 3
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 1, 6 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 1 AND song_id = 6
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 1, 7 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 1 AND song_id = 7
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 1, 8 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 1 AND song_id = 8
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 1, 16 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 1 AND song_id = 16
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 2, 11 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 2 AND song_id = 11
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 2, 21 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 2 AND song_id = 21
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 2, 22 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 2 AND song_id = 22
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 2, 25 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 2 AND song_id = 25
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 2, 26 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 2 AND song_id = 26
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 2, 27 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 2 AND song_id = 27
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 3, 4 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 3 AND song_id = 4
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 3, 7 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 3 AND song_id = 7
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 3, 8 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 3 AND song_id = 8
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 3, 18 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 3 AND song_id = 18
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 3, 21 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 3 AND song_id = 21
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 3, 25 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 3 AND song_id = 25
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 4, 1 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 4 AND song_id = 1
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 4, 2 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 4 AND song_id = 2
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 4, 10 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 4 AND song_id = 10
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 4, 11 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 4 AND song_id = 11
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 4, 13 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 4 AND song_id = 13
);

INSERT INTO song_collections (collection_id, song_id)
SELECT 4, 19 WHERE NOT EXISTS (
    SELECT 1 FROM song_collections WHERE collection_id = 4 AND song_id = 19
);
