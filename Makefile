docker-build-debug:
	docker build --no-cache -f ./docker/debug/Dockerfile -t debug .

docker-run-debug:
	docker compose -f ./docker/debug/docker-compose.yml up
