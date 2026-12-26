PAGES=$(wildcard pages/*.html)
ASSETS=$(wildcard assets/*)

all: public $(subst pages/,public/,$(PAGES))

public/%.html: pages/%.html layout/before.html layout/after.html
	./scripts/buildpage.sh $<

public: $(ASSETS)
	mkdir -p public
	cp -r $? public/
	touch public

clean:
	rm -rf public/

.PHONY: all clean
