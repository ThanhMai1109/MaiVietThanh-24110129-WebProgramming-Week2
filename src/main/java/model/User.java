package model;

/**
 * Model đơn giản chứa dữ liệu người dùng nhập từ form khảo sát (index.html).
 */
public class User {
    private String name;
    private String email;
    private String age;
    private String major;
    private String message;

    public User() {
    }

    public User(String name, String email, String age, String major, String message) {
        this.name = name;
        this.email = email;
        this.age = age;
        this.major = major;
        this.message = message;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getAge() {
        return age;
    }

    public void setAge(String age) {
        this.age = age;
    }

    public String getMajor() {
        return major;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }
}
