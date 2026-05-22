# Actividad EA2 — Despliegue de Grafana con Docker Compose y AWS ECS

**INY1105 — Infraestructura de Aplicaciones I**  
DuocUC · Escuela de Informática y Telecomunicaciones · 2026/1

---

## Instrucciones

### 1. Crea tu propio repositorio desde este template

1. Haz clic en el botón **"Use this template"** → **"Create a new repository"**
2. En el campo **Repository name** escribe: `iny1105-ea2-grafana-nombre-apellido` (usa tu nombre real)
3. Selecciona **Private**
4. Haz clic en **"Create repository"**

> **Importante:** El repositorio debe quedar en **tu cuenta personal** de GitHub, no en la cuenta del curso.  
> El nombre debe seguir el formato `iny1105-ea2-grafana-nombre-apellido` exactamente.

---

### 2. Clona tu repositorio y comienza a trabajar

```bash
git clone https://github.com/tu-usuario/iny1105-ea2-grafana-nombre-apellido.git
cd iny1105-ea2-grafana-nombre-apellido
```

---

### 3. Estructura del proyecto

Este repositorio ya contiene la estructura base. Tu tarea es completar los archivos marcados con `# TODO`:

```
iny1105-ea2-grafana-nombre-apellido/
├── Dockerfile            ← completar: LABEL y VOLUME
├── docker-compose.yml    ← completar: Named Volume, Bind Mount y variable de entorno
├── .dockerignore         ← ya configurado
├── .gitignore            ← ya configurado
├── README.md             ← este archivo
└── logs/                 ← directorio para el Bind Mount (no se sube a Git)
```

---

### 4. Flujo de trabajo

```
[1] Completar Dockerfile y docker-compose.yml
        ↓
[2] Validar localmente con Docker Compose
        ↓
[3] Publicar imagen en Amazon ECR
        ↓
[4] Desplegar en AWS ECS Fargate
        ↓
[5] Hacer push de tus cambios a GitHub con las evidencias
```

---

### 5. Comandos de validación local

Una vez completados los archivos, verifica que todo funciona:

```bash
# Construir la imagen
docker compose build

# Iniciar el servicio
docker compose up -d

# Verificar que está corriendo
docker compose ps

# Revisar logs en tiempo real
docker compose logs -f grafana

# Verificar el Bind Mount (deben aparecer archivos de Grafana)
ls -la ./logs/

# Inspeccionar el Named Volume
docker volume inspect $(basename $(pwd))_grafana_data
```

Accede a Grafana en: **http://localhost:3000**  
Usuario: `admin` · Contraseña: `clinica2026`

---

### 6. Entregables en este repositorio

Al finalizar, tu repositorio debe contener:

| # | Archivo / evidencia | Descripción |
|---|---|---|
| 1 | `Dockerfile` | Completado con LABEL y VOLUME |
| 2 | `docker-compose.yml` | Completado con Named Volume, Bind Mount y variable de entorno |
| 3 | `evidencias/01_compose_ps.png` | Captura: `docker compose ps` con estado `running` |
| 4 | `evidencias/02_grafana_local.png` | Captura: interfaz de Grafana en `http://localhost:3000` |
| 5 | `evidencias/03_logs_host.png` | Captura: contenido del directorio `./logs/` |
| 6 | `evidencias/04_ecr_imagen.png` | Captura: imagen visible en la consola ECR |
| 7 | `evidencias/05_ecs_running.png` | Captura: tarea ECS en estado `RUNNING` con IP pública |
| 8 | `evidencias/06_grafana_aws.png` | Captura: interfaz de Grafana accesible desde la IP pública de ECS |

Crea el directorio `evidencias/` en tu repositorio y agrega las capturas antes de hacer push.

---

### 7. Subir tu trabajo

```bash
# Agregar todos los cambios
git add .
git commit -m "feat: Grafana containerizado con persistencia dual - Nombre Apellido"

# Subir a tu repositorio
git push origin main
```

---

*Docente: Rodrigo Aguilar G. — r.aguilarg@profesor.duoc.cl*
