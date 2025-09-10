# Use an official Tomcat base image
FROM tomcat:9.0-jdk8

# Remove default ROOT app (optional, to avoid conflicts)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your WAR file into Tomcat’s webapps directory
COPY target/gamutkart.war /usr/local/tomcat/webapps/ROOT.war

# Expose Tomcat default port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
