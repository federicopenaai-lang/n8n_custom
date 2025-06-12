FROM n8nio/n8n:latest

USER root

# ---- Cache Busting ----
# Este comentario con una fecha y hora se añade para forzar a Railway
# a invalidar su caché y reinstalar las dependencias.
# Si el problema persiste, simplemente cambia este número o fecha y haz un nuevo push.
# Cache Invalidation: 2025-06-12 17:00

RUN npm install -g @supabase/supabase-js axios date-fns zod

USER node