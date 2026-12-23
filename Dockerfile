# ai-classy sovereign layer
FROM python:3.11-slim
WORKDIR /app
COPY . .
RUN pip install -r requirements.txt
# Inside the container only; publish with: docker run -p 127.0.0.1:8080:8080 ...
ENV AI_CLASSY_HOST=0.0.0.0
CMD ["python", "dashboard.py"]
