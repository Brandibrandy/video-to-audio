<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="Contact Us" />
</jsp:include>

<style>
    .contact-hero {
        text-align: center;
        padding: 3rem 1rem;
        background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
        border-radius: 2rem;
        margin-bottom: 3rem;
    }
    
    .contact-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 2rem;
    }
    
    .contact-info {
        background: white;
        padding: 2rem;
        border-radius: 1rem;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.07);
    }
    
    .contact-form {
        background: white;
        padding: 2rem;
        border-radius: 1rem;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.07);
    }
    
    .form-group {
        margin-bottom: 1.5rem;
    }
    
    .form-group label {
        display: block;
        margin-bottom: 0.5rem;
        font-weight: 500;
        color: #1f2937;
    }
    
    .form-group input,
    .form-group textarea {
        width: 100%;
        padding: 0.75rem;
        border: 2px solid #e5e7eb;
        border-radius: 0.5rem;
        transition: border-color 0.3s ease;
        font-family: inherit;
    }
    
    .form-group input:focus,
    .form-group textarea:focus {
        outline: none;
        border-color: #667eea;
    }
    
    .submit-btn {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 0.75rem 2rem;
        border: none;
        border-radius: 2rem;
        cursor: pointer;
        font-size: 1rem;
        font-weight: 600;
        transition: transform 0.3s ease;
    }
    
    .submit-btn:hover {
        transform: scale(1.05);
    }
    
    .contact-detail {
        display: flex;
        align-items: center;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }
    
    .contact-detail i {
        width: 40px;
        height: 40px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
    }
    
    @media (max-width: 768px) {
        .contact-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="contact-hero" data-aos="fade-up">
    <h1><i class="fas fa-envelope"></i> Contact Us</h1>
    <p>Get in touch with our support team</p>
</div>

<div class="contact-grid">
    <div class="contact-info" data-aos="fade-right">
        <h2><i class="fas fa-phone-alt"></i> Get in Touch</h2>
        <div class="contact-detail">
            <i class="fas fa-map-marker-alt"></i>
            <div>
                <strong>Address</strong><br>
                123 Tech Park, Silicon Valley, CA 94025
            </div>
        </div>
        <div class="contact-detail">
            <i class="fas fa-phone"></i>
            <div>
                <strong>Phone</strong><br>
                +1 (555) 123-4567
            </div>
        </div>
        <div class="contact-detail">
            <i class="fas fa-envelope"></i>
            <div>
                <strong>Email</strong><br>
                support@videotoaudio.com
            </div>
        </div>
        <div class="contact-detail">
            <i class="fas fa-clock"></i>
            <div>
                <strong>Support Hours</strong><br>
                Monday - Friday: 9AM - 6PM PST
            </div>
        </div>
    </div>
    
    <div class="contact-form" data-aos="fade-left">
        <h2><i class="fas fa-paper-plane"></i> Send us a Message</h2>
        <form id="contactForm">
            <div class="form-group">
                <label for="name">Your Name *</label>
                <input type="text" id="name" name="name" required>
            </div>
            <div class="form-group">
                <label for="email">Email Address *</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="subject">Subject *</label>
                <input type="text" id="subject" name="subject" required>
            </div>
            <div class="form-group">
                <label for="message">Message *</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            <button type="submit" class="submit-btn">Send Message <i class="fas fa-arrow-right"></i></button>
        </form>
    </div>
</div>

<script>
document.getElementById('contactForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    showToast('Message sent successfully! We\'ll reply within 24 hours.', 'success');
    e.target.reset();
});
</script>

<jsp:include page="footer.jsp" />