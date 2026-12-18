.PHONY: build test demo grafico serve assets check clean
build:
	./bin/ara1589 --version
test:
	node --test tests/*.test.ts
demo:
	./bin/ara1589 demo
grafico:
	./bin/ara1589 grafico assets/grafico.svg
serve:
	./bin/ara1589 serve
assets:
	python3 tools/make_assets.py
check: test
	./bin/ara1589 grafico /tmp/ara1589-grafico-check.svg
	diff assets/grafico.svg /tmp/ara1589-grafico-check.svg
	./bin/ara1589 demo > /dev/null
	./bin/ara1589 plan exemplo/documentos.json > /dev/null
clean:
	rm -rf node_modules dist __pycache__ tools/__pycache__
