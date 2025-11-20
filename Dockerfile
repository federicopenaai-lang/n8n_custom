FROM n8nio/n8n:latest

USER root

RUN mkdir /custom_modules && cd /custom_modules && \
npm --no-audit --no-fund install countries-and-timezones@3.8.0

RUN chown -R node:node /custom_modules
ENV NODE_PATH=/custom_modules/node_modules

USER node