package com.videotoaudio.model;

import java.io.File;
import java.util.Date;

public class ExtractionRequest {
    private String id;
    private String sessionId;
    private String originalFileName;
    private String videoFilePath;
    private String audioFilePath;
    private String audioFormat;
    private long videoSize;
    private long audioSize;
    private Status status;
    private Date uploadTime;
    private Date extractionStartTime;
    private Date extractionEndTime;
    private String errorMessage;
    private int progress;

    public enum Status {
        UPLOADING,
        UPLOADED,
        EXTRACTING,
        COMPLETED,
        FAILED,
        DOWNLOADED,
        CLEANED
    }

    public ExtractionRequest() {
        this.id = java.util.UUID.randomUUID().toString();
        this.uploadTime = new Date();
        this.status = Status.UPLOADING;
        this.progress = 0;
        this.audioFormat = "mp3";
    }

    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getSessionId() { return sessionId; }
    public void setSessionId(String sessionId) { this.sessionId = sessionId; }

    public String getOriginalFileName() { return originalFileName; }
    public void setOriginalFileName(String originalFileName) { this.originalFileName = originalFileName; }

    public String getVideoFilePath() { return videoFilePath; }
    public void setVideoFilePath(String videoFilePath) { this.videoFilePath = videoFilePath; }

    public String getAudioFilePath() { return audioFilePath; }
    public void setAudioFilePath(String audioFilePath) { this.audioFilePath = audioFilePath; }

    public String getAudioFormat() { return audioFormat; }
    public void setAudioFormat(String audioFormat) { this.audioFormat = audioFormat; }

    public long getVideoSize() { return videoSize; }
    public void setVideoSize(long videoSize) { this.videoSize = videoSize; }

    public long getAudioSize() { return audioSize; }
    public void setAudioSize(long audioSize) { this.audioSize = audioSize; }

    public Status getStatus() { return status; }
    public void setStatus(Status status) { this.status = status; }

    public Date getUploadTime() { return uploadTime; }
    public void setUploadTime(Date uploadTime) { this.uploadTime = uploadTime; }

    public Date getExtractionStartTime() { return extractionStartTime; }
    public void setExtractionStartTime(Date extractionStartTime) { this.extractionStartTime = extractionStartTime; }

    public Date getExtractionEndTime() { return extractionEndTime; }
    public void setExtractionEndTime(Date extractionEndTime) { this.extractionEndTime = extractionEndTime; }

    public String getErrorMessage() { return errorMessage; }
    public void setErrorMessage(String errorMessage) { this.errorMessage = errorMessage; }

    public int getProgress() { return progress; }
    public void setProgress(int progress) { this.progress = progress; }
}