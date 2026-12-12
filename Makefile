DOCKER := $(if $(shell which podman),podman,docker)

IMAGES := $(patsubst Dockerfile.%,%,$(wildcard Dockerfile.*))

TAG := linux-$(shell uname -m)

.PHONY: all $(IMAGES) $(addsuffix -nocache,$(IMAGES))

all: $(IMAGES)

$(IMAGES): %: Dockerfile.%
	$(DOCKER) build --rm --pull -t 'dustalov/$*:$(TAG)' -f '$<' .

$(addsuffix -nocache,$(IMAGES)): %-nocache: Dockerfile.%
	$(DOCKER) build --rm --no-cache --pull -t 'dustalov/$*:$(TAG)' -f '$<' .
