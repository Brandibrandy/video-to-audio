<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="Privacy Policy" />
</jsp:include>

<style>
    .legal-content {
        background: white;
        border-radius: 1rem;
        padding: 2rem;
        margin: 2rem 0;
        line-height: 1.8;
    }
    
    .legal-content h2 {
        color: #667eea;
        margin: 1.5rem 0 1rem;
    }
    
    .legal-content h3 {
        margin: 1rem 0 0.5rem;
    }
    
    .legal-content p {
        margin-bottom: 1rem;
    }
</style>

<div class="legal-content" data-aos="fade-up">
    <h1><i class="fas fa-shield-alt"></i> Privacy Policy</h1>
    <p>Last updated: January 1, 2024</p>
    
    <h2>1. Information We Collect</h2>
    <p>We do not collect or store any personal information. The video files you upload are temporarily stored for processing and are automatically deleted after conversion.</p>
    
    <h2>2. How We Use Your Information</h2>
    <p>Your uploaded video files are used solely for audio extraction. Once the extraction is complete and you have downloaded your audio file, the original video is immediately deleted from our servers.</p>
    
    <h2>3. Data Security</h2>
    <p>All file transfers are encrypted using SSL/TLS. We implement industry-standard security measures to protect your data during processing.</p>
    
    <h2>4. Cookies</h2>
    <p>We use only essential cookies to maintain your session. No tracking or analytics cookies are used.</p>
    
    <h2>5. Third-Party Services</h2>
    <p>We do not share your data with any third-party services. All processing happens on our secure servers.</p>
    
    <h2>6. Contact Us</h2>
    <p>If you have questions about this privacy policy, please contact us at privacy@videotoaudio.com</p>
</div>

<jsp:include page="footer.jsp" />