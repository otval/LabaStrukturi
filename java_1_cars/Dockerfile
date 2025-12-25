FROM tomcat:11.0-jdk17

RUN rm -rf /usr/local/tomcat/webapps/*

RUN wget -O /usr/local/tomcat/lib/postgresql-42.7.3.jar \
    https://repo1.maven.org/maven2/org/postgresql/postgresql/42.7.3/postgresql-42.7.3.jar

COPY /target/myCars.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]