# ⚽ Base de Datos - Club de Fútbol Amateur

Este proyecto define el **modelo relacional completo** para la gestión de un **club deportivo de fútbol**, abarcando tanto la administración de entrenamientos, eventos deportivos, jugadores y patrocinadores, como la infraestructura y los recursos humanos del club.

---

## 🧩 Descripción del Proyecto

El script `Club futbol.sql` crea el esquema `e_deportivo` en MySQL, el cual organiza toda la información necesaria para gestionar la operación integral de un club deportivo amateur.  
Incluye entidades como jugadores, entrenadores, equipos, programas de entrenamiento, eventos, sedes, patrocinadores, y voluntarios.

Este diseño busca facilitar:
- El registro y control de jugadores, entrenadores y árbitros.
- La planificación de entrenamientos y partidos.
- La gestión de sedes, complejos deportivos y equipamiento.
- La relación entre eventos, equipos, árbitros, comisarios y patrocinadores.
- El seguimiento de acciones ocurridas en partidos (goles, tarjetas, sustituciones, etc.).

---

## 🗄️ Estructura del Esquema

El esquema principal se llama **`e_deportivo`** e incluye más de 20 tablas relacionadas por **claves foráneas**.

### Tablas principales:
| Categoría | Tablas |
|------------|--------|
| 🧑‍🤝‍🧑 Personas | `jugador`, `entrenador`, `arbitro`, `comisario`, `voluntario` |
| ⚽ Competencias | `evento`, `accion_partido`, `evento_equipo`, `evento_arbitro`, `evento_comisario`, `evento_voluntario` |
| 🏋️‍♂️ Entrenamientos | `programa_entrenamiento`, `sesion`, `sesion_jugador`, `programa_categoria` |
| 🏠 Infraestructura | `sede`, `ciudad`, `complejo_deportivo`, `equipamiento`, `mantenimiento_equipo`, `lugar_evento` |
| 💰 Patrocinio | `entidad_patrocinadora`, `patrocinadora_evento` |
| 🧢 Equipos y categorías | `equipo`, `categoria`, `equipo_jugador`, `posicion` |

---

## 🔑 Relaciones Destacadas

- Un **jugador** pertenece a una **categoría** y ocupa una **posición** específica.  
- Un **equipo** agrupa varios jugadores mediante la tabla `equipo_jugador`.  
- Un **evento** (torneo, amistoso, interno) se asocia con **equipos**, **árbitros**, **comisarios** y **voluntarios**.  
- Cada **programa de entrenamiento** tiene un **entrenador**, varias **sesiones**, y puede aplicarse a distintas **categorías**.  
- Los **complejos deportivos** pertenecen a una **sede**, la cual está ubicada en una **ciudad**.  
- Las **entidades patrocinadoras** pueden financiar uno o varios eventos.

---

## ⚙️ Requisitos

- **MySQL 8.0** o superior  
- Editor de base de datos (por ejemplo: **MySQL Workbench**, **DBeaver**, **HeidiSQL**, o **VS Code con extensión SQL Tools**)

---

## 🚀 Instrucciones de Uso

1. Clona este repositorio:
   ```bash
   git clone https://github.com/usuario/club-futbol-bd.git

2. Abre el archivo en tu editor de SQL:
   ```bash
   Club futbol.sql

3. Ejecuta todo el script en MySQL:
   ```sql
   SOURCE ./Club futbol.sql;
   ```

4. Verifica la creación del esquema:
   ```sql
   SHOW DATABASES;
   USE e_deportivo;
   SHOW TABLES;


## 📚 Créditos
Desarrollado por: **Claudia Tatiana Villamizar Márquez**
📅 Año: 2025
📘 Proyecto Académico - Normalization Eventos Deportivos