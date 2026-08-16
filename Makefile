name := $(shell jq -r .name config.json)
version := $(shell jq -r .version config.json)

TARGET = build/$(name)

TESTS := $(wildcard test/*.txt)

all: $(TARGET)

$(TARGET): config.json src/wordcount.c
	mkdir -p build
	gcc src/wordcount.c \
		-DNAME='"'$(name)'"' \
		-DVERSION='"'$(version)'"' \
		-o$(TARGET)

clean:
	rm -rf build

check: $(TESTS)

test/%.txt: $(TARGET)
	@./$(TARGET) < $@ | diff $(@:.txt=.expected) -

# check: $(TARGET)
# 	@for test in test/*.txt ; do \
# 		./$(TARGET) < $$test > $${test%.txt}.actual ; \
# 		diff $${test%.txt}.actual $${test%.txt}.expected ; \
# 		CODE=$$? ; \
# 		rm $${test%.txt}.actual ; \
# 		if [ $$CODE -ne 0 ] ; then exit 1 ; fi ; \
# 	done

# # 	rm -rf build