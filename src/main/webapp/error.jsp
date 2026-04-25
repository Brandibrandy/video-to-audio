<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="Error" />
</jsp:include>

<style>
    .error-container {
        text-align: center;
        padding: 4rem 2rem;
        background: white;
        border-radius: 2rem;
        margin: 2rem 0;
    }
    
    .error-code {
        font-size: 6rem;
        font-weight: 800;
        background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
        margin-bottom: 1rem;
    }
    
    .error-message {
        font-size: 1.5rem;
        margin-bottom: 2rem;
    }
    
    .home-btn {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 1rem 2rem;
        border-radius: 2rem;
        text-decoration: none;
        display: inline-block;
        transition: transform 0.3s ease;
    }
    
    .home-btn:hover {
        transform: scale(1.05);
    }
</style>

<div class="error-container" data-aos="zoom-in">
    <div class="error-code">
        <%= request.getAttribute("javax.servlet.error.status_code") != null ? 
            request.getAttribute("javax.servlet.error.status_code") : "500" %>
    </div>
    <div class="error-message">
        <i class="fas fa-exclamation-triangle" style="color: #ef4444; font-size: 3rem;"></i>
        <p>Oops! Something went wrong.</p>
    </div>
    <a href="${pageContext.request.contextPath}/" class="home-btn">
        <i class="fas fa-home"></i> Back to Home
    </a>
</div>

<jsp:include page="footer.jsp" />