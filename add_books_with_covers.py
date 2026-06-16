from app import create_app, db
from app.models import Book, Cover, Genre
import os
import hashlib

app = create_app()

with app.app_context():
    # Удаляем старые книги
    # db.session.query(Book).delete()
    # db.session.commit()

    # Данные книг с картинками
    books_data = [
        {
            'title': 'Анна Каренина',
            'author': 'Лев Толстой',
            'year': 1877,
            'publisher': 'Русский вестник',
            'pages': 864,
            'description': 'Роман о трагической любви замужней женщины Анны Карениной и офицера Вронского на фоне светской жизни Петербурга и Москвы.',
            'genres': ['Роман'],
            'image': 'Анна Каренина.jpeg'
        },
        {
            'title': 'Война и мир',
            'author': 'Лев Толстой',
            'year': 1869,
            'publisher': 'Русский вестник',
            'pages': 1300,
            'description': 'Масштабное эпическое произведение, описывающее российское общество в эпоху Наполеоновских войн.',
            'genres': ['Роман', 'Исторический роман'],
            'image': 'Война и мир.jpeg'
        },
        {
            'title': 'Гарри Поттер и философский камень',
            'author': 'Дж.К. Роулинг',
            'year': 1997,
            'publisher': 'Bloomsbury',
            'pages': 223,
            'description': 'История о мальчике-волшебнике, который узнаёт о своём магическом происхождении и поступает в школу чародейства и волшебства.',
            'genres': ['Фантастика', 'Приключения'],
            'image': 'Гарри Поттер.jpeg'
        },
        {
            'title': 'Дубровский',
            'author': 'Александр Пушкин',
            'year': 1841,
            'publisher': 'Современник',
            'pages': 160,
            'description': 'Роман о благородном разбойнике Владимире Дубровском, который мстит за своего отца, но влюбляется в дочь своего врага.',
            'genres': ['Роман', 'Приключения'],
            'image': 'Дубровский.jpeg'
        },
        {
            'title': 'Критика чистого разума',
            'author': 'Иммануил Кант',
            'year': 1781,
            'publisher': 'Иоганн Фридрих Харткнох',
            'pages': 856,
            'description': 'Фундаментальный философский труд, в котором Кант исследует возможности и границы человеческого познания.',
            'genres': ['Научная литература'],
            'image': 'Критика чистого разума.jpeg'
        },
        {
            'title': 'Медный всадник',
            'author': 'Александр Пушкин',
            'year': 1833,
            'publisher': 'Современник',
            'pages': 50,
            'description': 'Поэма о трагической судьбе бедного чиновника Евгения, чья жизнь рушится во время наводнения в Петербурге.',
            'genres': ['Поэзия'],
            'image': 'Медный всадник.jpeg'
        },
        {
            'title': 'Отцы и дети',
            'author': 'Иван Тургенев',
            'year': 1862,
            'publisher': 'Русский вестник',
            'pages': 320,
            'description': 'Роман о конфликте поколений и нигилисте Базарове, который отрицает все устоявшиеся ценности.',
            'genres': ['Роман'],
            'image': 'Отцы и дети.jpeg'
        },
        {
            'title': 'Сказка о царе Салтане',
            'author': 'Александр Пушкин',
            'year': 1831,
            'publisher': 'Современник',
            'pages': 40,
            'description': 'Сказка о царе Салтане, о сыне его Гвидоне и о прекрасной царевне Лебеди.',
            'genres': ['Поэзия'],
            'image': 'Сказка о царе Салтане.jpeg'
        }
    ]

    for data in books_data:
        # Создаём книгу
        book = Book(
            title=data['title'],
            author=data['author'],
            year=data['year'],
            publisher=data['publisher'],
            pages=data['pages'],
            description=data['description']
        )
        db.session.add(book)
        db.session.flush()  # Получаем book.id

        # Добавляем жанры
        for genre_name in data['genres']:
            genre = Genre.query.filter_by(name=genre_name).first()
            if genre:
                book.genres.append(genre)
            else:
                # Создаём жанр если его нет
                new_genre = Genre(name=genre_name)
                db.session.add(new_genre)
                db.session.flush()
                book.genres.append(new_genre)

        db.session.commit()

        # Создаём запись об обложке
        image_path = os.path.join('app', 'static', 'images', data['image'])

        if os.path.exists(image_path):
            # Читаем файл для вычисления MD5
            with open(image_path, 'rb') as f:
                file_data = f.read()
                md5_hash = hashlib.md5(file_data).hexdigest()

            # Сохраняем в БД
            cover = Cover(
                filename=data['image'],
                mime_type='image/jpeg',
                md5_hash=md5_hash,
                book_id=book.id
            )
            db.session.add(cover)
            db.session.commit()
            print(f'✅ Добавлена книга "{data["title"]}" с обложкой')
        else:
            print(f'⚠️ Не найден файл: {image_path}')
            print(f'✅ Добавлена книга "{data["title"]}" без обложки')

    print('\n🎉 Все книги добавлены!')