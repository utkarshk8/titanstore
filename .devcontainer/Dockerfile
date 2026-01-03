FROM mcr.microsoft.com/devcontainers/java:1-21-bullseye

# Install Maven once during image build
RUN apt-get update && apt-get install -y maven && rm -rf /var/lib/apt/lists/*