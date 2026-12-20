FROM python:3.12-alpine
WORKDIR /app
COPY index.html /app/index.html
EXPOSE 3000
CMD ["sh", "-c", "python3 -m http.server ${PORT:-3000} --bind 0.0.0.0 --directory /app"]
