from sqlalchemy import create_engine
from scripts.config.settings import POSTGRES_CONFIG

DATABASE_URL = (
    f"postgresql+psycopg2://"
    f"{POSTGRES_CONFIG['user']}:"
    f"{POSTGRES_CONFIG['password']}@"
    f"{POSTGRES_CONFIG['host']}:"
    f"{POSTGRES_CONFIG['port']}/"
    f"{POSTGRES_CONFIG['database']}"
)

engine = create_engine(DATABASE_URL)