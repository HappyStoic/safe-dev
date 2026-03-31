make:
	docker build --tag safe-dev .

no-cache:
	docker build --no-cache --tag safe-dev .
