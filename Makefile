CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5012-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5012 demo
grafico:
	./bin/ara5012 grafico assets/grafico.svg
serve:
	./bin/ara5012 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5012 demo
	./bin/ara5012 grafico /tmp/ara5012-grafico.svg
	diff assets/grafico.svg /tmp/ara5012-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5012-bin
clean:
	rm -f bin/ara5012-bin
