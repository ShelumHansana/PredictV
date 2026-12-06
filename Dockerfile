# One image: builds the React app, then serves it and the API with uvicorn.
FROM node:22-slim AS web
WORKDIR /web
COPY frontend/package*.json ./
RUN npm ci --no-audit --no-fund
COPY frontend ./
RUN npm run build

FROM python:3.12-slim
RUN useradd -m -u 1000 appuser
WORKDIR /srv
COPY backend/requirements.txt backend/
RUN pip install --no-cache-dir -r backend/requirements.txt
COPY backend backend
# retrain so the saved models match the scikit-learn version in this image
RUN python backend/ml/train.py
COPY --from=web /web/dist frontend/dist
RUN mkdir -p /srv/backend/data && chown -R appuser:appuser /srv && chmod -R 777 /srv/backend/data
USER appuser
ENV COOKIE_SECURE=1
ENV PORT=7860
EXPOSE 7860
WORKDIR /srv/backend
CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-7860}"]
