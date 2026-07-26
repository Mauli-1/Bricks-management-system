DB_CONFIG = {
    'host': 'localhost',
    'user': 'krishna',
    'password': 'mauli10',
    'database': 'bms_db',
    'charset': 'utf8mb4'
}

SQLALCHEMY_DATABASE_URI = (
    f"mysql+pymysql://{DB_CONFIG['user']}:{DB_CONFIG['password']}"
    f"@{DB_CONFIG['host']}/{DB_CONFIG['database']}?charset={DB_CONFIG['charset']}"
)
