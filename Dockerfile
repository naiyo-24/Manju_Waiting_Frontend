# Stage 1: Build Flutter Web
FROM ghcr.io/cirruslabs/flutter:stable AS build

WORKDIR /app
COPY . .

RUN flutter pub get
RUN flutter build web --release
RUN BUILD_ID=$(date +%s) && \
    sed -i "s|src=\"flutter_bootstrap\.js\"|src=\"flutter_bootstrap.js?v=${BUILD_ID}\"|g" /app/build/web/index.html && \
    sed -i "s|\"mainJsPath\":\"main\.dart\.js\"|\"mainJsPath\":\"main.dart.js?v=${BUILD_ID}\"|g" /app/build/web/flutter_bootstrap.js

# Stage 2: Serve with Nginx on port 5176
FROM nginx:alpine

COPY --from=build /app/build/web /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 5176

CMD ["nginx", "-g", "daemon off;"]
