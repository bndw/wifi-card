REPO ?= bndw/wifi-card
GITSHA=$(shell git rev-parse --short HEAD)
TAG_COMMIT=$(REPO):$(GITSHA)
TAG_LATEST=$(REPO):latest

# Reproducible archive: fixed file order, owners and timestamps.
TAR_FLAGS = --sort=name --owner=0 --group=0 --numeric-owner --mtime='@0' --format=gnu

all: dev

.PHONY: build
build:
	docker build -t $(TAG_LATEST) .

.PHONY: package
package:
	rm -rf dist release
	yarn build
	mkdir -p release
	tar $(TAR_FLAGS) -C dist -cf - . | gzip -n > release/site.tar.gz
	cd release && sha256sum site.tar.gz > site.tar.gz.sha256 && cat site.tar.gz.sha256

.PHONY: dev
dev:
	yarn
	yarn start

.PHONY: fmt
fmt:
	npx prettier --check ./src

.PHONY: fmt.write
fmt.write:
	npx prettier --write ./src

.PHONY: run
run:
	docker run --rm -p 8080:80 $(TAG_LATEST)

.PHONY: publish
publish:
	docker push $(TAG_LATEST)
	@docker tag $(TAG_LATEST) $(TAG_COMMIT)
	docker push $(TAG_COMMIT)
