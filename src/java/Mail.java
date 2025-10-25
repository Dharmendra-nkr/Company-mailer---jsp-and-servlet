package com.company.mailer;

import java.util.Date;
import java.util.UUID;

/**
 * This class is the Model (or Java Bean) for a single email.
 * It acts as a container to hold email data fetched from the database.
 */
public class Mail {
    
    private UUID id; // The unique ID of the email
    private String sender;
    private String subject;
    private String snippet; // A short preview of the message content
    private Date sent_time;

    // Getters and Setters for all fields
    
    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public String getSender() {
        return sender;
    }

    public void setSender(String sender) {
        this.sender = sender;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getSnippet() {
        return snippet;
    }

    public void setSnippet(String snippet) {
        this.snippet = snippet;
    }

    public Date getSent_time() {
        return sent_time;
    }

    public void setSent_time(Date sent_time) {
        this.sent_time = sent_time;
    }
}