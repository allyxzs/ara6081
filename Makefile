CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6081-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6081 demo
grafico:
	./bin/ara6081 grafico assets/grafico.svg
serve:
	./bin/ara6081 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6081 demo
	./bin/ara6081 grafico /tmp/ara6081-grafico.svg
	diff assets/grafico.svg /tmp/ara6081-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6081-bin
clean:
	rm -f bin/ara6081-bin
