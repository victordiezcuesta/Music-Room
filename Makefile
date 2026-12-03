.PHONY: install build start clean dev api-install mobile mobile-android

# Dependencies
install:
	npm install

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
