FROM python:3.11-slim

# Prevent interactive prompts during apt install
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies (including netcat for DB wait, and gettext for envsubst)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libssl-dev \
    zlib1g-dev \
    libbz2-dev \
    libreadline-dev \
    libsqlite3-dev \
    wget \
    curl \
    libffi-dev \
    liblzma-dev \
    libpq-dev \
    netcat-openbsd \
    gettext-base \
    npm \
    libreoffice \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Install Python dependencies
RUN pip install --upgrade pip && \
    pip install "psycopg[binary,pool]" pyproject-toml pycountry pycurrency gunicorn && \
    pip install proteus==8.0.0 trytond==8.0.0 trytond-currency==8.0.0 \
        trytond-party-avatar==8.0.0 trytond-account-product==8.0.0 \
        trytond-sale==8.0.0 trytond-stock_supply==8.0.0

# Install SAGE Edu Modules
RUN pip install akademy-party~=8.0.0 \
    akademy-company~=8.0.0 \
    akademy-classe~=8.0.0 \
    akademy-classe-evaluation~=8.0.0 \
    akademy-matriculation~=8.0.0 \
    akademy-matriculation-confirmation~=8.0.0

# Download and extract Tryton SAO (Frontend)
RUN wget https://downloads.tryton.org/8.0/tryton-sao-8.0.0.tgz && \
    tar -xvzf tryton-sao-8.0.0.tgz && \
    rm tryton-sao-8.0.0.tgz

RUN cd package && npm install --production --legacy-peer-deps && cd ..

# SAGE Education custom frontend modifications
COPY sage-edu/frontend/ /app/package/
COPY sage-edu/trytond.conf /app/trytond.conf.template
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Unprivileged user (HOME is required for the LibreOffice profile in reports)
RUN useradd --uid 1000 --create-home --shell /usr/sbin/nologin tryton && \
    mkdir -p /app/data && \
    chown tryton:tryton /app/data

# The generated trytond.conf goes to /tmp (writable by any user)
ENV TRYTOND_CONFIG=/tmp/trytond.conf

USER tryton
EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=5s --start-period=120s --retries=5 \
  CMD curl -fs http://localhost:8000/ > /dev/null || exit 1

ENTRYPOINT ["/app/entrypoint.sh"]
CMD ["gunicorn", "trytond.application:app", \
     "--bind", "0.0.0.0:8000", \
     "--worker-class", "gthread", "--workers", "2", "--threads", "4", \
     "--timeout", "120", "--access-logfile", "-"]