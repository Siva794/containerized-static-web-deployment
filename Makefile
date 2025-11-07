IMAGE ?= static-site:latest
PORT ?= 8080

build:
	podman build -t $(IMAGE) -f Containerfile .

run:
	podman run --rm -p $(PORT):80 $(IMAGE)

stop:
	@cid=$$(podman ps -q --filter ancestor=$(IMAGE)); \
	if [ -n "$$cid" ]; then podman stop $$cid; else echo "No running container for $(IMAGE)"; fi

push-ghcr:
	@if [ -z "$$GHCR_USER" ] || [ -z "$$GHCR_TOKEN" ]; then \
	echo "Set GHCR_USER and GHCR_TOKEN env vars first."; exit 1; fi; \
	podman login ghcr.io -u $$GHCR_USER -p $$GHCR_TOKEN; \
	podman tag $(IMAGE) ghcr.io/$$GHCR_USER/static-site:latest; \
	podman push ghcr.io/$$GHCR_USER/static-site:latest
