<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="Home - Extract Audio from Video" />
</jsp:include>

<style>
    /* Hero Section */
    .hero {
        text-align: center;
        padding: 3rem 1rem 4rem;
        background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
        border-radius: 2rem;
        margin-bottom: 3rem;
        position: relative;
        overflow: hidden;
    }
    
    .hero h1 {
        font-size: 3.5rem;
        font-weight: 800;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
        margin-bottom: 1rem;
        animation: fadeInUp 0.8s ease;
    }
    
    .hero p {
        font-size: 1.2rem;
        color: #4b5563;
        margin-bottom: 2rem;
        animation: fadeInUp 0.8s ease 0.1s backwards;
    }
    
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    
    /* Upload Card */
    .upload-card {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(10px);
        border-radius: 2rem;
        padding: 2rem;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
        margin-bottom: 3rem;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    
    .upload-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 30px 70px rgba(0, 0, 0, 0.15);
    }
    
    .drop-zone {
        border: 3px dashed #c7d2fe;
        border-radius: 1.5rem;
        padding: 3rem;
        text-align: center;
        cursor: pointer;
        transition: all 0.3s ease;
        background: linear-gradient(135deg, #f9fafb 0%, #ffffff 100%);
    }
    
    .drop-zone.drag-over {
        border-color: #667eea;
        background: linear-gradient(135deg, #eef2ff 0%, #ffffff 100%);
        transform: scale(1.02);
    }
    
    .drop-zone i {
        font-size: 4rem;
        color: #667eea;
        margin-bottom: 1rem;
    }
    
    .drop-zone h3 {
        margin-bottom: 0.5rem;
        color: #1f2937;
    }
    
    .drop-zone p {
        color: #6b7280;
    }
    
    /* Video Preview Section */
    .video-preview {
        margin-top: 2rem;
        display: none;
        background: #000;
        border-radius: 1rem;
        overflow: hidden;
        position: relative;
    }
    
    .video-preview video {
        width: 100%;
        max-height: 300px;
        object-fit: contain;
    }
    
    .video-info {
        padding: 1rem;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 0.5rem;
    }
    
    .video-info span {
        font-size: 0.9rem;
    }
    
    .remove-video {
        background: rgba(255, 255, 255, 0.2);
        border: none;
        color: white;
        padding: 0.5rem 1rem;
        border-radius: 2rem;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .remove-video:hover {
        background: rgba(255, 255, 255, 0.3);
        transform: scale(1.05);
    }
    
    .format-selector {
        margin-top: 2rem;
        display: flex;
        gap: 1rem;
        justify-content: center;
        flex-wrap: wrap;
    }
    
    .format-btn {
        padding: 0.75rem 1.5rem;
        border: 2px solid #e5e7eb;
        background: white;
        border-radius: 2rem;
        cursor: pointer;
        transition: all 0.3s ease;
        font-weight: 500;
    }
    
    .format-btn:hover {
        border-color: #667eea;
        transform: translateY(-2px);
    }
    
    .format-btn.active {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border-color: transparent;
    }
    
    /* Progress Section */
    .progress-section {
        display: none;
        background: white;
        border-radius: 1rem;
        padding: 1.5rem;
        margin-top: 2rem;
    }
    
    .progress-status {
        display: flex;
        align-items: center;
        gap: 1rem;
        margin-bottom: 1rem;
        padding: 1rem;
        background: #f9fafb;
        border-radius: 0.75rem;
    }
    
    .progress-status i {
        font-size: 2rem;
        color: #667eea;
    }
    
    .progress-status .status-text {
        flex: 1;
    }
    
    .progress-status .status-text h4 {
        margin: 0;
        color: #1f2937;
    }
    
    .progress-status .status-text p {
        margin: 0.25rem 0 0;
        color: #6b7280;
        font-size: 0.9rem;
    }
    
    .progress-bar-container {
        background: #e5e7eb;
        border-radius: 1rem;
        overflow: hidden;
        height: 2rem;
        margin: 1rem 0;
        position: relative;
    }
    
    .progress-bar {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        height: 100%;
        width: 0%;
        transition: width 0.5s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-weight: 600;
        position: relative;
        overflow: hidden;
    }
    
    .progress-bar::after {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        bottom: 0;
        right: 0;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
        animation: shimmer 1.5s infinite;
    }
    
    @keyframes shimmer {
        0% { transform: translateX(-100%); }
        100% { transform: translateX(100%); }
    }
    
    .progress-details {
        display: flex;
        justify-content: space-between;
        margin-top: 0.5rem;
        font-size: 0.85rem;
        color: #6b7280;
    }
    
    /* Features Section */
    .features {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 2rem;
        margin-top: 3rem;
    }
    
    .feature-card {
        background: white;
        padding: 2rem;
        border-radius: 1rem;
        text-align: center;
        transition: all 0.3s ease;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.07);
    }
    
    .feature-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
    }
    
    .feature-card i {
        font-size: 3rem;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
        margin-bottom: 1rem;
    }
    
    .feature-card h3 {
        margin-bottom: 0.5rem;
        color: #1f2937;
    }
    
    .feature-card p {
        color: #6b7280;
    }
    
    .btn-download {
        background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        color: white;
        padding: 1rem 2rem;
        border: none;
        border-radius: 2rem;
        cursor: pointer;
        font-size: 1.1rem;
        font-weight: 600;
        transition: all 0.3s ease;
        margin-top: 1rem;
    }
    
    .btn-download:hover {
        transform: scale(1.05);
        box-shadow: 0 10px 20px rgba(16, 185, 129, 0.3);
    }
    
    .file-info {
        margin-top: 1rem;
        padding: 1rem;
        background: #f3f4f6;
        border-radius: 0.5rem;
        font-size: 0.9rem;
        color: #4b5563;
    }
    
    #uploadBtn {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 1rem 2rem;
        border: none;
        border-radius: 2rem;
        cursor: pointer;
        font-size: 1.1rem;
        font-weight: 600;
        transition: all 0.3s ease;
        margin-top: 1rem;
    }
    
    #uploadBtn:hover:not(:disabled) {
        transform: scale(1.05);
        box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
    }
    
    #uploadBtn:disabled {
        opacity: 0.5;
        cursor: not-allowed;
    }
    
    /* Pulse animation for processing */
    @keyframes pulse {
        0%, 100% { opacity: 1; }
        50% { opacity: 0.5; }
    }
    
    .processing-pulse {
        animation: pulse 1.5s ease-in-out infinite;
    }
    
    /* Responsive */
    @media (max-width: 768px) {
        .hero h1 {
            font-size: 2rem;
        }
        
        .format-btn {
            padding: 0.5rem 1rem;
            font-size: 0.9rem;
        }
    }
