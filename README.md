# D-04: Volumes und Persistenz

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new?quickstart=1)

## NovaTech-Szenario
Die NovaTech-Datenbank läuft jetzt als Container — aber nach einem Neustart sind alle IoT-Sensordaten weg! Sarah Müller aus der Produktion eskaliert: "Wir haben drei Tage Messdaten verloren." Tom muss Persistenz implementieren.

## Lernziele
- Das Problem flüchtiger Container-Daten verstehen
- Named Volumes erstellen und verwalten
- Bind Mounts für Entwicklungsumgebungen nutzen
- Volume-Backup-Strategien kennenlernen

## 🚀 Schnellstart mit GitHub Codespaces

1. Klicke auf **"Open in GitHub Codespaces"**
2. Docker ist sofort verfügbar
3. Port-Forwarding für PostgreSQL (5432) und Web (8080) ist vorkonfiguriert

### Was ist vorinstalliert?
- Docker Engine + Compose
- Port-Forwarding für Ports 5432, 8080

## Aufgaben

### Aufgabe 1: Datenverlust erleben
Führe `aufgaben/volume_aufgabe.sh` aus und erlebe, wie Daten ohne Volume verloren gehen.

### Aufgabe 2: Bind Mounts
Arbeite `aufgaben/bind_mount.sh` durch und nutze Bind Mounts für Live-Reload in der Entwicklung.

### Aufgabe 3: Volume-Management
Führe `aufgaben/volume_management.sh` aus und lerne Volume-Backup und -Migration.

## Lösung
Die Musterlösungen findest du im Ordner `loesung/`.
