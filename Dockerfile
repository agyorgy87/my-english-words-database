# Dockerfile
# Uses Oracle MySQL LTS (8.4 at time of writing). You can switch to mysql:latest if you prefer.
FROM mysql:8.4

# Optional: add custom MySQL configuration (character set, etc.)
# Put your .cnf files in ./conf.d on your host
COPY ./conf.d/ /etc/mysql/conf.d/

# Optional: initialization scripts (SQL or sh). These run ON FIRST CONTAINER START
# and after the data dir is empty. Put files in ./initdb on your host.
COPY ./initdb/ /docker-entrypoint-initdb.d/

# Healthcheck uses the root password you pass at runtime
HEALTHCHECK --interval=10s --timeout=5s --retries=6 \
  CMD mysqladmin ping -h 127.0.0.1 -uroot -p"$MYSQL_ROOT_PASSWORD" || exit 1

EXPOSE 3306
