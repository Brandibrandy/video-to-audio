<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="FAQ" />
</jsp:include>

<style>
    .faq-hero {
        text-align: center;
        padding: 3rem 1rem;
        background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
        border-radius: 2rem;
        margin-bottom: 3rem;
    }
    
    .faq-item {
        background: white;
        border-radius: 1rem;
        margin-bottom: 1rem;
        overflow: hidden;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.07);
    }
    
    .faq-question {
        padding: 1.5rem;
        cursor: pointer;
        display: flex;
        justify-content: space-between;
        align-items: center;
        font-weight: 600;
        font-size: 1.1rem;
        transition: background 0.3s ease;
    }
    
    .faq-question:hover {
        background: #f9fafb;
    }
    
    .faq-question i {
        transition: transform 0.3s ease;
        color: #667eea;
    }
    
    .faq-question.active i {
        transform: rotate(180deg);
    }
    
    .faq-answer {
        padding: 0 1.5rem;
        max-height: 0;
        overflow: hidden;
        transition: max-height 0.3s ease, padding 0.3s ease;
        color: #6b7280;
        line-height: 1.6;
    }
    
    .faq-answer.show {
        padding: 0 1.5rem 1.5rem 1.5rem;
        max-height: 500px;
    }
</style>

<div class="faq-hero" data-aos="fade-up">
    <h1><i class="fas fa-question-circle"></i> Frequently Asked Questions</h1>
    <p>Find answers to common questions about our service</p>
</div>

<div class="faq-item" data-aos="fade-up">
    <div class="faq-question" onclick="toggleFAQ(this)">
        <span><i class="fas fa-question-circle" style="color: #667eea; margin-right: 1rem;"></i> What video formats do you support?</span>
        <i class="fas fa-chevron-down"></i>
    </div>
    <div class="faq-answer">
        We support all major video formats including MP4, AVI, MOV, MKV, WEBM, FLV, WMV, MPG, and M4V. If your video plays, we can extract audio from it!
    </div>
</div>

<div class="faq-item" data-aos="fade-up" data-aos-delay="100">
    <div class="faq-question" onclick="toggleFAQ(this)">
        <span><i class="fas fa-question-circle" style="color: #667eea; margin-right: 1rem;"></i> What audio formats can I convert to?</span>
        <i class="fas fa-chevron-down"></i>
    </div>
    <div class="faq-answer">
        You can convert to MP3, WAV, OGG, M4A, and FLAC. MP3 is recommended for best compatibility, while WAV and FLAC offer lossless quality.
    </div>
</div>

<div class="faq-item" data-aos="fade-up" data-aos-delay="200">
    <div class="faq-question" onclick="toggleFAQ(this)">
        <span><i class="fas fa-question-circle" style="color: #667eea; margin-right: 1rem;"></i> Is there a file size limit?</span>
        <i class="fas fa-chevron-down"></i>
    </div>
    <div class="faq-answer">
        Yes, the maximum file size is 1GB. This ensures optimal performance for all users. For larger files, we recommend compressing them first.
    </div>
</div>

<div class="faq-item" data-aos="fade-up" data-aos-delay="300">
    <div class="faq-question" onclick="toggleFAQ(this)">
        <span><i class="fas fa-question-circle" style="color: #667eea; margin-right: 1rem;"></i> Are my files secure?</span>
        <i class="fas fa-chevron-down"></i>
    </div>
    <div class="faq-answer">
        Uploaded videos and converted audio remain on this server until you choose Clear. Use Clear after downloading to remove the current request's files.
    </div>
</div>

<div class="faq-item" data-aos="fade-up" data-aos-delay="400">
    <div class="faq-question" onclick="toggleFAQ(this)">
        <span><i class="fas fa-question-circle" style="color: #667eea; margin-right: 1rem;"></i> How long does conversion take?</span>
        <i class="fas fa-chevron-down"></i>
    </div>
    <div class="faq-answer">
        Conversion typically takes 30-60 seconds for a standard video. Larger files may take longer. Our optimized FFmpeg engine ensures the fastest possible processing.
    </div>
</div>

<div class="faq-item" data-aos="fade-up" data-aos-delay="500">
    <div class="faq-question" onclick="toggleFAQ(this)">
        <span><i class="fas fa-question-circle" style="color: #667eea; margin-right: 1rem;"></i> Can I use this service on mobile?</span>
        <i class="fas fa-chevron-down"></i>
    </div>
    <div class="faq-answer">
        Yes! Our website is fully responsive and works perfectly on smartphones and tablets. You can convert videos on any device.
    </div>
</div>

<script>
function toggleFAQ(element) {
    const question = element;
    const answer = question.nextElementSibling;
    const icon = question.querySelector('i:last-child');
    
    question.classList.toggle('active');
    answer.classList.toggle('show');
    
    // Close other FAQs
    document.querySelectorAll('.faq-question').forEach(q => {
        if (q !== question) {
            q.classList.remove('active');
            q.nextElementSibling.classList.remove('show');
        }
    });
}
</script>

<jsp:include page="footer.jsp" />