import os
import time
import psycopg2

def connect_db():
    # Usamos .get() con un valor por defecto para no romper el script
    dbname = os.getenv('DB_NAME', 'db_citas')
    user = os.getenv('DB_USER', 'postgres')
    password = os.getenv('DB_PASSWORD', 'admin_password')
    host = 'database' 

    print(f"--- Intentando conectar a la base de datos: {dbname} ---")
    
    while True:
        try:
            conn = psycopg2.connect(
                dbname=dbname, user=user, password=password, host=host
            )
            print("✅ ¡Conexión exitosa a PostgreSQL!")
            conn.close()
            break
        except Exception as e:
            print(f"❌ Error: {e}. Reintentando...")
            time.sleep(5)

if __name__ == "__main__":
    connect_db()
    while True: time.sleep(100)
