PKG := toy

build:
	nix build
	docker load < result
	rm result

run:
	docker run --rm -it $(PKG)

clean:
	docker rmi $(PKG)


.PHONY: db
db: ; @cat -- README.md
