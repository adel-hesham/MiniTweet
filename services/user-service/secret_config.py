import os
from pathlib import Path
from urllib.parse import quote

SECRET_DIR = Path(os.getenv("SECRET_DIR", "/mnt/secrets"))


def read_secret(name: str, *, required: bool = False, default: str = "") -> str:
    value = os.getenv(name)
    if value:
        return value

    try:
        value = (SECRET_DIR / name).read_text(encoding="utf-8").strip()
        if value:
            return value
    except (FileNotFoundError, NotADirectoryError):
        pass

    if required:
        raise RuntimeError(f"missing secret {name} in {SECRET_DIR} or environment")
    return default


def read_database_url() -> str:
    value = read_secret("DATABASE_URL")
    if value:
        return value

    host = read_secret("db-host", required=True)
    port = read_secret("db-port", default="5432")
    username = read_secret("db-user", required=True)
    password = read_secret("db-password", required=True)
    database = read_secret("db-name", required=True)
    return (
        f"postgresql+psycopg2://{quote(username, safe='')}:{quote(password, safe='')}"
        f"@{host}:{port}/{quote(database, safe='')}"
    )


def read_rabbitmq_url() -> str:
    value = read_secret("RABBITMQ_URL")
    if value:
        return value

    username = read_secret("rabbitmq-user")
    password = read_secret("rabbitmq-password")
    if not username or not password:
        return ""

    host = read_secret("rabbitmq-host", default="rabbitmq-service:5672")
    vhost = read_secret("rabbitmq-vhost", default="")
    return (
        f"amqp://{quote(username, safe='')}:{quote(password, safe='')}"
        f"@{host}/{quote(vhost, safe='')}"
    )
