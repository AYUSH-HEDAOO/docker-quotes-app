#1.Base image syntax

FROM openjdk:17-jdk-alpine

#2.working directory for app

WORKDIR /app


#3.copy the code from your host to container (working directory)

COPY src/Main.java /app/Main.java
COPY quotes.txt quotes.txt

#4. run the commands to install libraries or to compile code

RUN javac Main.java

#5.Expose the port

Expose 8000

#6.serve the app / keep it running
CMD ["java","Main"]

