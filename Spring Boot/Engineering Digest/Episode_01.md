# Install Java & IntelliJ

## Java Ecosystem Setup Explained
1. JDK (Java Development Kit)
JDK = tools to write + compile + run Java

Includes:
javac → compiler
java → runtime
JRE → runtime environment

Without JDK → you cannot build Java applications

Check:
java -version
javac -version

2. Java Installation
You install JDK from:
Oracle JDK
OpenJDK
Temurin (recommended)

After install → set JAVA_HOME
export JAVA_HOME=/path/to/jdk
export PATH=$JAVA_HOME/bin:$PATH

Spring Boot, Maven, Gradle all depend on JDK

3. Maven
Maven = build + dependency manager

It helps to:
Download libraries
Compile code
Run tests
Package jar/war

Uses:
pom.xml

Example:

<dependency>
  <groupId>org.springframework.boot</groupId>
  <artifactId>spring-boot-starter-test</artifactId>
</dependency>


Commands:
mvn clean install
mvn test

4. Gradle
Gradle = modern alternative to Maven
Faster, more flexible

Uses:
build.gradle

Example:
testImplementation 'org.springframework.boot:spring-boot-starter-test'

Commands:
gradle build
gradle test

5. In Spring Boot Project
You must have one of these
pom.xml   → Maven project
build.gradle → Gradle project

Otherwise → dependencies like JUnit will not work

6. Why developers use Maven/Gradle

Without them:
You must manually download jars
Add them to classpath
Manage versions yourself

With them:
One file handles everything