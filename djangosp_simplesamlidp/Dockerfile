FROM python:3.7.2-alpine3.9 as build
RUN apk --no-cache add build-base libffi-dev openssl-dev
WORKDIR /sp
COPY requirements.txt .
RUN pip install -r requirements.txt

FROM python:3.7.2-alpine3.9
RUN apk --no-cache add xmlsec
COPY --from=build /usr/local/lib/python3.7/site-packages /usr/local/lib/python3.7/site-packages
