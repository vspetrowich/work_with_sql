--Заранее создаём Базу Данных

CREATEDB -U postgres meloman
--вводим пароль

--проверяем подключение:
psql -U postgres -d meloman

-- теперь создаём таблицы нашей БД

CREATE TABLE IF NOT EXISTS executors (
	executor_id SERIAL PRIMARY KEY NOT NULL,
	executor_name VARCHAR(60) 	
);

CREATE TABLE IF NOT EXISTS genreis (
	genre_id SERIAL PRIMARY KEY NOT NULL,
	genre_name VARCHAR(30) 	
);

CREATE TABLE IF NOT EXISTS albums (
	album_id SERIAL PRIMARY KEY NOT NULL,
	album_name VARCHAR(60),
 	album_year SMALLINT CHECK (album_year >0 AND album_year<2027)
);

CREATE TABLE IF NOT EXISTS singer_direction (
	sd_id SERIAL PRIMARY KEY NOT NULL,
	executor_id INTEGER REFERENCES executors(executor_id),
 	genre_id INTEGER REFERENCES genreis(genre_id)
);

CREATE TABLE IF NOT EXISTS songs (
	song_id SERIAL PRIMARY KEY NOT NULL,
	song_name VARCHAR(60),
	song_time SMALLINT CHECK (song_time >0 AND song_time<1200),
	album_id INTEGER REFERENCES albums(album_id)
);

CREATE TABLE IF NOT EXISTS genre_songs (
	gs_id SERIAL PRIMARY KEY NOT NULL,
	song_id INTEGER REFERENCES songs(song_id),
 	genre_id INTEGER REFERENCES genreis(genre_id)
);

CREATE TABLE IF NOT EXISTS executors_song (
	exec_song_id SERIAL PRIMARY KEY NOT NULL,
	song_id INTEGER REFERENCES songs(song_id),
	executor_id INTEGER REFERENCES executors(executor_id)
 	
);

CREATE TABLE IF NOT EXISTS collections (
	collection_id SERIAL PRIMARY KEY NOT NULL,
	collection_name VARCHAR(60),
 	collection_year SMALLINT CHECK (collection_year>0 AND collection_year<2027)
);

CREATE TABLE IF NOT EXISTS song_collections (
	song_col_id SERIAL PRIMARY KEY NOT NULL,
	collection_id INTEGER REFERENCES collections(collection_id),
 	song_id INTEGER REFERENCES songs(song_id)
);

CREATE TABLE IF NOT EXISTS authors_album (
	autor_alb_id SERIAL PRIMARY KEY NOT NULL,
	album_id INTEGER REFERENCES albums(album_id),
 	executor_id INTEGER REFERENCES executors(executor_id)
);