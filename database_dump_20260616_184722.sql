-- ============================================
-- ДАМП БАЗЫ ДАННЫХ "Электронная библиотека"
-- Дата создания: 16.06.2026 18:47:22
-- ============================================


-- ===== Таблица: alembic_version =====

CREATE TABLE alembic_version (
    version_num VARCHAR(32) PRIMARY KEY
);

INSERT INTO alembic_version (version_num) VALUES ('ae17851e1189');

-- 1 записей в таблице alembic_version


-- ===== Таблица: book_genres =====

CREATE TABLE book_genres (
    book_id INTEGER PRIMARY KEY,
    genre_id INTEGER PRIMARY KEY,
    FOREIGN KEY (genre_id) REFERENCES genres(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);

INSERT INTO book_genres (book_id, genre_id) VALUES (1, 3);
INSERT INTO book_genres (book_id, genre_id) VALUES (2, 3);
INSERT INTO book_genres (book_id, genre_id) VALUES (2, 8);
INSERT INTO book_genres (book_id, genre_id) VALUES (3, 1);
INSERT INTO book_genres (book_id, genre_id) VALUES (3, 6);
INSERT INTO book_genres (book_id, genre_id) VALUES (4, 3);
INSERT INTO book_genres (book_id, genre_id) VALUES (4, 6);
INSERT INTO book_genres (book_id, genre_id) VALUES (5, 5);
INSERT INTO book_genres (book_id, genre_id) VALUES (6, 4);
INSERT INTO book_genres (book_id, genre_id) VALUES (7, 3);
INSERT INTO book_genres (book_id, genre_id) VALUES (8, 4);

-- 11 записей в таблице book_genres


-- ===== Таблица: books =====

CREATE TABLE books (
    id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    year INTEGER,
    publisher VARCHAR(255),
    author VARCHAR(255),
    pages INTEGER,
    created_at DATETIME NOT NULL
);

INSERT INTO books (id, title, description, year, publisher, author, pages, created_at) VALUES (1, 'Анна Каренина', 'Роман о трагической любви замужней женщины Анны Карениной и офицера Вронского на фоне светской жизни Петербурга и Москвы.', 1877, 'Русский вестник', 'Лев Толстой', 864, '2026-06-16 15:17:23.988535');
INSERT INTO books (id, title, description, year, publisher, author, pages, created_at) VALUES (2, 'Война и мир', 'Масштабное эпическое произведение, описывающее российское общество в эпоху Наполеоновских войн.', 1869, 'Русский вестник', 'Лев Толстой', 1300, '2026-06-16 15:17:24.002447');
INSERT INTO books (id, title, description, year, publisher, author, pages, created_at) VALUES (3, 'Гарри Поттер и философский камень', 'История о мальчике-волшебнике, который узнаёт о своём магическом происхождении и поступает в школу чародейства и волшебства.', 1997, 'Bloomsbury', 'Дж.К. Роулинг', 223, '2026-06-16 15:17:24.015237');
INSERT INTO books (id, title, description, year, publisher, author, pages, created_at) VALUES (4, 'Дубровский', 'Роман о благородном разбойнике Владимире Дубровском, который мстит за своего отца, но влюбляется в дочь своего врага.', 1841, 'Современник', 'Александр Пушкин', 160, '2026-06-16 15:17:24.035078');
INSERT INTO books (id, title, description, year, publisher, author, pages, created_at) VALUES (5, 'Критика чистого разума', 'Фундаментальный философский труд, в котором Кант исследует возможности и границы человеческого познания.', 1781, 'Иоганн Фридрих Харткнох', 'Иммануил Кант', 856, '2026-06-16 15:17:24.044870');
INSERT INTO books (id, title, description, year, publisher, author, pages, created_at) VALUES (6, 'Медный всадник', 'Поэма о трагической судьбе бедного чиновника Евгения, чья жизнь рушится во время наводнения в Петербурге.', 1833, 'Современник', 'Александр Пушкин', 50, '2026-06-16 15:17:24.062587');
INSERT INTO books (id, title, description, year, publisher, author, pages, created_at) VALUES (7, 'Отцы и дети', 'Роман о конфликте поколений и нигилисте Базарове, который отрицает все устоявшиеся ценности.', 1862, 'Русский вестник', 'Иван Тургенев', 320, '2026-06-16 15:17:24.077007');
INSERT INTO books (id, title, description, year, publisher, author, pages, created_at) VALUES (8, 'Сказка о царе Салтане', 'Сказка о царе Салтане, о сыне его Гвидоне и о прекрасной царевне Лебеди.', 1831, 'Современник', 'Александр Пушкин', 40, '2026-06-16 15:17:24.091806');

-- 8 записей в таблице books


-- ===== Таблица: collection_books =====

CREATE TABLE collection_books (
    collection_id INTEGER PRIMARY KEY,
    book_id INTEGER PRIMARY KEY,
    added_at DATETIME NOT NULL,
    FOREIGN KEY (collection_id) REFERENCES collections(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);

INSERT INTO collection_books (collection_id, book_id, added_at) VALUES (1, 1, '2026-06-16 15:33:42.525321');
INSERT INTO collection_books (collection_id, book_id, added_at) VALUES (1, 6, '2026-06-16 15:38:36.644886');
INSERT INTO collection_books (collection_id, book_id, added_at) VALUES (1, 5, '2026-06-16 15:43:42.096891');

-- 3 записей в таблице collection_books


-- ===== Таблица: collections =====

CREATE TABLE collections (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    user_id INTEGER,
    created_at DATETIME NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO collections (id, name, user_id, created_at) VALUES (1, 'Фавориты', 2, '2026-06-16 15:33:36.065403');

-- 1 записей в таблице collections


-- ===== Таблица: covers =====

CREATE TABLE covers (
    id INTEGER PRIMARY KEY,
    filename VARCHAR(255),
    mime_type VARCHAR(100),
    md5_hash VARCHAR(32),
    book_id INTEGER,
    FOREIGN KEY (book_id) REFERENCES books(id)
);

INSERT INTO covers (id, filename, mime_type, md5_hash, book_id) VALUES (1, 'Анна Каренина.jpeg', 'image/jpeg', '24d1a83fa5aa74ebb88953fa624d62bf', 1);
INSERT INTO covers (id, filename, mime_type, md5_hash, book_id) VALUES (2, 'Война и мир.jpeg', 'image/jpeg', '5f747b9ed687f03bfb0692fff96c9150', 2);
INSERT INTO covers (id, filename, mime_type, md5_hash, book_id) VALUES (3, 'Гарри Поттер.jpeg', 'image/jpeg', 'fe91c8723cb1995e7af2c221d446f235', 3);
INSERT INTO covers (id, filename, mime_type, md5_hash, book_id) VALUES (4, 'Дубровский.jpeg', 'image/jpeg', 'ab384f9b220d13845e9eac1ad72944d5', 4);
INSERT INTO covers (id, filename, mime_type, md5_hash, book_id) VALUES (5, 'Критика чистого разума.jpeg', 'image/jpeg', 'bdb97fb1dd54a175eef2bbbbf4d2762b', 5);
INSERT INTO covers (id, filename, mime_type, md5_hash, book_id) VALUES (6, 'Медный всадник.jpeg', 'image/jpeg', '086cbd9609ee4f6853bb07e61998232b', 6);
INSERT INTO covers (id, filename, mime_type, md5_hash, book_id) VALUES (7, 'Отцы и дети.jpeg', 'image/jpeg', '8a4f9e2e979d10f83eef9ff1c8c041cb', 7);
INSERT INTO covers (id, filename, mime_type, md5_hash, book_id) VALUES (8, 'Сказка о царе Салтане.jpeg', 'image/jpeg', '2c9ccafd438bc646238f25364c848a10', 8);

-- 8 записей в таблице covers


-- ===== Таблица: genres =====

CREATE TABLE genres (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100)
);

INSERT INTO genres (id, name) VALUES (1, 'Фантастика');
INSERT INTO genres (id, name) VALUES (2, 'Детектив');
INSERT INTO genres (id, name) VALUES (3, 'Роман');
INSERT INTO genres (id, name) VALUES (4, 'Поэзия');
INSERT INTO genres (id, name) VALUES (5, 'Научная литература');
INSERT INTO genres (id, name) VALUES (6, 'Приключения');
INSERT INTO genres (id, name) VALUES (7, 'Триллер');
INSERT INTO genres (id, name) VALUES (8, 'Исторический роман');

-- 8 записей в таблице genres


-- ===== Таблица: reviews =====

CREATE TABLE reviews (
    id INTEGER PRIMARY KEY,
    book_id INTEGER,
    user_id INTEGER,
    rating INTEGER,
    text TEXT,
    created_at DATETIME NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);

INSERT INTO reviews (id, book_id, user_id, rating, text, created_at) VALUES (1, 1, 1, 5, 'Хорошая книга, поучительная', '2026-06-16 15:23:50.305459');
INSERT INTO reviews (id, book_id, user_id, rating, text, created_at) VALUES (2, 3, 2, 5, 'Отличная книга!', '2026-06-16 15:44:04.397371');

-- 2 записей в таблице reviews


-- ===== Таблица: roles =====

CREATE TABLE roles (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50),
    description TEXT
);

INSERT INTO roles (id, name, description) VALUES (1, 'admin', 'Полный доступ к системе');
INSERT INTO roles (id, name, description) VALUES (2, 'moderator', 'Может редактировать книги');
INSERT INTO roles (id, name, description) VALUES (3, 'user', 'Может оставлять рецензии и создавать подборки');

-- 3 записей в таблице roles


-- ===== Таблица: users =====

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    login VARCHAR(100),
    password_hash VARCHAR(255),
    last_name VARCHAR(100),
    first_name VARCHAR(100),
    patronymic VARCHAR(100) NOT NULL,
    role_id INTEGER,
    created_at DATETIME NOT NULL,
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

INSERT INTO users (id, login, password_hash, last_name, first_name, patronymic, role_id, created_at) VALUES (1, 'admin', 'scrypt:32768:8:1$0JUg9pMzl5qfrUrY$21caab5d1a6594acc7ca7261fd0b86966fd460465b4a15d9c1374603dc946166c8fcf6ec647ccb174e0200d1cc67347ff035891364582794ea4a58b8bea345a3', 'Администратор', 'Системный', NULL, 1, '2026-06-15 21:37:56.603112');
INSERT INTO users (id, login, password_hash, last_name, first_name, patronymic, role_id, created_at) VALUES (2, 'user', 'scrypt:32768:8:1$Dxpp1NQ5v95Ovf4w$6236bccaa560fa53dc647b4d644a2b42d68b581690b37501011ec82f8c134ba6e1d71589f12368e8d93ce14c405fd9f694ba181c2df74bfc88da3e0808d05e26', 'Тестовый', 'Пользователь', '', 3, '2026-06-16 15:32:28.941658');

-- 2 записей в таблице users

