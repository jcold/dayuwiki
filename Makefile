EVERKM ?= $(HOME)/.local/bin/everkm-publish
THEME ?= youlog

.PHONY: serve export clean

serve:
	$(EVERKM) serve --work-dir . --theme $(THEME)

export:
	$(EVERKM) serve --work-dir . --theme $(THEME) --export
	mkdir -p __everkm/dist/show
	cp -R __show/. __everkm/dist/show/

clean:
	rm -rf __everkm/dist __everkm/cache
