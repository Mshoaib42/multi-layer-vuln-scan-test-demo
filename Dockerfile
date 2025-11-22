FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# System dependencies (apt)
RUN apt-get update && apt-get install -y \
    python3 python3-pip python3-venv \
    build-essential cmake \
    curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# App directory
WORKDIR /app

# Copy files
COPY requirements.txt /app/requirements.txt
COPY cpp_app /app/cpp_app

# Install Python deps (pip)
RUN pip3 install --no-cache-dir -r requirements.txt

# Build C++ app
WORKDIR /app/cpp_app
RUN cmake . && make

WORKDIR /app
CMD ["bash"]
