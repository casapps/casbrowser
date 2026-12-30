IMAGE := casjaysdev/blood:latest
VERSION := $(or $(shell if test -s release.txt; then cat release.txt; fi),devel)
BUILD_COMMIT ?= $(or $(GITHUB_SHA),uncommitted)
BUILD_EPOCH ?= $(or $(SOURCE_DATE_EPOCH),$(shell date +%s))
define build_date
$(shell date -u -d "@$(1)" +%Y-%m-%d)
endef
BUILD_DATE := $(call build_date,$(BUILD_EPOCH))
PROJECT_TEMP ?= $(or $(TMPDIR),$(HOME)/.local/tmp)/casapps/casbrowser
ARTIFACT_DIR ?= $(PROJECT_TEMP)/artifacts
BLOOD_CACHE ?= $(PROJECT_TEMP)/blood/cache
RUN_ID := $(shell od -An -N4 -tx4 /dev/urandom | tr -d ' ')
RUN_NAME := casbrowser-$(RUN_ID)
DOCKER := docker run --rm --name $(RUN_NAME) -v "$(PWD)":/work -v "$(ARTIFACT_DIR)":/artifacts -v "$(BLOOD_CACHE)":/blood-cache -e BLOOD_PKG_CACHE=/blood-cache -w /work --entrypoint blood $(IMAGE)

.PHONY: build release docker test clean help

build:
	mkdir -p "$(ARTIFACT_DIR)" "$(BLOOD_CACHE)"
	$(DOCKER) pkg fetch
	$(DOCKER) build casbrowser.main --dev -o "/artifacts/casbrowser-$(VERSION)"
	mkdir -p "$(ARTIFACT_DIR)/locales" "$(ARTIFACT_DIR)/data"
	cp src/common/i18n/locales/*.json "$(ARTIFACT_DIR)/locales/"
	cp src/data/site-policy-seed.csv "$(ARTIFACT_DIR)/data/"
	cp src/data/public_suffix_list.dat "$(ARTIFACT_DIR)/data/"
	cp LICENSE.md "$(ARTIFACT_DIR)/"
	printf '{"version":"%s","commit":"%s","build_epoch":%s,"build_date":"%s"}\n' "$(VERSION)" "$(BUILD_COMMIT)" "$(BUILD_EPOCH)" "$(BUILD_DATE)" > "$(ARTIFACT_DIR)/build-info.json"

release:
	mkdir -p "$(ARTIFACT_DIR)" "$(BLOOD_CACHE)"
	$(DOCKER) pkg fetch
	$(DOCKER) build casbrowser.main --release -o "/artifacts/casbrowser-$(VERSION)"
	mkdir -p "$(ARTIFACT_DIR)/locales" "$(ARTIFACT_DIR)/data"
	cp src/common/i18n/locales/*.json "$(ARTIFACT_DIR)/locales/"
	cp src/data/site-policy-seed.csv "$(ARTIFACT_DIR)/data/"
	cp src/data/public_suffix_list.dat "$(ARTIFACT_DIR)/data/"
	cp LICENSE.md "$(ARTIFACT_DIR)/"
	printf '{"version":"%s","commit":"%s","build_epoch":%s,"build_date":"%s"}\n' "$(VERSION)" "$(BUILD_COMMIT)" "$(BUILD_EPOCH)" "$(BUILD_DATE)" > "$(ARTIFACT_DIR)/build-info.json"

docker:
	docker build --build-arg BUILD_VERSION="$(VERSION)" --build-arg BUILD_COMMIT="$(BUILD_COMMIT)" --build-arg BUILD_EPOCH="$(BUILD_EPOCH)" --build-arg BUILD_DATE="$(BUILD_DATE)" -t casbrowser:local -f docker/Dockerfile .

test:
	mkdir -p "$(ARTIFACT_DIR)" "$(BLOOD_CACHE)"
	$(DOCKER) pkg fetch
	$(DOCKER) check
	$(DOCKER) lint
	$(DOCKER) test

clean:
	if test -d "$(ARTIFACT_DIR)"; then rm -r -- "$(ARTIFACT_DIR)"; fi

help:
	@printf '%s\n' 'build    Build a development executable in project temp' 'release  Build a release executable in project temp' 'docker   Build the runtime container image' 'test     Run Blood check, lint, and tests in Docker' 'clean    Remove project build artifacts' 'help     Show these targets'
