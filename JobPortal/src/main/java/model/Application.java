package model;

public class Application {

    private int id;
    private String email;
    private String jobTitle;
    private String resume;

    // ✅ ADD THIS FIELD
    private String status;

    // 🔹 ID
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // 🔹 EMAIL
    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    // 🔹 JOB TITLE
    public String getJobTitle() {
        return jobTitle;
    }

    public void setJobTitle(String jobTitle) {
        this.jobTitle = jobTitle;
    }

    // 🔹 RESUME
    public String getResume() {
        return resume;
    }

    public void setResume(String resume) {
        this.resume = resume;
    }

    // ✅ STATUS (🔥 THIS FIXES YOUR ERROR)
    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}