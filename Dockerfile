FROM maven:3.9.9-eclipse-temurin-21 AS build
RUN apt-get update && apt-get install -y --no-install-recommends unzip && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY gestion_deuda_source.zip /tmp/gestion_deuda_source.zip
RUN unzip -q /tmp/gestion_deuda_source.zip -d /app && test -f /app/pom.xml
COPY login.jsp /app/src/main/webapp/login.jsp
COPY index.jsp /app/src/main/webapp/index.jsp
COPY dashboard.jsp /app/src/main/webapp/dashboard.jsp
COPY RegistroServlet.java /app/src/main/java/controller/RegistroServlet.java
RUN mvn -B -DskipTests package

FROM tomcat:10.1-jdk21-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/Proyecto_Gestion_Deuda-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
