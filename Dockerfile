FROM n8nio/n8n:1.98.1

USER root

RUN npm cache clean --force

RUN npm install @supabase/supabase-js@latest date-fns redis zod

USER node