FROM n8nio/n8n:latest

USER root

# RUN npm cache clean --force

RUN npm install date-fns redis zod axios date-fns-tz

USER node