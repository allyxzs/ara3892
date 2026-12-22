CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3892-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3892 demo
grafico:
	./bin/ara3892 grafico assets/grafico.svg
serve:
	./bin/ara3892 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3892 demo
	./bin/ara3892 grafico /tmp/ara3892-grafico.svg
	diff assets/grafico.svg /tmp/ara3892-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3892-bin
clean:
	rm -f bin/ara3892-bin
