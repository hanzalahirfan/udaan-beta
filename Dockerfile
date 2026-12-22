FROM alpine:3.22 AS source
WORKDIR /source
ADD udaan-source.tar.gz /source/

FROM node:22-alpine AS web
WORKDIR /web
COPY --from=source /source/frontend/package*.json ./
RUN npm ci
COPY --from=source /source/frontend/ ./
RUN npm run build

FROM python:3.12-slim
WORKDIR /srv/backend
COPY --from=source /source/backend/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt "psycopg[binary]>=3.2"
COPY --from=source /source/backend/app/ ./app/
COPY --from=web /web/dist /srv/frontend/dist
RUN useradd -m udaan && mkdir /srv/data && chown udaan /srv/data
USER udaan
EXPOSE 8000
CMD ["sh", "-c", "exec uvicorn app.main:app --host 0.0.0.0 --port \"${PORT:-8000}\" --workers 1 --no-access-log --no-proxy-headers"]
