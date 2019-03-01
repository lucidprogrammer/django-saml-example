#!/bin/sh

DEV="${DEV:-""}"
APP_NAME="${APP_NAME:-""}"

if [ -z "${DEV}" ]; then
    gunicorn ${APP_NAME}.wsgi
else
    gunicorn --reload ${APP_NAME}.wsgi
fi
