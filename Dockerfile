#ΠΡΩΤΑ ΠΡΟΣΘΕΤΟΥΜΕ ΤΟ JDK
FROM openjdk:22-jdk
#ΑΝΤΙΓΡΑΦΗ ΤΟ JAR ΜΑΣ
ADD target/rest-demo.jar rest-demo.jar
#ΤΙ ΘΑ ΕΚΤΕΛΕΙ ΤΟ CONTAINER ΤΟΥ JDK ΚΑΤΑ ΤΗΝ ΕΚΚΙΝΗΣΗ
ENTRYPOINT ["java", "-jar", "/rest-demo.jar"]
#ΣΕ ΠΟΙΑ ΠΟΡΤΑ ΤΟΠΙΚΑ ΣΕ ΕΜΑΣ ΝΑ ΤΡΕΞΕΙ
EXPOSE 8080
