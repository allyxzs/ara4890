CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4890-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4890 demo
grafico:
	./bin/ara4890 grafico assets/grafico.svg
serve:
	./bin/ara4890 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4890 demo
	./bin/ara4890 grafico /tmp/ara4890-grafico.svg
	diff assets/grafico.svg /tmp/ara4890-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4890-bin
clean:
	rm -f bin/ara4890-bin
