FROM n8nio/n8n:latest

USER root

RUN npm install @supabase/supabase-js@1.35.7 axios date-fns zod

USER node