import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@SpringBootApplication
@RestController
public class DemoController {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST controller!";
    }

    @GetMapping("/info")
    public String getInfo() {
        return "This is a Spring Boot application with a REST endpoint";
    }

    public static void main(String[] args) {
        SpringApplication.run(DemoController.class, args);
    }
}