FROM alpine:3.24
LABEL Author="@ytabuchi"

ENV LANG=C.UTF-8
ENV LANGUAGE=en_US:

# Upgrade base packages, then install curl and the MySQL and PostgreSQL clients
RUN apk --no-cache upgrade && \
    apk --no-cache add curl mysql-client postgresql-client && \
    printf '[client]\ndefault-character-set=utf8mb4\n' >> /etc/my.cnf

RUN addgroup -g 1100 appusers && \
    adduser -D -h /home/appuser -s /bin/sh -u 1101 -G appusers appuser

WORKDIR /home/appuser

USER appuser
