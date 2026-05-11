#!/bin/bash
# Aufgabe: PostgreSQL mit Named Volume

echo "=== Schritt 1: Named Volume erstellen ==="
# TODO: Erstelle ein Volume namens 'novatech-pgdata'
# docker volume create ???

echo ""
echo "=== Schritt 2: Container mit Volume starten ==="
# TODO: Starte PostgreSQL mit dem Volume gemountet auf /var/lib/postgresql/data
# docker run -d --name novatech-db \
#   -e POSTGRES_PASSWORD=dev-password \
#   -v ???:??? \
#   postgres:16-alpine

echo ""
echo "=== Schritt 3: Daten schreiben ==="
sleep 5
docker exec -it novatech-db psql -U postgres -c \
  "CREATE TABLE sensordaten (id serial, wert float, ts timestamp default now());
   INSERT INTO sensordaten (wert) VALUES (22.5), (23.1), (21.8);
   SELECT * FROM sensordaten;"

echo ""
echo "=== Schritt 4: Container löschen und neu starten ==="
# TODO: Lösche den Container (NICHT das Volume!) und starte einen neuen
# mit demselben Volume. Sind die Daten noch da?

echo ""
echo "=== Schritt 5: Prüfen ==="
sleep 5
docker exec -it novatech-db psql -U postgres -c "SELECT * FROM sensordaten;"
# Ergebnis? →
