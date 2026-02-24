DC=docker compose

up:
	$(DC) up -d

down:
	$(DC) down

build:
	$(DC) build

restart:
	$(DC) down && $(DC) up -d

logs:
	$(DC) logs -f

bash:
	$(DC) exec php sh

pgsql:
	$(DC) exec pgsql psql -U $$POSTGRES_USER $$POSTGRES_DB