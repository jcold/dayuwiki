EVERKM ?= $(HOME)/.local/bin/everkm-publish
THEME ?= youlog

.PHONY: serve export clean

serve:
	$(EVERKM) serve --work-dir . --theme $(THEME)

export:
	$(EVERKM) serve --work-dir . --theme $(THEME) --export

clean:
	rm -rf __everkm/dist __everkm/cache
