FROM node:18-bullseye

RUN npm install -g n8n

USER root

RUN npm install @supabase/supabase-js@latest date-fns redis zod

USER node

WORKDIR /home/node/.n8n

EXPOSE 5678

CMD ["n8n"]