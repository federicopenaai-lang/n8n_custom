FROM n8nio/n8n:latest

USER root

RUN npm install date-fns redis zod date-fns-tz libphonenumber-js

USER node