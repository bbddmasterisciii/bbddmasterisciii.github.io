---
layout: page
title: SQLite - PRAGMA
---

Los `PRAGMA` de SQLite son instrucciones especiales que permiten consultar y modificar parámetros internos de la base de datos. Son especialmente útiles para ajustar el rendimiento, controlar la integridad de los datos y configurar la concurrencia.

Aquí tienes una recopilación de los **PRAGMA usados para este curso**.

Para conocer el resto de PRAGMAs de SQLite, visita la web [PRAGMA](https://www.sqlite.org/pragma.html){:target="_blank"}

## PRAGMA journal_mode=WAL

Activa el modo de registro de transacciones **WAL (Write-Ahead Logging)**.

SQLite utiliza un mecanismo de registro para garantizar que las operaciones de escritura sean seguras, incluso si se produce un error o se interrumpe el programa.

Por defecto, SQLite utiliza el modo `DELETE`, en el que las modificaciones se registran temporalmente en un archivo de journal.

Con `WAL`, el funcionamiento cambia:

- Las modificaciones se escriben primero en un archivo auxiliar llamado `database-wal`.
- Los cambios se incorporan posteriormente al archivo principal de la base de datos mediante un proceso denominado *checkpoint*.
- Las operaciones de lectura pueden continuar mientras otra conexión está escribiendo.
- Se mejora considerablemente la concurrencia cuando hay varios lectores y escritores.

### Ventajas:

- Mejora el rendimiento en muchos escenarios.
- Permite lecturas simultáneas con escrituras.
- Reduce los bloqueos entre lectores y escritores.

### Inconvenientes:

- Se generan archivos auxiliares `-wal` y `-shm`.
- Sigue existiendo la limitación de un único escritor simultáneo.
- No es adecuado para bases de datos ubicadas en sistemas de archivos de red que no proporcionen correctamente la coordinación necesaria.

### Activación con Python

`journal_mode=WAL` es una configuración persistente de la base de datos.

Por eso, es recomendable configurar WAL una sola vez, al inicializar la base de datos:

```python
db = sqlite3.connect(db_file)
db.execute("PRAGMA journal_mode=WAL")
```


## PRAGMA synchronous = NORMAL

Configura el nivel de sincronización de SQLite con el almacenamiento físico.

Es decir, determina con qué frecuencia SQLite fuerza la escritura de los datos pendientes desde la memoria al disco, utilizando operaciones como `fsync()`.

SQLite ofrece principalmente estos niveles:

| Nivel    | Comportamiento                                                         |
| -------- | ---------------------------------------------------------------------- |
| `OFF`    | No fuerza la sincronización. Mayor rendimiento, menor seguridad.       |
| `NORMAL` | Reduce las sincronizaciones para mejorar el rendimiento.               |
| `FULL`   | Fuerza una sincronización más estricta para garantizar la durabilidad. |
| `EXTRA`  | Añade garantías adicionales en determinados modos de journal.          |

Cuando utilizas `NORMAL`:
- La base de datos mantiene su consistencia incluso ante un corte de corriente.
- Sin embargo, las últimas transacciones confirmadas podrían perderse si el sistema se apaga inesperadamente antes de que se sincronicen físicamente los datos.
- En condiciones normales, las transacciones confirmadas permanecen disponibles.

### Activación con Python

`synchronous` es una configuración de cada conexión de la base de datos. Por eso, se debe configurar en la conexión de la misma:

```python
db = sqlite3.connect(db_file)
db.execute("PRAGMA synchronous=NORMAL")
```


## PRAGMA FOREIGN_KEYS=ON

Activa la comprobación de las claves foráneas (*Foreign Keys*).

Las claves foráneas permiten establecer relaciones entre tablas y garantizar la integridad referencial.

Por ejemplo, imagina estas dos tablas:

**Tabla clientes**

| id | nombre |
| -- | ------ |
| 1  | Juan   |
| 2  | María  |

**Tabla pedidos**

| id | cliente_id |
| -- | ---------- |
| 1  | 1          |
| 2  | 2          |

La tabla `pedidos` tiene una clave foránea que referencia a `clientes.id`.

```sql
CREATE TABLE clientes (
    id INTEGER PRIMARY KEY,
    nombre TEXT
);

CREATE TABLE pedidos (
    id INTEGER PRIMARY KEY,
    cliente_id INTEGER,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);
```

Con:
```sql
PRAGMA foreign_keys=ON;
```

SQLite comprueba que las relaciones sean correctas.

Por ejemplo:
```sql
INSERT INTO pedidos (id, cliente_id)
VALUES (3, 99);
```
Esta operación generará un error porque no existe ningún cliente con `id = 99`.

Sin activar las claves foráneas, SQLite no realiza estas comprobaciones.

### Activación con Python

`PRAGMA foreign_keys=ON` se configura por conexión, no globalmente para toda la base de datos. Por tanto, debes ejecutarlo en cada conexión que abras.

```python
db = sqlite3.connect(db_file)
db.execute("PRAGMA foreign_keys=ON")
```

