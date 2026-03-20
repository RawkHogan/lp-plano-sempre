# Estágio único: Nginx servindo o site estático
FROM nginx:alpine

# Remove a config padrão do nginx
RUN rm /etc/nginx/conf.d/default.conf

# Copia a config customizada
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copia os arquivos do site
COPY index.html /usr/share/nginx/html/index.html
COPY assets/ /usr/share/nginx/html/assets/

# Expõe a porta 80
EXPOSE 80

# Nginx em foreground (necessário para Docker)
CMD ["nginx", "-g", "daemon off;"]
