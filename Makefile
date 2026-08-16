name := $(shell jq -r .name config.json)
version := $(shell jq -r .version config.json)

TARGET = build/$(name)

TESTS := $(wildcard test/*.txt)
CHECKS := $(TESTS:.txt=.check)

.PHONY: all clean check

all: $(TARGET)

$(TARGET): config.json src/wordcount.c
	mkdir -p build
	gcc src/wordcount.c \
		-DNAME='"'$(name)'"' \
		-DVERSION='"'$(version)'"' \
		-o$(TARGET)

clean:
	rm -rf build

check: $(CHECKS)

test/%.check: test/%.txt test/%.expected $(TARGET)
	@./$(TARGET) < test/$*.txt | diff test/$*.expected -