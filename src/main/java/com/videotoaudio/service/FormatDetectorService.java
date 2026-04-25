package com.videotoaudio.service;

import com.videotoaudio.model.SupportedFormat;
import com.videotoaudio.util.FFmpegUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

public class FormatDetectorService {
    private static final Logger logger = LoggerFactory.getLogger(FormatDetectorService.class);
    private static final List<SupportedFormat> SUPPORTED_AUDIO_FORMATS = new ArrayList<>();
    
    static {
        SUPPORTED_AUDIO_FORMATS.add(new SupportedFormat("MP3", "libmp3lame", "audio/mpeg", "mp3", "MPEG-1 Audio Layer 3 - Best compatibility"));
        SUPPORTED_AUDIO_FORMATS.add(new SupportedFormat("WAV", "pcm_s16le", "audio/wav", "wav", "Uncompressed WAV - High quality, large size"));
        SUPPORTED_AUDIO_FORMATS.add(new SupportedFormat("OGG", "libvorbis", "audio/ogg", "ogg", "OGG Vorbis - Good quality, open format"));
        SUPPORTED_AUDIO_FORMATS.add(new SupportedFormat("M4A", "aac", "audio/mp4", "m4a", "AAC - Apple compatible, good compression"));
        SUPPORTED_AUDIO_FORMATS.add(new SupportedFormat("FLAC", "flac", "audio/flac", "flac", "Lossless FLAC - Perfect quality, large size"));
    }

    public static List<SupportedFormat> getSupportedAudioFormats() {
        return SUPPORTED_AUDIO_FORMATS;
    }

    public static String detectVideoFormat(File videoFile) {
        if (videoFile == null || !videoFile.exists()) {
            return "unknown";
        }
        
        String videoInfo = FFmpegUtil.getVideoInfo(videoFile);
        if (videoInfo != null && videoInfo.toLowerCase().contains("video:")) {
            if (videoInfo.toLowerCase().contains("h264")) return "H.264";
            if (videoInfo.toLowerCase().contains("h265") || videoInfo.toLowerCase().contains("hevc")) return "H.265/HEVC";
            if (videoInfo.toLowerCase().contains("vp9")) return "VP9";
            if (videoInfo.toLowerCase().contains("vp8")) return "VP8";
            if (videoInfo.toLowerCase().contains("mpeg4")) return "MPEG-4";
        }
        
        return "Unknown";
    }

    public static String getRecommendedAudioFormat(File videoFile) {
        String videoFormat = detectVideoFormat(videoFile);
        
        switch (videoFormat) {
            case "H.265/HEVC":
            case "VP9":
                return "m4a";
            case "MPEG-4":
            case "H.264":
                return "mp3";
            default:
                return "mp3";
        }
    }

    public static boolean isAudioFormatSupported(String format) {
        for (SupportedFormat sf : SUPPORTED_AUDIO_FORMATS) {
            if (sf.getFormat().equalsIgnoreCase(format) || sf.getExtension().equalsIgnoreCase(format)) {
                return true;
            }
        }
        return false;
    }

    public static SupportedFormat getFormatInfo(String format) {
        for (SupportedFormat sf : SUPPORTED_AUDIO_FORMATS) {
            if (sf.getFormat().equalsIgnoreCase(format) || sf.getExtension().equalsIgnoreCase(format)) {
                return sf;
            }
        }
        return null;
    }
}