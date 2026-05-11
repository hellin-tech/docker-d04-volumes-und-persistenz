#!/bin/bash
# Aufgabe: Bind Mount für lokale Entwicklung

echo "=== HTML-Datei erstellen ==="
mkdir -p ./website
cat > ./website/index.html << 'HTML'
<!DOCTYPE html>
<html>
<head><title>NovaTech Dashboard</title></head>
<body>
  <h1>NovaTech IoT Dashboard</h1>
  <p>Sensor-Daten werden geladen...</p>
</body>
</html>
HTML

echo "=== Container mit Bind Mount starten ==="
# TODO: Starte einen nginx-Container, der den ./website Ordner
# auf /usr/share/nginx/html mountet.
# Tipp: -v $(pwd)/website:/usr/share/nginx/html:ro
# docker run -d --name dashboard -p 8080:80 -v ???:???:ro nginx:1.25-alpine

echo ""
echo "=== Teste: http://localhost:8080 ==="
echo "Ändere jetzt website/index.html auf deinem Rechner."
echo "Lade die Seite im Browser neu. Was passiert?"
echo "(Tipp: Änderungen sind sofort sichtbar – ohne Container-Neustart!)"
