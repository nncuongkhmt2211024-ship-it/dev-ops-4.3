FROM alpine:3.19
RUN apk add --no-cache postgresql-client
CMD ["sh", "-c", "pg_isready -h $DB_HOST -p 5432 -U $DB_USER && echo 'Backend ket noi an toan toi Postgres qua storex-net!'; tail -f /dev/null"]