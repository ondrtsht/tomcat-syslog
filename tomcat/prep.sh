mkdir log4j
cd log4j
curl -OL https://dlcdn.apache.org/tomcat/tomcat-11/v11.0.18/bin/apache-tomcat-11.0.18.tar.gz
curl -OL https://downloads.apache.org/tomcat/tomcat-11/v11.0.18/bin/apache-tomcat-11.0.18.tar.gz.sha512
sha512sum -c apache-tomcat-11.0.18.tar.gz.sha512

curl -OL https://repository.apache.org/content/repositories/releases/org/apache/logging/log4j/log4j-appserver/2.25.3/log4j-appserver-2.25.3.jar
curl -OL https://repository.apache.org/content/repositories/releases/org/apache/logging/log4j/log4j-appserver/2.25.3/log4j-appserver-2.25.3.jar.sha1
echo ' log4j-appserver-2.25.3.jar' >> log4j-appserver-2.25.3.jar.sha1
sha1sum -c log4j-appserver-2.25.3.jar.sha1

curl -OL https://repository.apache.org/content/repositories/releases/org/apache/logging/log4j/log4j-api/2.25.3/log4j-api-2.25.3.jar
curl -OL https://repository.apache.org/content/repositories/releases/org/apache/logging/log4j/log4j-api/2.25.3/log4j-api-2.25.3.jar.sha1
echo ' log4j-api-2.25.3.jar' >> log4j-api-2.25.3.jar.sha1
sha1sum -c log4j-api-2.25.3.jar.sha1

curl -OL https://repository.apache.org/content/repositories/releases/org/apache/logging/log4j/log4j-core/2.25.3/log4j-core-2.25.3.jar
curl -OL https://repository.apache.org/content/repositories/releases/org/apache/logging/log4j/log4j-core/2.25.3/log4j-core-2.25.3.jar.sha1
echo ' log4j-core-2.25.3.jar' >> log4j-core-2.25.3.jar.sha1
sha1sum -c log4j-core-2.25.3.jar.sha1



curl -OL https://repo.maven.org/maven2/ch/qos/logback/access/logback-access-tomcat/2.0.9/logback-access-tomcat-2.0.9.jar
curl -OL https://repo.maven.org/maven2/ch/qos/logback/access/logback-access-tomcat/2.0.9/logback-access-tomcat-2.0.9.jar.sha512
echo ' logback-access-tomcat-2.0.9.jar' >> logback-access-tomcat-2.0.9.jar.sha512
sha512sum -c logback-access-tomcat-2.0.9.jar.sha512

curl -OL https://repo.maven.org/maven2/ch/qos/logback/access/logback-access-common/2.0.9/logback-access-common-2.0.9.jar
curl -OL https://repo.maven.org/maven2/ch/qos/logback/access/logback-access-common/2.0.9/logback-access-common-2.0.9.jar.sha512
echo ' logback-access-common-2.0.9.jar' >> logback-access-common-2.0.9.jar.sha512
sha512sum -c logback-access-common-2.0.9.jar.sha512

curl -OL https://repo.maven.org/maven2/ch/qos/logback/logback-core/1.5.27/logback-core-1.5.27.jar
curl -OL https://repo.maven.org/maven2/ch/qos/logback/logback-core/1.5.27/logback-core-1.5.27.jar.sha512
echo ' logback-core-1.5.27.jar' >> logback-core-1.5.27.jar.sha512
sha512sum -c logback-core-1.5.27.jar.sha512

