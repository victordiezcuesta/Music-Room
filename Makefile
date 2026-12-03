.PHONY: install build start clean dev api-install mobile mobile-android db-up db-down db-restart db-logs db-shell

# Dependencies
install:
	npm install

# Database (Docker Compose)
db-up:
	docker compose up -d database

db-down:
	docker compose stop database

db-restart:
	docker compose restart database

db-logs:
	docker compose logs -f database

db-shell:
	docker compose exec database psql -U $${POSTGRES_USER:-music_room} -d $${POSTGRES_DB:-music_room}

# Backend
dev:
	npm run dev --workspace=@music-room/api

build:
	npm run build --workspace=@music-room/api

start:
	npm run start --workspace=@music-room/api

api-install:
	npm install --workspace=@music-room/api

# Mobile
mobile:
	npm run start --workspace=mobile

mobile-android:
	npm run android --workspace=mobile

# Cleanup
clean:
	rm -rf apps/api/dist
