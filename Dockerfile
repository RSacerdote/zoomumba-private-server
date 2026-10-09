FROM python:3-bookworm

ADD . /project
WORKDIR /project
RUN pip install -r requirements.txt

# Gunicorn instead of Flask's development server. One worker (some state, like the
# registered user count, lives in memory), several threads for the many parallel requests.
CMD [ "gunicorn", "--workers", "1", "--threads", "8", "--bind", "0.0.0.0:5050", "app:app" ]
