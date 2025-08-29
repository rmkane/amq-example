.DEFAULT_GOAL := build

DOCKER ?= docker
MVN ?= mvn
WORKERS ?= 3

.PHONY: help build up down scale pub logs clean

help: Makefile # Show available commands
	@printf "Usage: make \033[93m<target>\033[0m\n\n"
	@printf "Available targets:\n"
	@awk -F':.*#' '/^[A-Za-z0-9_.-]+:.*#/ { \
		printf "  \033[93m%-20s\033[0m \033[92m%s\033[0m\n", $$1, $$2 \
	}' $<
	@printf "\n\033[93mWeb Interface:\033[0m\n"
	@printf "  \033[93m%-20s\033[0m \033[92m%s\033[0m\n" "http://localhost:8080" "Producer web interface"
	@printf "  \033[93m%-20s\033[0m \033[92m%s\033[0m\n" "http://localhost:8080/swagger-ui.html" "REST API docs"

build: # build common-lib (if present) + services + images
	$(MVN) -q -DskipTests -f common/bom/pom.xml install
	[ -f common/lib/pom.xml ] && $(MVN) -q -DskipTests -f common/lib/pom.xml install || true
	$(MVN) -q -DskipTests -f producer-service/pom.xml package
	$(MVN) -q -DskipTests -f worker-service/pom.xml package
	$(DOCKER) compose build --no-cache

up: # start broker + apps
	$(DOCKER) compose up -d

down: # stop & remove
	$(DOCKER) compose down -v

scale: # scale workers (WORKERS=N)
	$(DOCKER) compose up -d --scale worker=$(WORKERS)

pub: # publish N messages (N=10)
	curl -sS -X POST "http://localhost:8080/api/publish?count=$${N:-10}" | jq .

logs: # follow worker logs
	$(DOCKER) compose logs -f worker

clean: # wipe targets/images
	$(DOCKER) compose down -v --remove-orphans || true
	rm -rf common/lib/target producer-service/target worker-service/target