</style>

<div class="hero" data-aos="fade-up">
    <h1><i class="fas fa-music"></i> Extract Audio from Video</h1>
    <p>Convert any video to high-quality audio in seconds. Free, fast, and secure.</p>
</div>

<div class="upload-card" data-aos="fade-up" data-aos-delay="100">
    <div class="drop-zone" id="dropZone">
        <i class="fas fa-cloud-upload-alt"></i>
        <h3>Drag & Drop Your Video Here</h3>
        <p>or click to browse</p>
        <input type="file" id="fileInput" accept="video/*" style="display: none;">
    </div>
    
    <!-- Video Preview Section -->
    <div class="video-preview" id="videoPreview">
        <video id="previewVideo" controls></video>
        <div class="video-info">
            <span><i class="fas fa-video"></i> <span id="previewFileName"></span></span>
            <span><i class="fas fa-database"></i> <span id="previewFileSize"></span></span>
            <button class="remove-video" id="removeVideoBtn">
                <i class="fas fa-times"></i> Remove
            </button>
        </div>
    </div>
    
    <div class="format-selector">
        <div class="format-btn active" data-format="mp3">MP3 <small>(Best Compatibility)</small></div>
        <div class="format-btn" data-format="wav">WAV <small>(Lossless)</small></div>
        <div class="format-btn" data-format="ogg">OGG <small>(Open Source)</small></div>
        <div class="format-btn" data-format="m4a">M4A <small>(Apple)</small></div>
        <div class="format-btn" data-format="flac">FLAC <small>(Lossless)</small></div>
    </div>
    
    <div style="text-align: center;">
        <button id="uploadBtn" disabled>Select video first <i class="fas fa-arrow-right"></i></button>
    </div>
    
    <!-- Enhanced Progress Section -->
    <div class="progress-section" id="progressSection">
        <div class="progress-status">
            <i class="fas fa-microphone-alt" id="progressIcon"></i>
            <div class="status-text">
                <h4 id="progressTitle">Preparing...</h4>
                <p id="progressMessage">Initializing audio extraction...</p>
            </div>
        </div>
        <div class="progress-bar-container">
            <div class="progress-bar" id="progressBar">0%</div>
        </div>
        <div class="progress-details">
            <span><i class="fas fa-clock"></i> <span id="elapsedTime">0s</span></span>
            <span><i class="fas fa-chart-line"></i> <span id="progressPercent">0</span>% Complete</span>
        </div>
    </div>
    
    <div id="downloadSection" style="display: none; text-align: center;">
        <button class="btn-download" id="downloadBtn">
            <i class="fas fa-download"></i> Download Audio
        </button>
        <button class="format-btn" id="clearBtn" style="margin-left: 1rem;">
            <i class="fas fa-trash"></i> Clear
        </button>
    </div>
