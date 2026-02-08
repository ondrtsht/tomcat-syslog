# cd ~/tomcat-syslog/tomcat && podman rm -f tomcat && podman build -t tomcat . && podman run -d -p 8080:8080 --name tomcat tomcat && podman logs -f tomcat
# podman run -itd --name tomcat tomcat
# podman exec -it tomcat /bin/bash
FROM rockylinux/rockylinux:8.10
RUN dnf -y update && \
    dnf -y install langpacks-ja && \
    dnf -y install java-21-openjdk-devel.x86_64 && \
    dnf -y clean all
RUN ln -sf /usr/share/zoneinfo/Asia/Tokyo /etc/localtime

# Tomcat
ARG TOMCAT_TARBALL_BASE=apache-tomcat-11.0.18
COPY ${TOMCAT_TARBALL_BASE}.tar.gz /tmp
WORKDIR /opt
RUN tar xvfz /tmp/${TOMCAT_TARBALL_BASE}.tar.gz && \
    ln -s ${TOMCAT_TARBALL_BASE} tomcat && \
    rm -f /tmp/${TOMCAT_TARBALL_BASE}.tar.gz
ENV CATALINA_HOME /opt/tomcat
ENV CATALINA_BASE $CATALINA_HOME

# log4j2
WORKDIR $CATALINA_BASE/log4j
COPY log4j $CATALINA_BASE/log4j

# logback-access-tomcat
ARG LOGBACK_REPO=https://repo1.maven.org/maven2/ch/qos/logback
ARG LOGBACK_ACCESS_TOMCAT_REPO=${LOGBACK_REPO}/access/logback-access-tomcat
ADD ${LOGBACK_ACCESS_TOMCAT_REPO}/2.0.9/logback-access-tomcat-2.0.9.jar $CATALINA_BASE/lib
ARG LOGBACK_ACCESS_COMMON_REPO=${LOGBACK_REPO}/access/logback-access-common
ADD ${LOGBACK_ACCESS_COMMON_REPO}/2.0.9/logback-access-common-2.0.9.jar $CATALINA_BASE/lib
ARG LOGBACK_CORE_REPO=${LOGBACK_REPO}/logback-core
ADD ${LOGBACK_CORE_REPO}/1.5.27/logback-core-1.5.27.jar $CATALINA_BASE/lib
COPY conf/logback-access.xml $CATALINA_HOME/conf

# https://www.syslog-ng.com/community/b/blog/posts/sending-logs-logstash-syslog-ng
# https://github.com/papertrail/logback-syslog4j

COPY bin/setenv.sh $CATALINA_HOME/bin
COPY conf/server.xml $CATALINA_HOME/conf
WORKDIR $CATALINA_HOME/bin
ENTRYPOINT ["./catalina.sh", "run"]
