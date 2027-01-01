FROM python:3.12-slim

# Java runs the TLA+ checks
RUN apt-get update && \
    apt-get install -y --no-install-recommends default-jre-headless && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY fvs-test/requirements.txt fvs-test/
RUN pip install --no-cache-dir -r fvs-test/requirements.txt

COPY . .

# The TLC model checker, so the TLA+ checks also work offline
ADD https://github.com/tlaplus/tlaplus/releases/download/v1.8.0/tla2tools.jar tla/specs/

CMD ["python", "fvs-test/experiment_runner.py"]
