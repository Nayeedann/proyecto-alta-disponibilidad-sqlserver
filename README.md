# Alta disponibilidad en Microsoft SQL Server con Always On sobre Windows Server 2022

Proyecto final de Sistemas Operativos I · Universidad Privada de Tacna · Escuela Profesional de Ingeniería de Sistemas · 2026
Docente: Dr. Renzo Alberto Taco Coayla

**Sitio del proyecto:** https://nayeedann.github.io/proyecto-alta-disponibilidad-sqlserver/

## Qué resuelve
Una base de datos en un solo servidor deja de atender cuando ese servidor falla. El laboratorio usa dos réplicas de SQL Server 2022 en un grupo de disponibilidad Always On con confirmación síncrona y conmutación automática.

![Arquitectura lógica](img/arquitectura-logica.png)

| Máquina | IP | Función |
|---|---|---|
| DC-SRV01 | 192.168.20.10 | Dominio `ad-ha.test`, DNS, testigo de quórum y respaldos |
| SQL-SRV01 | 192.168.20.21 | Réplica de SQL Server |
| SQL-SRV02 | 192.168.20.22 | Réplica de SQL Server |
| CL-SQLHA | 192.168.20.30 | Clúster de Windows (WSFC) |
| LST-SQLHA | 192.168.20.40 | Listener al que se conectan las aplicaciones |

La replicación usa una red aparte (192.168.40.x).

## Resultados
Se ejecutaron los 13 casos de prueba (CP-01 a CP-13). En la segunda verificación, al apagar el nodo principal el servicio volvió en 38 s sin perder ventas confirmadas. El detalle está en el [Plan de pruebas](documentos/Plan_de_Pruebas.pdf).

## Contenido del repositorio
| Carpeta | Contenido |
|---|---|
| [documentos/](documentos) | Informe, artículo IMRD, manuales, plan de pruebas y presentación |
| [scripts/host/](scripts/host) | Creación de las máquinas virtuales y simulación de fallas (equipo anfitrión) |
| [scripts/vm/](scripts/vm) | Dominio, clúster, SQL Server, grupo de disponibilidad y pruebas (PowerShell) |
| [scripts/sql/](scripts/sql) | Base de datos, endpoint, grupo, monitoreo y respaldos (T-SQL) |
| [scripts/pruebas-ssms/](scripts/pruebas-ssms) | Consultas para demostrar las pruebas desde Management Studio |
| [scripts/web/](scripts/web) | Página de ventas que muestra qué nodo atiende |
| [evidencias/](evidencias) | Capturas y datos de las ejecuciones |
| [referencias/](referencias) | Lecturas en PDF |
| [unidad1/](unidad1) | Entregables de la primera unidad |

## Cómo reproducirlo
Requisitos: VirtualBox, instaladores de Windows Server 2022 y SQL Server 2022 Developer, y un equipo con 16 GB de RAM. Los pasos completos están en el [Manual de despliegue](documentos/Manual_de_Despliegue.pdf) y el uso, en el [Manual de usuario](documentos/Manual_de_Usuario.pdf). Los scripts de `scripts/vm` van numerados en el orden de ejecución. Las contraseñas no están en el repositorio: se escriben al ejecutar.

## Equipo
- Quispe Cancapa, Nayeli Daniela
- Mendoza Valdivia, Milagros del Rosario
- Concori Calizaya, Diego Anthony
- Estela Orellana, Vania Yesenia
- Contreras Vargas, Eva Milen
