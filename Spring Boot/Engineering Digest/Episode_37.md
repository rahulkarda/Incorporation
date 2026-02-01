# Ultimate Guide to Scheduling Tasks with Cron Jobs in Spring Boot

## What is Task Scheduling in Spring Boot
Task scheduling allows you to run code automatically at fixed times or intervals

Examples:
Run a job every day at 12 AM
Send reports every Monday
Clean DB every 10 minutes

Spring Boot supports this using:
@Scheduled
Cron expressions

## Enable Scheduling (Mandatory)
Add this to main application class

@SpringBootApplication
@EnableScheduling
public class DemoApplication {
    public static void main(String[] args) {
        SpringApplication.run(DemoApplication.class, args);
    }
}

Without @EnableScheduling, nothing runs

## Simple Scheduled Task (Fixed Rate)
@Component
public class SimpleScheduler {

    @Scheduled(fixedRate = 5000)
    public void runEvery5Seconds() {
        System.out.println("Task running every 5 seconds");
    }
}

Meaning:
Next execution starts 5 sec after previous start
Time unit → milliseconds

## Fixed Delay vs Fixed Rate

### Fixed Delay
@Scheduled(fixedDelay = 5000)
public void fixedDelayTask() {
    System.out.println("Runs 5 sec after previous execution ends");
}

### Fixed Rate
@Scheduled(fixedRate = 5000)
public void fixedRateTask() {
    System.out.println("Runs every 5 sec irrespective of execution time");
}

## Cron Jobs in Spring Boot
Cron Expression Format (Spring)
second minute hour day-of-month month day-of-week

Example:
0 30 10 * * *
→ Runs at 10:30 AM every day