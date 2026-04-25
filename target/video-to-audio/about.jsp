<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="About Us" />
</jsp:include>

<style>
    .about-hero {
        text-align: center;
        padding: 3rem 1rem;
        background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
        border-radius: 2rem;
        margin-bottom: 3rem;
    }
    
    .about-hero h1 {
        font-size: 2.5rem;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
        margin-bottom: 1rem;
    }
    
    .about-content {
        background: white;
        border-radius: 1rem;
        padding: 2rem;
        margin-bottom: 2rem;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.07);
    }
    
    .about-content h2 {
        color: #667eea;
        margin-bottom: 1rem;
    }
    
    .stats {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 2rem;
        margin-top: 2rem;
    }
    
    .stat-card {
        text-align: center;
        padding: 2rem;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 1rem;
        color: white;
    }
    
    .stat-card h3 {
        font-size: 2rem;
        margin-bottom: 0.5rem;
    }
    
    .tech-stack {
        display: flex;
        flex-wrap: wrap;
        gap: 1rem;
        margin-top: 1rem;
    }
    
    .tech-badge {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 0.5rem 1rem;
        border-radius: 2rem;
        font-size: 0.9rem;
    }
</style>

<div class="about-hero" data-aos="fade-up">
    <h1><i class="fas fa-info-circle"></i> About VideoToAudio</h1>
    <p>Professional audio extraction tool trusted by millions worldwide</p>
</div>

<div class="about-content" data-aos="fade-up">
    <h2>Our Mission</h2>
    <p>VideoToAudio was founded with a simple mission: to provide the fastest, most reliable, and completely free video-to-audio conversion service on the web. We believe that everyone should have access to high-quality audio extraction tools without any barriers.</p>
</div>

<div class="about-content" data-aos="fade-up" data-aos-delay="100">
    <h2>Why Choose Us?</h2>
    <ul style="margin-left: 2rem; line-height: 2;">
        <li><i class="fas fa-check-circle" style="color: #10b981;"></i> 100% Free - No hidden fees or premium tiers</li>
        <li><i class="fas fa-check-circle" style="color: #10b981;"></i> No Registration Required - Start converting immediately</li>
        <li><i class="fas fa-check-circle" style="color: #10b981;"></i> Privacy First - Automatic file deletion after conversion</li>
        <li><i class="fas fa-check-circle" style="color: #10b981;"></i> High Quality - Up to 320kbps audio output</li>
        <li><i class="fas fa-check-circle" style="color: #10b981;"></i> All Formats Supported - MP4, AVI, MOV, MKV, WEBM and more</li>
    </ul>
</div>

<div class="stats" data-aos="fade-up" data-aos-delay="200">
    <div class="stat-card">
        <h3>1M+</h3>
        <p>Files Converted</p>
    </div>
    <div class="stat-card">
        <h3>150+</h3>
        <p>Countries Served</p>
    </div>
    <div class="stat-card">
        <h3>24/7</h3>
        <p>Availability</p>
    </div>
    <div class="stat-card">
        <h3>99.9%</h3>
        <p>Success Rate</p>
    </div>
</div>

<div class="about-content" data-aos="fade-up" data-aos-delay="300">
    <h2>Technology Stack</h2>
    <div class="tech-stack">
        <span class="tech-badge">Java 11</span>
        <span class="tech-badge">FFmpeg</span>
        <span class="tech-badge">Tomcat 9</span>
        <span class="tech-badge">Docker</span>
        <span class="tech-badge">HTML5/CSS3</span>
        <span class="tech-badge">JavaScript ES6</span>
    </div>
</div>

<jsp:include page="footer.jsp" />