#!/bin/bash
# Volume-Management Befehle

echo "=== Volumes auflisten ==="
docker volume ls

echo ""
echo "=== Volume inspizieren ==="
# docker volume inspect novatech-pgdata
# Wo liegt das Volume auf dem Host-Filesystem?

echo ""
echo "=== Unbenutzte Volumes entfernen ==="
# docker volume prune
# Welche Volumes werden entfernt? Welche nicht?

echo ""
echo "=== Volume-Backup (Bonus) ==="
# Ein Volume sichern mit einem temporären Container:
# docker run --rm -v novatech-pgdata:/data -v $(pwd):/backup \
#   alpine tar czf /backup/pgdata-backup.tar.gz -C /data .
#
# Volume wiederherstellen:
# docker run --rm -v novatech-pgdata:/data -v $(pwd):/backup \
#   alpine tar xzf /backup/pgdata-backup.tar.gz -C /data
