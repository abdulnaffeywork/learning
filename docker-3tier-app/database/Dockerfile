FROM mariadb:10.6.4-focal

ENV MYSQL_DATABASE=example
ENV MYSQL_ROOT_PASSWORD_FILE=/run/secrets/db-password

CMD ["--default-authentication-plugin=mysql_native_password"]
