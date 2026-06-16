import sqlite3
import os
from datetime import datetime


def dump_database():
    db_path = 'instance/app.db'
    if not os.path.exists(db_path):
        print('База данных не найдена!')
        return

    # Создаём файл дампа с датой
    timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
    dump_file = f'database_dump_{timestamp}.sql'

    conn = sqlite3.connect(db_path)

    with open(dump_file, 'w', encoding='utf-8') as f:
        # Записываем заголовок
        f.write('-- ============================================\n')
        f.write('-- ДАМП БАЗЫ ДАННЫХ "Электронная библиотека"\n')
        f.write(f'-- Дата создания: {datetime.now().strftime("%d.%m.%Y %H:%M:%S")}\n')
        f.write('-- ============================================\n\n')

        # Получаем список таблиц
        cursor = conn.cursor()
        cursor.execute("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name;")
        tables = cursor.fetchall()

        for table in tables:
            table_name = table[0]
            f.write(f'\n-- ===== Таблица: {table_name} =====\n\n')

            # Получаем структуру таблицы
            cursor.execute(f"PRAGMA table_info({table_name})")
            columns = cursor.fetchall()

            # SQL для создания таблицы
            create_sql = f"CREATE TABLE {table_name} (\n"
            col_defs = []
            for col in columns:
                col_name = col[1]
                col_type = col[2]
                is_nullable = '' if col[3] else ' NOT NULL'
                is_pk = ' PRIMARY KEY' if col[5] else ''
                col_defs.append(f"    {col_name} {col_type}{is_nullable}{is_pk}")

            # Добавляем внешние ключи
            cursor.execute(f"PRAGMA foreign_key_list({table_name})")
            fks = cursor.fetchall()
            for fk in fks:
                col_defs.append(f"    FOREIGN KEY ({fk[3]}) REFERENCES {fk[2]}({fk[4]})")

            create_sql += ',\n'.join(col_defs)
            create_sql += '\n);\n'
            f.write(create_sql + '\n')

            # Получаем данные из таблицы
            cursor.execute(f"SELECT * FROM {table_name}")
            rows = cursor.fetchall()

            if rows:
                # Получаем имена колонок
                col_names = [col[1] for col in columns]
                placeholders = ', '.join(['?' for _ in col_names])

                for row in rows:
                    # Экранируем строки
                    values = []
                    for val in row:
                        if val is None:
                            values.append('NULL')
                        elif isinstance(val, str):
                            # Экранируем кавычки
                            escaped = val.replace("'", "''")
                            values.append(f"'{escaped}'")
                        else:
                            values.append(str(val))

                    insert_sql = f"INSERT INTO {table_name} ({', '.join(col_names)}) VALUES ({', '.join(values)});"
                    f.write(insert_sql + '\n')

                f.write(f'\n-- {len(rows)} записей в таблице {table_name}\n')
            else:
                f.write(f'-- Нет данных в таблице {table_name}\n')

            f.write('\n')

    conn.close()

    print(f'Дамп базы данных создан: {dump_file}')
    print(f'   Размер: {os.path.getsize(dump_file)} байт')


if __name__ == '__main__':
    dump_database()