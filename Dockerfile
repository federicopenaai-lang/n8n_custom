FROM n8nio/n8n:stable

USER root

RUN npm cache clean --force

RUN npm install @supabase/supabase-js date-fns redis zod

USER node