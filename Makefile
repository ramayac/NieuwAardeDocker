IMAGE_NAME = nieuwe-aarde-game
USER_ID = $(shell id -u)
GROUP_ID = $(shell id -g)

# Build the docker image
build:
	docker build --platform linux/386 -t $(IMAGE_NAME) .

# Run the game with X11, GPU, and Audio support
run:
	@echo "Ensuring X11 permissions..."
	@xhost +local:docker > /dev/null || true
	docker run --rm -it \
		--name $(IMAGE_NAME) \
		-e DISPLAY=$(DISPLAY) \
		-v /tmp/.X11-unix:/tmp/.X11-unix \
		--device /dev/dri:/dev/dri \
		--privileged \
		$(IMAGE_NAME)

# Stop and remove any running container
stop:
	docker stop $(IMAGE_NAME) || true
	docker rm $(IMAGE_NAME) || true

# Remove the built image
clean:
	docker rmi $(IMAGE_NAME) || true

.PHONY: build run stop clean
