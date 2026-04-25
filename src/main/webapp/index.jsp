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
    
    .progress-bar-container {
        background: #e5e7eb;
        border-radius: 1rem;
        overflow: hidden;
        height: 2rem;
        margin: 1rem 0;
    }
    
    .progress-bar {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        height: 100%;
        width: 0%;
        transition: width 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-weight: 600;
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
        <div class="file-info" id="fileInfo" style="display: none;">
            <i class="fas fa-video"></i> <span id="fileName"></span> - <span id="fileSize"></span>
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
    
    <div class="progress-section" id="progressSection">
        <h4><i class="fas fa-spinner fa-spin"></i> Extracting Audio...</h4>
        <div class="progress-bar-container">
            <div class="progress-bar" id="progressBar">0%</div>
        </div>
        <p id="statusMessage" style="color: #6b7280; text-align: center;">Processing your video...</p>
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
    document.getElementById('fileName').textContent = file.name;
    document.getElementById('fileSize').textContent = formatFileSize(file.size);
    document.getElementById('fileInfo').style.display = 'block';
    document.getElementById('uploadBtn').disabled = false;
    document.getElementById('uploadBtn').innerHTML = `Convert to ${currentAudioFormat.toUpperCase()} <i class="fas fa-arrow-right"></i>`;
    showToast(`Selected: ${file.name}`, 'success');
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
        
        currentRequestId = uploadResult.data.id;
        showToast('Video uploaded successfully! Starting extraction...', 'success');
        
        // Start extraction
        const extractResponse = await fetch('${pageContext.request.contextPath}/api/extract?requestId=' + currentRequestId + '&audioFormat=' + currentAudioFormat, {
            method: 'POST'
        });
        
        const extractResult = await extractResponse.json();
        
        if (!extractResult.success) {
            throw new Error(extractResult.error || 'Extraction failed to start');
        }
        
        // Start polling for status
        startStatusPolling();
        
    } catch (error) {
        showToast(error.message, 'error');
        document.getElementById('uploadBtn').disabled = false;
        document.getElementById('uploadBtn').innerHTML = `Convert to ${currentAudioFormat.toUpperCase()} <i class="fas fa-arrow-right"></i>`;
    }
});

function startStatusPolling() {
    if (statusCheckInterval) clearInterval(statusCheckInterval);
    
    statusCheckInterval = setInterval(async () => {
        try {
            const response = await fetch('${pageContext.request.contextPath}/api/status?requestId=' + currentRequestId);
            const result = await response.json();
            
            if (result.success && result.data) {
                const request = result.data;
                const progress = request.progress || 0;
                const status = request.status;
                
                document.getElementById('progressBar').style.width = progress + '%';
                document.getElementById('progressBar').textContent = progress + '%';
                
                if (status === 'COMPLETED') {
                    clearInterval(statusCheckInterval);
                    document.getElementById('progressSection').style.display = 'none';
                    document.getElementById('downloadSection').style.display = 'block';
                    document.getElementById('uploadBtn').style.display = 'none';
                    showToast('Extraction completed! Ready to download.', 'success');
                } else if (status === 'FAILED') {
                    clearInterval(statusCheckInterval);
                    document.getElementById('progressSection').style.display = 'none';
                    document.getElementById('uploadBtn').disabled = false;
                    document.getElementById('uploadBtn').style.display = 'block';
                    document.getElementById('uploadBtn').innerHTML = `Retry Convert to ${currentAudioFormat.toUpperCase()} <i class="fas fa-arrow-right"></i>`;
                    showToast(request.errorMessage || 'Extraction failed', 'error');
                } else if (status === 'EXTRACTING') {
                    document.getElementById('statusMessage').textContent = 'Extracting audio from video... ' + progress + '%';
                }
            }
        } catch (error) {
            console.error('Status check error:', error);
        }
    }, 2000);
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
        await fetch('${pageContext.request.contextPath}/api/clear?requestId=' + currentRequestId, { method: 'POST' });
        resetForm();
        showToast('Cleaned up successfully', 'info');
    }
});

function resetForm() {
    selectedFile = null;
    currentRequestId = null;
    document.getElementById('fileInfo').style.display = 'none';
    document.getElementById('uploadBtn').style.display = 'block';
    document.getElementById('uploadBtn').disabled = true;
    document.getElementById('uploadBtn').innerHTML = 'Select video first <i class="fas fa-arrow-right"></i>';
    document.getElementById('progressSection').style.display = 'none';
    document.getElementById('downloadSection').style.display = 'none';
    document.getElementById('fileInput').value = '';
    if (statusCheckInterval) clearInterval(statusCheckInterval);
}
</script>

<jsp:include page="footer.jsp" />