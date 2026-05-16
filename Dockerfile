# Imagen base oficial de Grafana
FROM grafana/grafana:latest

# TODO: Agrega los metadatos LABEL
#       Campos requeridos: maintainer, version, description
#       Ejemplo: LABEL maintainer="tu-correo@example.com"

LABEL maintainer="ra.heneche@duocuc.cl" \
      version="1.0" \
      description="Servidor de monitoreo Grafana para gestión de infraestructura clínica"



# TODO: Declara el VOLUME para persistir los datos de Grafana
#       Directorio de datos de la aplicación: /var/lib/grafana
#       Directorio de logs del servicio:      /var/log/grafana

VOLUME ["/var/lib/grafana", "/var/log/grafana"]


# Puerto de la interfaz web de Grafana
EXPOSE 3000

# El CMD ya está definido en la imagen base — no es necesario redefinirlo
