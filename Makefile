DATE ?= $(shell date +%Y-%m-%d)

.PHONY: all index FORCE

all: index

index: index.html

# Always rebuild so LASTUPDATED reflects today's date
index.html: index.template FORCE
	sed -e "s/LASTUPDATED/$(DATE)/g" index.template > index.html
