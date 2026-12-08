FROM alpine:3.24
LABEL Author="@ytabuchi"

# Install curl and httpie
RUN apk update && \
    apk --no-cache add curl

# Install MySQL and PostreSQL client
ENV LANG=C.UTF-8
ENV LANGUAGE=en_US:
RUN apk --no-cache add mysql-client && \
    printf '[client]\ndefault-character-set=utf8mb4\n' >> /etc/my.cnf
RUN apk --no-cache add postgresql-client
RUN apk upgrade

RUN addgroup -g 1100 appusers && \
    adduser -D -h /home/appuser -s /bin/sh -u 1101 -G appusers appuser

WORKDIR /home/appuser

USER appuser
