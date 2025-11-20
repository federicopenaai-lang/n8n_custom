FROM n8nio/n8n:latest

USER root

#RUN mkdir /custom_modules && cd /custom_modules && \
#npm --no-audit --no-fund install countries-and-timezones@3.8.0

#RUN chown -R node:node /custom_modules
#ENV NODE_PATH=/custom_modules/node_modules

# 1) Crear carpeta para dependencias externas
RUN mkdir -p /data/node_modules

# 2) Instalar el paquete en /data (no en el package.json de n8n)
#    --prefix /data creará /data/node_modules/...
RUN npm --no-audit --no-fund --prefix /data install countries-and-timezones@3.8.0

# 3) Crear node_modules dentro del árbol de n8n y linkear el paquete instalado
RUN mkdir -p /usr/local/lib/node_modules/n8n/node_modules && \
    ln -sf /data/node_modules/countries-and-timezones \
           /usr/local/lib/node_modules/n8n/node_modules/countries-and-timezones

# 4) Ajustar permisos (asegura que el usuario node pueda leer/ejecutar)
RUN chown -R node:node /data/node_modules && \
    chown -R node:node /usr/local/lib/node_modules/n8n/node_modules/countries-and-timezones

USER node