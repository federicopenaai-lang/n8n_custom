FROM n8nio/n8n:latest

USER root

RUN npm install @supabase/supabase-js axios date-fns zod

USER node