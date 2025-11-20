FROM n8nio/n8n:latest

USER root

#RUN mkdir /custom_modules && cd /custom_modules && \
#npm --no-audit --no-fund install countries-and-timezones@3.8.0

#RUN chown -R node:node /custom_modules
#ENV NODE_PATH=/custom_modules/node_modules

# Instalar librería dentro del árbol interno de n8n
# (único lugar que el task-runner permite cargar módulos externos)
RUN npm install --prefix /usr/local/lib/node_modules/n8n \
    countries-and-timezones@3.8.0 --no-audit --no-fund

# Ajustar permisos
RUN chown -R node:node /usr/local/lib/node_modules/n8n/node_modules

USER node