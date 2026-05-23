# Imagen base oficial de Grafana
FROM grafana/grafana:latest

# LABEL — metadatos de la imagen
LABEL maintainer="Felipe Gonzalez"
LABEL version="1.0.0"
LABEL description="Solucion de monitoreo Grafana para clinica privada con persistencia dual"

# VOLUME — directorios que deben persistir
# /var/lib/grafana → dashboards y configuracion
# /var/log/grafana → logs del sistema
VOLUME ["/var/lib/grafana", "/var/log/grafana"]

# Puerto de la interfaz web de Grafana
EXPOSE 3002

# CMD ya definido en imagen base — no redefinir
