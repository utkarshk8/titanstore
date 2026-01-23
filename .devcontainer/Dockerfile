FROM mcr.microsoft.com/devcontainers/java:1-21-bullseye

# Fix expired Yarn GPG key issue before installing anything
RUN sudo rm -f /etc/apt/sources.list.d/yarn.list || true

# Install Maven once during image build
RUN apt-get update && apt-get install -y maven && rm -rf /var/lib/apt/lists/*
