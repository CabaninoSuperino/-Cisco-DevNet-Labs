#!/bin/bash
rm -rf tempdir
docker rm -f samplerunning >/dev/null 2>&1 || true

mkdir -p tempdir/templates tempdir/static
cp sample_app.py tempdir/.
cp -r templates/* tempdir/templates/.
cp -r static/* tempdir/static/.

cat <<'DOCKERFILE' > tempdir/Dockerfile
FROM python:3.12-slim
RUN pip install --no-cache-dir flask
COPY ./static /home/myapp/static/
COPY ./templates /home/myapp/templates/
COPY sample_app.py /home/myapp/
EXPOSE 8080
CMD python3 /home/myapp/sample_app.py
DOCKERFILE

docker build -t sampleapp tempdir
docker run -t -d -p 8080:8080 --name samplerunning sampleapp
docker ps -a
