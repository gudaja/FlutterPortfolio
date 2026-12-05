# Optymalizowany Dockerfile dla Flutter Web (najpierw: flutter build web --release)
FROM nginx:alpine

# Poprawki bezpieczeństwa pakietów Alpine nowsze niż obraz bazowy.
RUN apk upgrade --no-cache

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY ./build/web/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