</div>

<div class="features">
    <div class="feature-card" data-aos="fade-up" data-aos-delay="200">
        <i class="fas fa-bolt"></i>
        <h3>Lightning Fast</h3>
        <p>Extract audio in seconds with our optimized FFmpeg engine</p>
    </div>
    <div class="feature-card" data-aos="fade-up" data-aos-delay="300">
        <i class="fas fa-shield-alt"></i>
        <h3>Secure & Private</h3>
        <p>Your files are automatically deleted after conversion</p>
    </div>
    <div class="feature-card" data-aos="fade-up" data-aos-delay="400">
        <i class="fas fa-file-video"></i>
        <h3>All Formats Supported</h3>
        <p>MP4, AVI, MOV, MKV, WEBM and many more</p>
    </div>
    <div class="feature-card" data-aos="fade-up" data-aos-delay="500">
        <i class="fas fa-headphones"></i>
        <h3>High Quality Audio</h3>
        <p>Preserve original audio quality up to 320kbps</p>
    </div>
</div>

<script>
let selectedFile = null;
let currentRequestId = null;
let currentAudioFormat = 'mp3';
let statusCheckInterval = null;
let startTime = null;
let elapsedTimer = null;

// Format selection
document.querySelectorAll('.format-btn').forEach(btn => {
    btn.addEventListener('click', () => {
        document.querySelectorAll('.format-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        currentAudioFormat = btn.getAttribute('data-format');
        if (selectedFile) {
            document.getElementById('uploadBtn').disabled = false;
            document.getElementById('uploadBtn').innerHTML = `Convert to ${currentAudioFormat.toUpperCase()} <i class="fas fa-arrow-right"></i>`;
        }
    });
});

// Drag and drop
const dropZone = document.getElementById('dropZone');
const fileInput = document.getElementById('fileInput');

dropZone.addEventListener('click', () => fileInput.click());
dropZone.addEventListener('dragover', (e) => {
    e.preventDefault();
    dropZone.classList.add('drag-over');
});
dropZone.addEventListener('dragleave', () => {
    dropZone.classList.remove('drag-over');
});
dropZone.addEventListener('drop', (e) => {
    e.preventDefault();
    dropZone.classList.remove('drag-over');
    const file = e.dataTransfer.files[0];
    if (file && file.type.startsWith('video/')) {
        handleFile(file);
    } else {
        showToast('Please drop a valid video file', 'error');
    }
});

fileInput.addEventListener('change', (e) => {
    if (fileInput.files[0]) {
        handleFile(fileInput.files[0]);
    }
});

function handleFile(file) {
    selectedFile = file;
    
    // Show video preview
    const previewVideo = document.getElementById('previewVideo');
    const videoPreview = document.getElementById('videoPreview');
    const previewFileName = document.getElementById('previewFileName');
    const previewFileSize = document.getElementById('previewFileSize');
    
    const videoUrl = URL.createObjectURL(file);
    previewVideo.src = videoUrl;
    previewFileName.textContent = file.name;
    previewFileSize.textContent = formatFileSize(file.size);
    videoPreview.style.display = 'block';
    
    // Enable upload button
    document.getElementById('uploadBtn').disabled = false;
    document.getElementById('uploadBtn').innerHTML = `Convert to ${currentAudioFormat.toUpperCase()} <i class="fas fa-arrow-right"></i>`;
    showToast(`Selected: ${file.name}`, 'success');
    
    // Hide drop zone text
    dropZone.style.opacity = '0.7';
}

// Remove video
document.getElementById('removeVideoBtn').addEventListener('click', () => {
    resetForm();
    const previewVideo = document.getElementById('previewVideo');
    if (previewVideo.src) {
        URL.revokeObjectURL(previewVideo.src);
        previewVideo.src = '';
    }
    document.getElementById('videoPreview').style.display = 'none';
    dropZone.style.opacity = '1';
    showToast('Video removed', 'info');
});

// Update progress UI with animations
function updateProgressUI(progress, status, message) {
    const progressBar = document.getElementById('progressBar');
    const progressPercent = document.getElementById('progressPercent');
    const progressMessage = document.getElementById('progressMessage');
    const progressTitle = document.getElementById('progressTitle');
    const progressIcon = document.getElementById('progressIcon');
    
    progressBar.style.width = progress + '%';
    progressBar.textContent = progress + '%';
    progressPercent.textContent = progress;
    
    if (message) {
        progressMessage.textContent = message;
    }
    
    // Update based on status
    switch(status) {
        case 'UPLOADED':
            progressTitle.textContent = 'Upload Complete';
            progressIcon.className = 'fas fa-check-circle';
            progressIcon.style.color = '#10b981';
            break;
        case 'EXTRACTING':
            progressTitle.textContent = 'Extracting Audio';
            progressIcon.className = 'fas fa-microphone-alt fa-fade';
            progressIcon.style.color = '#667eea';
            break;
        case 'COMPLETED':
            progressTitle.textContent = 'Extraction Complete!';
            progressIcon.className = 'fas fa-check-circle';
            progressIcon.style.color = '#10b981';
            break;
        case 'FAILED':
            progressTitle.textContent = 'Extraction Failed';
            progressIcon.className = 'fas fa-exclamation-circle';
            progressIcon.style.color = '#ef4444';
            break;
        default:
            progressTitle.textContent = 'Processing';
            progressIcon.className = 'fas fa-spinner fa-spin';
            progressIcon.style.color = '#667eea';
    }
}

// Update elapsed time
function startElapsedTimer() {
    if (elapsedTimer) clearInterval(elapsedTimer);
    startTime = Date.now();
    elapsedTimer = setInterval(() => {
        const elapsed = Math.floor((Date.now() - startTime) / 1000);
        document.getElementById('elapsedTime').textContent = elapsed + 's';
    }, 1000);
}

// Upload and extract
document.getElementById('uploadBtn').addEventListener('click', async () => {
    if (!selectedFile) return;
    
    const formData = new FormData();
    formData.append('videoFile', selectedFile);
    formData.append('audioFormat', currentAudioFormat);
    
    document.getElementById('uploadBtn').disabled = true;
    document.getElementById('uploadBtn').innerHTML = '<i class="fas fa-spinner fa-spin"></i> Uploading...';
    document.getElementById('progressSection').style.display = 'block';
    
    // Reset progress UI
    updateProgressUI(0, 'UPLOADING', 'Uploading video file...');
    startElapsedTimer();
    
    try {
        // Upload file
        const uploadResponse = await fetch('${pageContext.request.contextPath}/api/upload', {
            method: 'POST',
            body: formData
        });
        
        const uploadResult = await uploadResponse.json();
        
        if (!uploadResult.success) {
            throw new Error(uploadResult.error || 'Upload failed');
        }
        
        // CRITICAL FIX: Get requestId from upload response
        currentRequestId = uploadResult.data.id;
        
        // Verify requestId exists before proceeding
        if (!currentRequestId) {
            throw new Error('No request ID returned from upload');
        }
        
        updateProgressUI(30, 'UPLOADED', 'Upload complete! Starting audio extraction...');
        showToast('Video uploaded successfully! Starting extraction...', 'success');
        
        // Now start extraction with the valid requestId
        const extractResponse = await fetch(`${pageContext.request.contextPath}/api/extract?requestId=${currentRequestId}&audioFormat=${currentAudioFormat}`, {
            method: 'POST'
        });
        
        const extractResult = await extractResponse.json();
        
        if (!extractResult.success) {
            throw new Error(extractResult.error || 'Extraction failed to start');
        }
        
        updateProgressUI(40, 'EXTRACTING', 'Extracting audio from video...');
        
        // Start polling for status
        startStatusPolling();
        
    } catch (error) {
        console.error('Error:', error);
        showToast(error.message, 'error');
        updateProgressUI(0, 'FAILED', error.message);
        document.getElementById('uploadBtn').disabled = false;
        document.getElementById('uploadBtn').innerHTML = `Retry Convert to ${currentAudioFormat.toUpperCase()} <i class="fas fa-arrow-right"></i>`;
        if (elapsedTimer) clearInterval(elapsedTimer);
    }
});

function startStatusPolling() {
    if (statusCheckInterval) clearInterval(statusCheckInterval);
    
    // Verify we have a requestId before polling
    if (!currentRequestId) {
        console.error('No requestId available for status polling');
        showToast('Error: No request ID available', 'error');
        return;
    }
    
    statusCheckInterval = setInterval(async () => {
        try {
            const response = await fetch(`${pageContext.request.contextPath}/api/status?requestId=${currentRequestId}`);
            const result = await response.json();
            
            if (result.success && result.data) {
                const request = result.data;
                const progress = request.progress || 0;
                const status = request.status;
                
                // Update progress UI
                updateProgressUI(progress, status, getStatusMessage(status, progress));
                
                if (status === 'COMPLETED') {
                    clearInterval(statusCheckInterval);
                    if (elapsedTimer) clearInterval(elapsedTimer);
                    document.getElementById('progressSection').style.display = 'none';
                    document.getElementById('downloadSection').style.display = 'block';
                    document.getElementById('uploadBtn').style.display = 'none';
                    showToast('Extraction completed! Ready to download.', 'success');
                } else if (status === 'FAILED') {
                    clearInterval(statusCheckInterval);
                    if (elapsedTimer) clearInterval(elapsedTimer);
                    document.getElementById('progressSection').style.opacity = '0.7';
                    document.getElementById('uploadBtn').disabled = false;
                    document.getElementById('uploadBtn').style.display = 'block';
                    document.getElementById('uploadBtn').innerHTML = `Retry Convert to ${currentAudioFormat.toUpperCase()} <i class="fas fa-arrow-right"></i>`;
                    showToast(request.errorMessage || 'Extraction failed', 'error');
                }
            }
        } catch (error) {
            console.error('Status check error:', error);
        }
    }, 2000);
}

function getStatusMessage(status, progress) {
    switch(status) {
        case 'UPLOADED':
            return 'Upload complete. Preparing extraction...';
        case 'EXTRACTING':
            if (progress < 50) return 'Analyzing video stream...';
            if (progress < 75) return 'Extracting audio track...';
            return 'Finalizing audio file...';
        case 'COMPLETED':
            return 'Audio extraction complete! Ready for download.';
        case 'FAILED':
            return 'Extraction failed. Please try again.';
        default:
            return 'Processing your video...';
    }
}

// Download
document.getElementById('downloadBtn').addEventListener('click', () => {
    if (currentRequestId) {
        window.location.href = '${pageContext.request.contextPath}/api/download?requestId=' + currentRequestId;
        showToast('Download started!', 'success');
    }
});

// Clear
document.getElementById('clearBtn').addEventListener('click', async () => {
    if (currentRequestId) {
        await fetch(`${pageContext.request.contextPath}/api/clear?requestId=${currentRequestId}`, { method: 'POST' });
        resetForm();
        showToast('Cleaned up successfully', 'info');
    }
});

function resetForm() {
    selectedFile = null;
    currentRequestId = null;
    if (statusCheckInterval) clearInterval(statusCheckInterval);
    if (elapsedTimer) clearInterval(elapsedTimer);
    
    document.getElementById('videoPreview').style.display = 'none';
    document.getElementById('fileInfo').style.display = 'none';
    document.getElementById('uploadBtn').style.display = 'block';
    document.getElementById('uploadBtn').disabled = true;
    document.getElementById('uploadBtn').innerHTML = 'Select video first <i class="fas fa-arrow-right"></i>';
    document.getElementById('progressSection').style.display = 'none';
    document.getElementById('downloadSection').style.display = 'none';
    document.getElementById('fileInput').value = '';
    
    // Reset progress
    updateProgressUI(0, 'IDLE', '');
}
</script>

<jsp:include page="footer.jsp" />