FROM eclipse-temurin:17-jre-alpine

RUN	addgroup -S docker && \
	adduser -S -D -h /opt/tomcat -s /sbin/nologin -G docker docker && \
	mkdir -p /opt/tomcat && \
	wget -c https://downloads.apache.org/tomcat/tomcat-9/v9.0.111/bin/apache-tomcat-9.0.111.tar.gz && \
	tar xf apache-tomcat-9.0.111.tar.gz -C /opt/tomcat && \
	chown -R docker: /opt/tomcat/ && \
	chmod +x /opt/tomcat/apache-tomcat-9.0.111/bin/*.sh

ENV CATALINA_HOME=/opt/tomcat/apache-tomcat-9.0.111

COPY ./build/libs/*.war $CATALINA_HOME/webapps/

USER docker

WORKDIR $CATALINA_HOME/bin

CMD ["./catalina.sh", "run"]
