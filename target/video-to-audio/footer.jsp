    </div>
</div>

<footer class="footer">
    <div class="footer-content">
        <div class="footer-section">
            <h3><i class="fas fa-music"></i> VideoToAudio</h3>
            <p>Professional video to audio conversion tool. Extract audio from any video format instantly, securely, and for free.</p>
            <div class="social-links">
                <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                <a href="#" aria-label="GitHub"><i class="fab fa-github"></i></a>
            </div>
        </div>
        <div class="footer-section">
            <h3>Quick Links</h3>
            <p><a href="${pageContext.request.contextPath}/"><i class="fas fa-chevron-right"></i> Home</a></p>
            <p><a href="${pageContext.request.contextPath}/about"><i class="fas fa-chevron-right"></i> About Us</a></p>
            <p><a href="${pageContext.request.contextPath}/faq"><i class="fas fa-chevron-right"></i> FAQ</a></p>
            <p><a href="${pageContext.request.contextPath}/contact"><i class="fas fa-chevron-right"></i> Contact</a></p>
        </div>
        <div class="footer-section">
            <h3>Legal</h3>
            <p><a href="${pageContext.request.contextPath}/privacy"><i class="fas fa-chevron-right"></i> Privacy Policy</a></p>
            <p><a href="${pageContext.request.contextPath}/terms"><i class="fas fa-chevron-right"></i> Terms of Service</a></p>
            <p><a href="#"><i class="fas fa-chevron-right"></i> Cookie Policy</a></p>
        </div>
        <div class="footer-section">
            <h3>Supported Formats</h3>
            <p><i class="fas fa-check-circle"></i> MP3, WAV, OGG, M4A, FLAC</p>
            <p><i class="fas fa-video"></i> MP4, AVI, MOV, MKV, WEBM</p>
            <p><i class="fas fa-clock"></i> 24/7 Available</p>
            <p><i class="fas fa-shield-alt"></i> Secure & Private</p>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; 2024 VideoToAudio Converter. All rights reserved. | Made with <i class="fas fa-heart" style="color: #ef4444;"></i> for audio extraction</p>
    </div>
</footer>

<script>
    // AOS initialization
    AOS.init({
        duration: 1000,
        once: true,
        offset: 100
    });
    
    // Navbar scroll effect
    window.addEventListener('scroll', function() {
        const navbar = document.getElementById('navbar');
        if (window.scrollY > 50) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
    });
    
    // Mobile menu toggle
    function toggleMobileMenu() {
        const navLinks = document.getElementById('navLinks');
        navLinks.classList.toggle('active');
    }
    
    // Particle animation
    function createParticles() {
        const particlesContainer = document.getElementById('particles');
        for (let i = 0; i < 50; i++) {
            const particle = document.createElement('div');
            particle.classList.add('particle');
            const size = Math.random() * 5 + 2;
            particle.style.width = size + 'px';
            particle.style.height = size + 'px';
            particle.style.left = Math.random() * 100 + '%';
            particle.style.animationDelay = Math.random() * 20 + 's';
            particle.style.animationDuration = Math.random() * 15 + 10 + 's';
            particlesContainer.appendChild(particle);
        }
    }
    
    createParticles();
    
    // Toast notification system
    function showToast(message, type = 'info') {
        const toast = document.createElement('div');
        toast.className = `toast ${type}`;
        const icon = type === 'success' ? 'fa-check-circle' : (type === 'error' ? 'fa-exclamation-circle' : 'fa-info-circle');
        toast.innerHTML = `<i class="fas ${icon}"></i><span>${message}</span>`;
        document.body.appendChild(toast);
        
        setTimeout(() => {
            toast.classList.add('show');
        }, 10);
        
        setTimeout(() => {
            toast.classList.remove('show');
            setTimeout(() => {
                toast.remove();
            }, 300);
        }, 3000);
    }
    
    // Format file size
    function formatFileSize(bytes) {
        if (bytes === 0) return '0 Bytes';
        const k = 1024;
        const sizes = ['Bytes', 'KB', 'MB', 'GB'];
        const i = Math.floor(Math.log(bytes) / Math.log(k));
        return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
    }
    
    // Close mobile menu on link click
    document.querySelectorAll('.nav-links a').forEach(link => {
        link.addEventListener('click', () => {
            document.getElementById('navLinks').classList.remove('active');
        });
    });
</script>
</body>
</html>