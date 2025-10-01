FROM n8nio/n8n:latest

USER root

RUN npm install date-fns redis zod axios date-fns-tz crypto-js

USER node