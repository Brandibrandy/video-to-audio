<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="Home - Extract Audio from Video" />
</jsp:include>

<style>
    /* Hero Section */
    .hero {
        text-align: center;
        padding: 2.5rem 1.5rem;
        background: linear-gradient(135deg, #eef2ff 0%, #f8fafc 58%, #ffffff 100%);
        border: 1px solid #e0e7ff;
        border-radius: 1.5rem;
        margin-bottom: 1.5rem;
        position: relative;
        overflow: hidden;
    }
    
    .hero h1 {
        font-size: clamp(2rem, 5vw, 3.25rem);
        font-weight: 800;
        color: #172554;
        margin-bottom: 1rem;
        animation: fadeInUp 0.8s ease;
    }
    
    .hero p {
        font-size: 1.2rem;
        color: #334155;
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
        background: #ffffff;
        border: 1px solid #e2e8f0;
        border-radius: 1.5rem;
        padding: 2rem;
        box-shadow: 0 18px 48px rgba(15, 23, 42, 0.08);
        margin-bottom: 2rem;
        transition: box-shadow 0.3s ease;
    }
    
    .upload-card:hover {
        box-shadow: 0 24px 56px rgba(15, 23, 42, 0.12);
    }
    
    .drop-zone {
        border: 2px dashed #a5b4fc;
        border-radius: 1.25rem;
        padding: 2.5rem 1.5rem;
        text-align: center;
        cursor: pointer;
        transition: all 0.3s ease;
        background: #f8fafc;
    }
    
    .drop-zone.drag-over {
        border-color: #4f46e5;
        background: #eef2ff;
    }
    
    .drop-zone i {
        font-size: 3.5rem;
        color: #4f46e5;
        margin-bottom: 1rem;
    }
    
    .drop-zone h3 {
        margin-bottom: 0.5rem;
        color: #0f172a;
    }
    
    .drop-zone p {
        color: #475569;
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
        background: #eef2ff;
        border-top: 1px solid #e0e7ff;
        color: #1e293b;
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
        background: #4f46e5;
        border: none;

        padding: 0.5rem 1rem;
        border-radius: 2rem;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .remove-video:hover {
        background: #4338ca;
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
        font: inherit;
        font-weight: 600;
        color: #334155;
    }
    
    .format-btn:hover {
        border-color: #4f46e5;
        transform: translateY(-2px);
    }
    
    .format-btn.active {
        background: #4f46e5;
        color: white;
        border-color: #4f46e5;
    }
    
    /* Progress Section */
    .progress-section {
        display: none;
        background: white;
        border: 1px solid #e2e8f0;
        border-radius: 1rem;
        padding: 1.5rem;
        margin-top: 2rem;
        box-shadow: 0 8px 24px rgba(15, 23, 42, 0.05);
    }
    
    .progress-status {
        display: flex;
        align-items: center;
        gap: 1rem;
        margin-bottom: 1rem;
        padding: 1rem;
        background: #f8fafc;
        border-radius: 0.75rem;
    }
    
    .progress-status i {
        font-size: 2rem;
        color: #4f46e5;
    }
    
    .progress-status .status-text {
        flex: 1;
    }
    
    .progress-status .status-text h4 {
        margin: 0;
        color: #0f172a;
    }
    
    .progress-status .status-text p {
        margin: 0.25rem 0 0;
        color: #475569;
        font-size: 0.9rem;
    }
    
    .progress-readout {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-top: 1.25rem;
    }

    .progress-phase {
        color: #475569;
        font-size: 0.9rem;
        font-weight: 600;
    }

    .progress-value {
        color: #312e81;
        font-size: 1.5rem;
        font-variant-numeric: tabular-nums;
        line-height: 1;
    }

    .progress-value small {
        color: #64748b;
        font-size: 0.85rem;
        margin-left: 0.15rem;
    }

    .progress-bar-container {
        background: #e2e8f0;
        border-radius: 999px;
        overflow: hidden;
        height: 0.8rem;
        margin: 0.75rem 0 1rem;
        position: relative;
    }
    
    .progress-bar {
        background: linear-gradient(135deg, #4f46e5 0%, #4338ca 100%);
        height: 100%;
        width: 0%;
        border-radius: inherit;
        transition: width 0.22s cubic-bezier(0.2, 0.75, 0.3, 1);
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

    .progress-bar-container.indeterminate .progress-bar {
        width: 34%;
        animation: progress-sweep 1.1s ease-in-out infinite alternate;
    }

    @keyframes progress-sweep {
        from { transform: translateX(-15%); }
        to { transform: translateX(205%); }
    }
    
    .progress-details {
        display: flex;
        justify-content: space-between;
        margin-top: 0.5rem;
        font-size: 0.85rem;
        color: #475569;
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
        border: 1px solid #e2e8f0;
        padding: 2rem;
        border-radius: 1rem;
        text-align: center;
        transition: all 0.3s ease;
        box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
    }
    
    .feature-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 20px 40px rgba(15, 23, 42, 0.1);
    }
    
    .feature-card i {
        font-size: 3rem;
        background: linear-gradient(135deg, #4f46e5 0%, #4338ca 100%);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
        margin-bottom: 1rem;
    }
    
    .feature-card h3 {
        margin-bottom: 0.5rem;
        color: #0f172a;
    }
    
    .feature-card p {
        color: #475569;
    }
    
    .btn-download {
        background: linear-gradient(135deg, #047857 0%, #065f46 100%);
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
        box-shadow: 0 10px 20px rgba(4, 120, 87, 0.24);
    }
    
    #uploadBtn {
        background: linear-gradient(135deg, #4f46e5 0%, #4338ca 100%);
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
        box-shadow: 0 10px 20px rgba(79, 70, 229, 0.24);
    }
    
    #uploadBtn:disabled {
        background: #e2e8f0;
        color: #475569;
        opacity: 1;
        cursor: not-allowed;
    }
    
    /* Global Toast Notification - Fixed at top */
    .global-toast {
        position: fixed;
        top: 80px;
        right: 20px;
        z-index: 9999;
        min-width: 300px;
        max-width: 450px;
        background: white;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        box-shadow: 0 12px 32px rgba(15, 23, 42, 0.18);
        opacity: 0;
        visibility: hidden;
        transform: translateY(-10px);
        transition: opacity 0.2s ease, transform 0.2s ease, visibility 0.2s;
        overflow: hidden;
    }
    
    .global-toast.show {
        opacity: 1;
        visibility: visible;
        transform: translateY(0);
    }
    
    .toast-content {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 16px 20px;
    }
    
    .toast-icon {
        font-size: 1.5rem;
    }
    
    .toast-message {
        flex: 1;
        font-size: 0.9rem;
        font-weight: 500;
        color: #1f2937;
    }
    
    .toast-close {
        border: 0;
        background: transparent;
        cursor: pointer;
        color: #9ca3af;
        transition: color 0.3s ease;
        font-size: 1.2rem;
        padding: 0.25rem;
    }
    
    .toast-close:hover {
        color: #4b5563;
    }

    .toast-close:focus-visible,
    .format-btn:focus-visible,
    #uploadBtn:focus-visible,
    .btn-download:focus-visible,
    .remove-video:focus-visible,
    .btn-secondary:focus-visible {
        outline: 3px solid #818cf8;
        outline-offset: 3px;
    }

    .btn-secondary {
        border: 1px solid #cbd5e1;
        background: #ffffff;
        color: #334155;
        border-radius: 2rem;
        cursor: pointer;
        font: inherit;
        font-weight: 600;
        padding: 0.9rem 1.4rem;
        transition: background 0.2s ease, border-color 0.2s ease;
    }

    .btn-secondary:hover {
        background: #f1f5f9;
        border-color: #94a3b8;
    }
    
    .toast-progress {
        height: 3px;
        width: 100%;
        animation: progress 3s linear forwards;
    }
    
    .global-toast.success .toast-progress {
        background: #10b981;
    }
    
    .global-toast.error .toast-progress {
        background: #ef4444;
    }
    
    .global-toast.info .toast-progress {
        background: #3b82f6;
    }
    
    @keyframes progress {
        0% { width: 100%; }
        100% { width: 0%; }
    }
    
    /* Responsive */
    @media (max-width: 768px) {
        .hero {
            padding: 2rem 1rem;
        }
        
        .format-btn {
            padding: 0.5rem 1rem;
            font-size: 0.9rem;
        }
        
        .global-toast {
            top: 70px;
            right: 10px;
            left: 10px;
            min-width: auto;
            max-width: none;
        }
    }
</style>

<!-- Global Toast Container -->
<div id="globalToast" class="global-toast" role="status" aria-live="polite" aria-atomic="true">
    <div class="toast-content">
        <i class="fas fa-info-circle toast-icon"></i>
        <span class="toast-message">Message</span>
        <button type="button" class="toast-close" aria-label="Dismiss notification"><i class="fas fa-times"></i></button>
    </div>
    <div class="toast-progress"></div>
</div>

<div class="hero" data-aos="fade-up">
    <h1><i class="fas fa-music"></i> Extract Audio from Video</h1>
    <p>Convert any video to high-quality audio in seconds. Free, fast, and secure.</p>
</div>

<div class="upload-card" data-aos="fade-up" data-aos-delay="100">
    <div class="drop-zone" id="dropZone">
        <i class="fas fa-cloud-upload-alt"></i>
        <h3>Drag & Drop Your Video Here</h3>
        <p>or click to browse</p>
        <input type="file" id="fileInput" accept=".mp4,.avi,.mov,.mkv,.webm,.flv,.wmv,.m4v,.mpg,.mpeg" style="display: none;">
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
        <button type="button" class="format-btn active" data-format="mp3" aria-pressed="true">MP3 <small>(Best Compatibility)</small></button>
        <button type="button" class="format-btn" data-format="wav" aria-pressed="false">WAV <small>(Lossless)</small></button>
        <button type="button" class="format-btn" data-format="ogg" aria-pressed="false">OGG <small>(Open Source)</small></button>
        <button type="button" class="format-btn" data-format="m4a" aria-pressed="false">M4A <small>(Apple)</small></button>
        <button type="button" class="format-btn" data-format="flac" aria-pressed="false">FLAC <small>(Lossless)</small></button>
    </div>
    
    <div style="text-align: center;">
        <button type="button" id="uploadBtn" disabled>Select video first <i class="fas fa-arrow-right"></i></button>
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
        <div class="progress-readout">
            <span class="progress-phase" id="progressPhase">Ready</span>
            <strong class="progress-value"><span id="progressPercent">0</span><small id="progressUnit">%</small></strong>
        </div>
        <div class="progress-bar-container" role="progressbar" aria-label="Current process progress" aria-valuemin="0" aria-valuemax="100" aria-valuenow="0">
            <div class="progress-bar" id="progressBar"></div>
        </div>
        <div class="progress-details">
            <span id="progressDetail">Select a video to begin.</span>
            <span><i class="fas fa-clock"></i> <span id="elapsedTime">0s</span></span>
        </div>
    </div>
    
    <!-- Download Section - Stores the direct download URL -->
    <div id="downloadSection" style="display: none; text-align: center;" data-download-url="">
        <button class="btn-download" id="downloadBtn">
            <i class="fas fa-download"></i> Download Audio
        </button>
        <button type="button" class="btn-secondary" id="clearBtn" style="margin-left: 1rem;">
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
        <p>Your files remain on this server until you remove them with Clear</p>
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
let isProcessing = false;
let statusErrorNotified = false;
let highestProgress = 0;
let currentProgressPhase = 'idle';

// Global Toast System
const toastElement = document.getElementById('globalToast');
const toastMessage = toastElement.querySelector('.toast-message');
const toastIcon = toastElement.querySelector('.toast-icon');
const toastProgress = toastElement.querySelector('.toast-progress');
let toastTimeout = null;

function showGlobalToast(message, type = 'info', duration = 3000) {
    if (toastTimeout) clearTimeout(toastTimeout);
    toastElement.classList.remove('success', 'error', 'info', 'show');
    
    switch(type) {
        case 'success':
            toastIcon.className = 'fas fa-check-circle toast-icon';
            toastIcon.style.color = '#10b981';
            toastElement.classList.add('success');
            break;
        case 'error':
            toastIcon.className = 'fas fa-exclamation-circle toast-icon';
            toastIcon.style.color = '#ef4444';
            toastElement.classList.add('error');
            break;
        case 'info':
        default:
            toastIcon.className = 'fas fa-info-circle toast-icon';
            toastIcon.style.color = '#3b82f6';
            toastElement.classList.add('info');
            break;
    }
    
    toastMessage.textContent = message;
    toastProgress.style.animation = 'none';
    void toastProgress.offsetWidth;
    toastProgress.style.animation = 'progress ' + duration + 'ms linear forwards';
    toastElement.classList.add('show');
    toastTimeout = setTimeout(() => {
        toastElement.classList.remove('show');
    }, duration);
}

toastElement.querySelector('.toast-close').addEventListener('click', () => {
    toastElement.classList.remove('show');
    if (toastTimeout) clearTimeout(toastTimeout);
});

function formatFileSize(bytes) {
    if (bytes === 0) return '0 Bytes';
    const k = 1024;
    const sizes = ['Bytes', 'KB', 'MB', 'GB'];
    const i = Math.floor(Math.log(bytes) / Math.log(k));
    return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
}

// Format selection
document.querySelectorAll('.format-selector .format-btn').forEach(btn => {
    btn.addEventListener('click', () => {
        if (isProcessing) {
            showGlobalToast('Wait for the current conversion to finish before changing formats.', 'info');
            return;
        }
        document.querySelectorAll('.format-selector .format-btn').forEach(b => {
            b.classList.remove('active');
            b.setAttribute('aria-pressed', 'false');
        });
        btn.classList.add('active');
        btn.setAttribute('aria-pressed', 'true');
        currentAudioFormat = btn.getAttribute('data-format');
        if (selectedFile) {
            document.getElementById('uploadBtn').disabled = false;
            document.getElementById('uploadBtn').innerHTML = 'Convert to ' + currentAudioFormat.toUpperCase() + ' <i class="fas fa-arrow-right"></i>';
        }
        showGlobalToast('Output format changed to ' + currentAudioFormat.toUpperCase() + '.', 'info', 1500);
    });
});

// Drag and drop
const dropZone = document.getElementById('dropZone');
const fileInput = document.getElementById('fileInput');

dropZone.addEventListener('click', event => {
    if (!isProcessing && event.target !== fileInput) fileInput.click();
});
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
    handleFile(e.dataTransfer.files[0]);
});

fileInput.addEventListener('change', () => {
    if (fileInput.files[0]) {
        handleFile(fileInput.files[0]);
    }
});

const supportedVideoExtensions = new Set(['mp4', 'avi', 'mov', 'mkv', 'webm', 'flv', 'wmv', 'm4v', 'mpg', 'mpeg']);
const maxFileSize = 1024 * 1024 * 1024;

function handleFile(file) {
    if (!file) return;
    if (isProcessing) {
        showGlobalToast('Wait until the current upload or conversion finishes.', 'info');
        return;
    }
    if (currentRequestId) {
        showGlobalToast('Clear the current request before selecting another video.', 'info');
        return;
    }

    const extension = file.name.split('.').pop().toLowerCase();
    if (!supportedVideoExtensions.has(extension)) {
        fileInput.value = '';
        showGlobalToast('Unsupported video type. Choose MP4, MOV, MKV, WEBM, AVI, or another supported video.', 'error', 5000);
        return;
    }
    if (file.size === 0 || file.size > maxFileSize) {
        fileInput.value = '';
        showGlobalToast(file.size === 0 ? 'The selected video is empty.' : 'The maximum video size is 1 GB.', 'error', 5000);
        return;
    }

    const previewVideo = document.getElementById('previewVideo');
    if (previewVideo.src.startsWith('blob:')) URL.revokeObjectURL(previewVideo.src);
    selectedFile = file;
    
    const videoPreview = document.getElementById('videoPreview');
    const previewFileName = document.getElementById('previewFileName');
    const previewFileSize = document.getElementById('previewFileSize');
    
    const videoUrl = URL.createObjectURL(file);
    previewVideo.src = videoUrl;
    previewFileName.textContent = file.name;
    previewFileSize.textContent = formatFileSize(file.size);
    videoPreview.style.display = 'block';
    
    document.getElementById('uploadBtn').disabled = false;
    document.getElementById('uploadBtn').innerHTML = 'Convert to ' + currentAudioFormat.toUpperCase() + ' <i class="fas fa-arrow-right"></i>';
    showGlobalToast('Video ready: ' + file.name, 'success', 2500);
    dropZone.style.opacity = '0.7';
}

document.getElementById('removeVideoBtn').addEventListener('click', async () => {
    if (isProcessing) {
        showGlobalToast('Wait for the current upload or conversion to finish before removing this video.', 'info');
        return;
    }
    try {
        if (currentRequestId) await clearRequest(currentRequestId);
        resetForm();
        showGlobalToast('Video and temporary files removed.', 'success');
    } catch (error) {
        showGlobalToast(error.message, 'error', 5000);
    }
});

function updateProgressUI(progress, status, message, indeterminate = false) {
    const progressBar = document.getElementById('progressBar');
    const progressPercent = document.getElementById('progressPercent');
    const progressUnit = document.getElementById('progressUnit');
    const progressPhase = document.getElementById('progressPhase');
    const progressDetail = document.getElementById('progressDetail');
    const progressMessage = document.getElementById('progressMessage');
    const progressTitle = document.getElementById('progressTitle');
    const progressIcon = document.getElementById('progressIcon');
    const progressContainer = document.querySelector('.progress-bar-container');
    
    let phase = 'extract';
    if (status === 'UPLOADING' || status === 'UPLOADED') phase = 'upload';
    if (status === 'FAILED' && currentProgressPhase !== 'idle') phase = currentProgressPhase;
    if (status === 'IDLE') phase = 'idle';
    if (phase !== currentProgressPhase) {
        currentProgressPhase = phase;
        highestProgress = 0;
    }

    const parsedProgress = Number(progress);
    const unknownProgress = indeterminate || progress === null || !Number.isFinite(parsedProgress) || parsedProgress < 0;
    const numericProgress = Math.max(0, Math.min(100, Number.isFinite(parsedProgress) ? parsedProgress : 0));
    if (status === 'IDLE') highestProgress = 0;
    else if (!unknownProgress) highestProgress = Math.max(highestProgress, numericProgress);
    const visibleProgress = highestProgress;
    const isIndeterminate = unknownProgress && status !== 'FAILED' && status !== 'IDLE';
    const phaseLabels = {
        UPLOADING: 'Uploading video',
        UPLOADED: 'Upload complete',
        EXTRACTING: 'Extracting audio',
        COMPLETED: 'Audio ready',
        FAILED: 'Needs attention',
        IDLE: 'Ready'
    };

    progressBar.style.width = isIndeterminate ? '34%' : visibleProgress + '%';
    progressPercent.textContent = isIndeterminate ? '—' : visibleProgress;
    progressUnit.style.display = isIndeterminate ? 'none' : '';
    progressContainer.classList.toggle('indeterminate', isIndeterminate);
    if (isIndeterminate) {
        progressContainer.removeAttribute('aria-valuenow');
        progressContainer.setAttribute('aria-valuetext', message || 'Processing');
    } else {
        progressContainer.setAttribute('aria-valuenow', visibleProgress);
        progressContainer.setAttribute('aria-valuetext', visibleProgress + '%');
    }
    progressPhase.textContent = phaseLabels[status] || 'Processing';
    progressDetail.textContent = message || phaseLabels[status] || 'Processing';
    
    if (message) progressMessage.textContent = message;
    
    switch(status) {
        case 'UPLOADING':
            progressTitle.textContent = 'Uploading Video';
            progressIcon.className = 'fas fa-upload fa-fade';
            progressIcon.style.color = '#4f46e5';
            break;
        case 'UPLOADED':
            progressTitle.textContent = 'Upload Complete';
            progressIcon.className = 'fas fa-check-circle';
            progressIcon.style.color = '#10b981';
            break;
        case 'EXTRACTING':
            progressTitle.textContent = 'Extracting Audio';
            progressIcon.className = 'fas fa-microphone-alt fa-fade';
            progressIcon.style.color = '#4f46e5';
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
            progressIcon.style.color = '#4f46e5';
    }
}

function startElapsedTimer() {
    if (elapsedTimer) clearInterval(elapsedTimer);
    startTime = Date.now();
    elapsedTimer = setInterval(() => {
        const elapsed = Math.floor((Date.now() - startTime) / 1000);
        document.getElementById('elapsedTime').textContent = elapsed + 's';
    }, 1000);
}

const contextPath = '${pageContext.request.contextPath}';

async function readApiResponse(response, fallbackMessage) {
    let payload = null;
    try {
        payload = await response.json();
    } catch (error) {
        console.error('Could not read server response:', error);
    }
    if (!response.ok || !payload || payload.success !== true) {
        const statusText = response.status ? ' (HTTP ' + response.status + ')' : '';
        throw new Error(payload && payload.error ? payload.error : fallbackMessage + statusText);
    }
    return payload;
}

function setProcessing(processing) {
    isProcessing = processing;
    document.getElementById('fileInput').disabled = processing;
    document.getElementById('removeVideoBtn').disabled = processing;
    document.querySelectorAll('.format-selector .format-btn').forEach(button => {
        button.disabled = processing;
    });
    document.getElementById('uploadBtn').disabled = processing || !selectedFile;
}

function uploadVideo(formData) {
    return new Promise((resolve, reject) => {
        const xhr = new XMLHttpRequest();
        xhr.open('POST', contextPath + '/api/upload');
        xhr.responseType = 'json';
        xhr.upload.addEventListener('progress', event => {
            if (!event.lengthComputable || !event.total) {
                updateProgressUI(-1, 'UPLOADING', 'Uploading video…', true);
                return;
            }
            const percent = Math.min(100, Math.round((event.loaded / event.total) * 100));
            const detail = percent >= 100
                ? 'Upload sent. Waiting for server confirmation…'
                : 'Uploading video… ' + formatFileSize(event.loaded) + ' of ' + formatFileSize(event.total) + ' sent.';
            updateProgressUI(percent, 'UPLOADING', detail);
        });
        xhr.onload = () => {
            const payload = xhr.response;
            if (xhr.status < 200 || xhr.status >= 300 || !payload || payload.success !== true) {
                reject(new Error(payload && payload.error ? payload.error : 'Upload failed (HTTP ' + xhr.status + ').'));
                return;
            }
            updateProgressUI(100, 'UPLOADED', 'Upload complete. Preparing audio extraction…');
            resolve(payload);
        };
        xhr.onerror = () => reject(new Error('Network error during upload. Check your connection and try again.'));
        xhr.ontimeout = () => reject(new Error('Upload timed out. Please try again.'));
        xhr.send(formData);
    });
}

function stopActivityTimers() {
    if (statusCheckInterval) {
        clearTimeout(statusCheckInterval);
        statusCheckInterval = null;
    }
    if (elapsedTimer) {
        clearInterval(elapsedTimer);
        elapsedTimer = null;
    }
}

async function completeExtraction(extractResult) {
    if (!extractResult.downloadUrl) {
        throw new Error('Conversion finished, but the server did not provide a download link.');
    }
    const downloadSection = document.getElementById('downloadSection');
    downloadSection.setAttribute('data-download-url', extractResult.downloadUrl);
    downloadSection.style.display = 'block';
    document.getElementById('uploadBtn').style.display = 'none';
    document.getElementById('progressSection').style.display = 'none';
    stopActivityTimers();
    setProcessing(false);
    showGlobalToast('Conversion complete. Your ' + currentAudioFormat.toUpperCase() + ' audio is ready to download.', 'success', 5000);
}

async function startExtraction() {
    const query = new URLSearchParams({
        requestId: currentRequestId,
        audioFormat: currentAudioFormat
    });
    const response = await fetch(contextPath + '/api/extract?' + query.toString(), { method: 'POST' });
    const result = await readApiResponse(response, 'Could not start audio extraction.');
    if (result.status === 'COMPLETED') {
        await completeExtraction(result);
        return;
    }
    if (result.status !== 'EXTRACTING') {
        throw new Error('The server returned an unexpected extraction status.');
    }
    updateProgressUI(-1, 'EXTRACTING', 'Starting audio extraction…', true);
    showGlobalToast('Audio extraction started.', 'info');
    statusErrorNotified = false;
    startStatusPolling();
}

// Main upload and extract function
document.getElementById('uploadBtn').addEventListener('click', async () => {
    if (!selectedFile || isProcessing) return;

    const uploadButton = document.getElementById('uploadBtn');
    highestProgress = 0;
    setProcessing(true);
    uploadButton.style.display = 'block';
    uploadButton.innerHTML = '<i class="fas fa-spinner fa-spin"></i> ' + (currentRequestId ? 'Retrying conversion...' : 'Uploading video...');
    document.getElementById('progressSection').style.display = 'block';
    document.getElementById('progressSection').style.opacity = '1';
    document.getElementById('elapsedTime').textContent = '0s';
    updateProgressUI(currentRequestId ? -1 : 0, currentRequestId ? 'EXTRACTING' : 'UPLOADING',
        currentRequestId ? 'Restarting audio extraction…' : 'Preparing your video upload...', Boolean(currentRequestId));
    startElapsedTimer();

    try {
        if (!currentRequestId) {
            const formData = new FormData();
            formData.append('videoFile', selectedFile);
            formData.append('audioFormat', currentAudioFormat);
            showGlobalToast('Uploading ' + selectedFile.name + '.', 'info', 5000);
            const uploadResult = await uploadVideo(formData);
            if (!uploadResult.data || !uploadResult.data.id) {
                throw new Error('The server response did not include an upload request ID.');
            }
            currentRequestId = uploadResult.data.id;
            showGlobalToast('Video uploaded. Starting audio extraction.', 'success');
        } else {
            showGlobalToast('Retrying audio conversion.', 'info');
        }
        await startExtraction();
    } catch (error) {
        console.error('Upload or extraction start failed:', error);
        stopActivityTimers();
        setProcessing(false);
        uploadButton.style.display = 'block';
        uploadButton.disabled = false;
        uploadButton.innerHTML = 'Retry ' + (currentRequestId ? 'conversion' : 'upload') + ' to ' + currentAudioFormat.toUpperCase() + ' <i class="fas fa-arrow-right"></i>';
        updateProgressUI(0, 'FAILED', error.message);
        showGlobalToast(error.message, 'error', 5000);
    }
});

function startStatusPolling() {
    if (statusCheckInterval) clearTimeout(statusCheckInterval);
    if (!currentRequestId) {
        showGlobalToast('Cannot check progress because the request ID is missing.', 'error', 5000);
        setProcessing(false);
        return;
    }

    async function checkStatus() {
        try {
            const query = new URLSearchParams({ requestId: currentRequestId });
            const response = await fetch(contextPath + '/api/status?' + query.toString());
            const result = await readApiResponse(response, 'Could not check conversion progress.');
            if (!result.data || !result.data.status) {
                throw new Error('The server returned an invalid progress update.');
            }

            const request = result.data;
            const status = request.status;
            const rawProgress = Number(request.progress);
            const progress = Number.isFinite(rawProgress) ? rawProgress : -1;
            updateProgressUI(progress, status, getStatusMessage(status, progress), progress < 0);

            if (status === 'COMPLETED') {
                const extractQuery = new URLSearchParams({
                    requestId: currentRequestId,
                    audioFormat: currentAudioFormat
                });
                const extractResponse = await fetch(contextPath + '/api/extract?' + extractQuery.toString(), { method: 'POST' });
                const extractResult = await readApiResponse(extractResponse, 'Conversion finished, but the download could not be prepared.');
                await completeExtraction(extractResult);
                return;
            }
            statusErrorNotified = false;
            if (status === 'FAILED') {
                stopActivityTimers();
                setProcessing(false);
                document.getElementById('uploadBtn').style.display = 'block';
                document.getElementById('uploadBtn').disabled = false;
                document.getElementById('uploadBtn').innerHTML = 'Retry conversion to ' + currentAudioFormat.toUpperCase() + ' <i class="fas fa-arrow-right"></i>';
                showGlobalToast(request.errorMessage || 'Audio extraction failed. Try again or choose another format.', 'error', 6000);
                return;
            }
        } catch (error) {
            console.error('Progress update failed:', error);
            if (!statusErrorNotified) {
                showGlobalToast(error.message + ' Retrying automatically.', 'error', 5000);
                statusErrorNotified = true;
            }
        }
        statusCheckInterval = setTimeout(checkStatus, 500);
    }

    statusCheckInterval = setTimeout(checkStatus, 0);
}

function getStatusMessage(status, progress) {
    switch(status) {
        case 'UPLOADED': return 'Upload complete. Preparing extraction...';
        case 'EXTRACTING':
            return progress < 0
                ? 'Waiting for FFmpeg timing data…'
                : progress + '% of the media duration processed.';
        case 'COMPLETED': return 'Audio extraction complete! Ready for download.';
        case 'FAILED': return 'Extraction failed. Please try again.';
        default: return 'Processing your video...';
    }
}

document.getElementById('downloadBtn').addEventListener('click', () => {
    const downloadSection = document.getElementById('downloadSection');
    const downloadUrl = downloadSection.getAttribute('data-download-url');

    if (!downloadUrl) {
        showGlobalToast('No audio file available. Please extract a video first.', 'error');
        return;
    }

    try {
        const link = document.createElement('a');
        link.href = downloadUrl;
        link.style.display = 'none';
        document.body.appendChild(link);
        link.click();
        link.remove();
        showGlobalToast('Download requested. Check your browser downloads.', 'success', 5000);
    } catch (error) {
        console.error('Could not start download:', error);
        showGlobalToast('Could not start the download. Please try again.', 'error', 5000);
    }
});

async function clearRequest(requestId) {
    const query = new URLSearchParams({ requestId: requestId });
    const response = await fetch(contextPath + '/api/clear?' + query.toString(), { method: 'POST' });
    await readApiResponse(response, 'Could not remove the temporary files.');
}

document.getElementById('clearBtn').addEventListener('click', async () => {
    if (!currentRequestId) {
        resetForm();
        showGlobalToast('The workspace is clear.', 'info');
        return;
    }

    const clearButton = document.getElementById('clearBtn');
    clearButton.disabled = true;
    try {
        await clearRequest(currentRequestId);
        resetForm();
        showGlobalToast('Temporary video and audio files were removed.', 'success', 4000);
    } catch (error) {
        console.error('Cleanup failed:', error);
        showGlobalToast(error.message, 'error', 5000);
    } finally {
        clearButton.disabled = false;
    }
});

function resetForm() {
    stopActivityTimers();
    selectedFile = null;
    currentRequestId = null;
    statusErrorNotified = false;
    highestProgress = 0;
    const previewVideo = document.getElementById('previewVideo');
    if (previewVideo.src.startsWith('blob:')) URL.revokeObjectURL(previewVideo.src);
    previewVideo.removeAttribute('src');
    previewVideo.load();
    
    const downloadSection = document.getElementById('downloadSection');
    downloadSection.setAttribute('data-download-url', '');
    
    document.getElementById('videoPreview').style.display = 'none';
    document.getElementById('uploadBtn').style.display = 'block';
    document.getElementById('uploadBtn').disabled = true;
    document.getElementById('uploadBtn').innerHTML = 'Select video first <i class="fas fa-arrow-right"></i>';
    document.getElementById('progressSection').style.display = 'none';
    document.getElementById('progressSection').style.opacity = '1';
    downloadSection.style.display = 'none';
    document.getElementById('fileInput').value = '';
    dropZone.style.opacity = '1';
    document.getElementById('elapsedTime').textContent = '0s';
    updateProgressUI(0, 'IDLE', 'Select a video to begin.');
    setProcessing(false);
}
</script>

<jsp:include page="footer.jsp" />