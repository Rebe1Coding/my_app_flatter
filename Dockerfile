# ──────────────────────────────────────────────────────────────────────────────
# Stage 1 — BUILD
# Uses the official Flutter image to compile the web app
# ──────────────────────────────────────────────────────────────────────────────
FROM ghcr.io/cirruslabs/flutter:stable AS builder

WORKDIR /app

# Copy the entire Flutter project into the container
COPY . .

# Fetch all pub dependencies
RUN flutter pub get

# Build the web release bundle (outputs to /app/build/web)
RUN flutter build web --release --web-renderer canvaskit

# ──────────────────────────────────────────────────────────────────────────────
# Stage 2 — SERVE
# Uses a lightweight Nginx image to serve the compiled static files
# ──────────────────────────────────────────────────────────────────────────────
FROM nginx:alpine AS runner

# Remove the default Nginx static content
RUN rm -rf /usr/share/nginx/html/*

# Copy the Flutter web build artifacts from the builder stage
COPY --from=builder /app/build/web /usr/share/nginx/html

# Copy our custom Nginx config for SPA (Single Page App) routing
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80
EXPOSE 80

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
