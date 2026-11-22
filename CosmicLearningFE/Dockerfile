# ── Stage 1: Build Flutter web ─────────────────────────────────────────────
FROM ghcr.io/cirruslabs/flutter:stable AS build
WORKDIR /app

# Cache pub dependencies before copying source (invalidates only on pubspec changes)
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get

# Copy all source files (web/models/ GLBs are included here — they end up in build/web/models/)
COPY . .
RUN flutter build web --release

# ── Stage 2: Serve with nginx ───────────────────────────────────────────────
FROM nginx:alpine
COPY --from=build /app/build/web /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
