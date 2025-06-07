
# Optymalizowany Dockerfile dla Flutter Web
FROM nginx:alpine

# Kopiuj zbudowane pliki Flutter do nginx
COPY ./build/web/ /usr/share/nginx/html/

# Eksponuj port 80
EXPOSE 80

# Nginx startuje automatycznie
CMD ["nginx", "-g", "daemon off;"]