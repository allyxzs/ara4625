CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4625-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4625 demo
grafico:
	./bin/ara4625 grafico assets/grafico.svg
serve:
	./bin/ara4625 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4625 demo
	./bin/ara4625 grafico /tmp/ara4625-grafico.svg
	diff assets/grafico.svg /tmp/ara4625-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4625-bin
clean:
	rm -f bin/ara4625-bin
