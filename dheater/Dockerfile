FROM python:3.11-slim

LABEL maintainer="Sofinco <levouinse@github.com>"
LABEL description="Sofinco-DHEater - D(HE)at Attack Tool"
LABEL repository="https://github.com/levouinse/sofinco-dheater"

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

WORKDIR /usr/src/dheater

COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

COPY . .
RUN pip3 install --no-cache-dir .

USER nobody

ENTRYPOINT ["dheat"]
CMD ["--help"]

