#!/bin/bash
# Musterlösung: PostgreSQL mit Named Volume

# Volume erstellen
docker volume create novatech-pgdata

# Container mit Volume starten
docker run -d --name novatech-db \
  -e POSTGRES_PASSWORD=dev-password \
  -v novatech-pgdata:/var/lib/postgresql/data \
  postgres:16-alpine

# Daten schreiben
sleep 5
docker exec -it novatech-db psql -U postgres -c \
  "CREATE TABLE sensordaten (id serial, wert float, ts timestamp default now());
   INSERT INTO sensordaten (wert) VALUES (22.5), (23.1), (21.8);
   SELECT * FROM sensordaten;"

# Container löschen (Volume bleibt!)
docker rm -f novatech-db

# Neuen Container mit gleichem Volume starten
docker run -d --name novatech-db \
  -e POSTGRES_PASSWORD=dev-password \
  -v novatech-pgdata:/var/lib/postgresql/data \
  postgres:16-alpine

# Daten prüfen → Daten sind noch da!
sleep 5
docker exec -it novatech-db psql -U postgres -c "SELECT * FROM sensordaten;"

# Aufräumen
docker rm -f novatech-db
# docker volume rm novatech-pgdata  # Volume nur löschen wenn nicht mehr benötigt
