package com.videotoaudio.model;

public class SupportedFormat {
    private String format;
    private String codec;
    private String mimeType;
    private String extension;
    private String description;

    public SupportedFormat(String format, String codec, String mimeType, String extension, String description) {
        this.format = format;
        this.codec = codec;
        this.mimeType = mimeType;
        this.extension = extension;
        this.description = description;
    }

    // Getters
    public String getFormat() { return format; }
    public String getCodec() { return codec; }
    public String getMimeType() { return mimeType; }
    public String getExtension() { return extension; }
    public String getDescription() { return description; }
}