
## Introducción

Este es el código fuente del tutorial: [Backups Profesionales en PostgreSQL: pg_dump + pg_restore Completo (Dev, QA y Prod con Docker)](https://youtu.be/D0q-sBhbz08?si=b0mrhNj5k5o4d22R) 

## 💖 Apóyame

[Suscríbete](https://www.youtube.com/@CesarSebastianDev?sub_confirmation=1) a nuestro canal de YouTube

Si te ha servido este proyecto, puedes apoyar mi trabajo:

- ⭐ Deja una estrella al repo 
- ☕ Invítame un café: [Via PayPal](https://www.paypal.com/donate/?hosted_button_id=UNLT89FVZF6TE)

## Cómo usar este repositorio
Puedes clonar este repositorio

## Contribuciones

Las contribuciones son bienvenidas y serán completamente acreditadas.

Por favor, envía una solicitud de extracción si notas algún error o deseas mejorar el código fuente.

## Commands

---
## START THE CONTAINER

```
docker-compose up -d
```
---
## LIST RUNNING CONTAINERS

```
docker ps
```
---
## STOP THE CONTAINER

```
docker stop c-pg-server
```
---
## REMOVE EVERYTHING CREATED BY docker-compose, INCLUDING VOLUMNES

```
docker-compose down -v
```
---
## REMOVE THE CONTAINER MANUALLY

```
docker rm c-pg-server
```
---
## THESE 2 COMMANDS ALLOW YOU TO ACCESS TO THE CONTAINER
## ACCESS THE CONTAINER'S BASH

```
docker exec -it c-pg-server bash
```
---
## ACCESS THE CONTAINER'S SHELL
```
docker exec -it c-pg-server sh
```
---
## PG USER
```
psql -U postgres
```
---
## LIST ALL DATABASES INSIDE THE DOCKER CONTAINER
```
\list
```
---
## CLEAR TERMINAL
```
\! clear
```
---
## ACCESS THE SPECIFIC DATABASE DIRECTLY WITH ITS RIGHT PASSWORD.
```
psql -h localhost -U dev-user -d dev-employeesdb
```
```
psql -h localhost -U qa-user -d qa-employeesdb
```
```
psql -h localhost -U prod-user -d prod-employeesdb
```
---
## LIST TABLES
```
\dt
```
---
## DESCRIBE A TABLE
```
\d employees
```
---
## A SIMPLE QUERY
```
SELECT * FROM employees;
```
---
## TO EXIT
```
\q
```
---

# BACKUPS


pg_dump & pg_restore

---

## Backup all database using .sql
```
pg_dump -U dev-user -d dev-employeesdb -f ./my-dev-employeesdb-backup.sql
```
---
## Check the backup
```
ls 
```
---
## Show the info
```
cat my-dev-employeesdb-backup.sql 
```
---
## Only for specific table using .sql
```
pg_dump -U dev-user -d dev-employeesdb -t employees -f ./dev-employees-table-backup.sql 
```
---
## Backup all database using .tar
```
pg_dump -U dev-user -d dev-employeesdb -F tar -f ./my-dev-employeesdb-backup.tar
```
---
## Only for specific table
```
pg_dump -U dev-user -d dev-employeesdb -F tar -t employees -f ./dev-employees-table-backup.tar
```
---
# Restore a complete database
## Ignore the ownership
```
pg_restore -U qa-user -d qa-employeesdb -c --no-owner -v ./my-dev-employeesdb-backup.tar
```
---
## Restore only one table
```
pg_restore -U qa-user -d qa-employeesdb -t employees -c --no-owner -v ./dev-employees-table-backup.tar
```
---





