FROM python:3.7.2-alpine3.9 as build
RUN pip install --upgrade pip
RUN apk --no-cache add --virtual .build build-base libffi-dev openssl-dev libxml2-dev libxslt-dev xmlsec-dev
RUN apk --no-cache add xmlsec
WORKDIR /app
COPY start.sh .
CMD ["/app/start.sh"]
COPY requirements.txt .
RUN chmod +x /app/start.sh && pip install -r requirements.txt
