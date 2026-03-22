# Use a 32-bit Debian base image (multi-arch aware)
FROM --platform=linux/386 debian:bullseye-slim

# Prevent interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies for OpenGL, X11, and Audio
RUN apt-get update && apt-get install -y --no-install-recommends \
    libglu1-mesa \
    libgl1 \
    libx11-6 \
    libpulse0 \
    libasound2 \
    libstdc++6 \
    libgcc-s1 \
    libvorbisfile3 \
    libogg0 \
    && rm -rf /var/lib/apt/lists/*


# Copy the game files into the container
# We assume the Dockerfile is in the project root
COPY . .

# Set the library path to include the 'data' directory where libopengal.so.1 lives
ENV LD_LIBRARY_PATH=/game/data:$LD_LIBRARY_PATH

# Set the entry point to the game binary
RUN chmod +x ./NieuweAarde
ENTRYPOINT ["./NieuweAarde"]
