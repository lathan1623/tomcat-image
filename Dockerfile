FROM alpine:3.22.2

USER root

WORKDIR $CATALINA_HOME/webapps

COPY ./build/libs/*.war .

RUN ../bin/catalina.sh
