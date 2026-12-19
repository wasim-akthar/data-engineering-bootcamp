"""Shared MySQL connection setup for the mini-project scripts."""

from pathlib import Path
import os

import mysql.connector
from dotenv import load_dotenv


load_dotenv(Path(__file__).with_name(".env"))


def get_connection(database):
    settings = {
        "host": os.getenv("MYSQL_HOST", "localhost"),
        "user": os.getenv("MYSQL_USER", "root"),
        "password": os.getenv("MYSQL_PASSWORD", ""),
    }

    server = mysql.connector.connect(**settings)
    cursor = server.cursor()
    try:
        cursor.execute(f"CREATE DATABASE IF NOT EXISTS `{database}`")
    finally:
        cursor.close()
        server.close()

    settings["database"] = database
    return mysql.connector.connect(**settings)
