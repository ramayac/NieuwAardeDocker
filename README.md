# Nieuwe Aarde — Docker Image

A Docker container for running **Nieuwe Aarde**, a game by [Mandible Games](https://www.mandible.net/category/nieuwe-aarde/).

> **Disclaimer:** I am not the creator of this game. All credit goes to the original developer (Zorba) at Mandible Games. This repository only provides a Dockerized setup so the game can be run on modern systems.

## Why?

Nieuwe Aarde is a game I enjoyed and wanted to play again. Since it targets 32-bit Linux and has older library dependencies, running it on a modern system can be tricky.
This Docker image packages everything needed to run it in a Debian Bullseye (i386) container.

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) with support for `linux/386` images
- A working X11 display (for graphics, it will work with Wayland too)
- PulseAudio or ALSA (for sound)

## Usage

Build the Docker image:

```sh
make build
```

Run the game (automatically sets up X11 permissions):

```sh
make run
```

Stop a running container:

```sh
make stop
```

Remove the built image:

```sh
make clean
```

## Credits

- **Game:** Nieuwe Aarde by [Mandible Games](https://www.mandible.net/category/nieuwe-aarde/)

## License ?

The game and all its assets belong to their original creator(s). This repository only contains the Dockerfile and configuration needed to run the game in a container. See [data/licenses.txt](data/licenses.txt) for bundled library licenses.
