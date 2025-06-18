<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us</title>
<link rel="icon" href="{{ asset('images/Logo3.PNG') }}" type="image/png">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <!-- Styles -->
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    <link rel="stylesheet" href="{{ asset('css/AboutUs.css') }}">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
     <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <!-- Scripts -->
    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
        <style>
       
      
      /* Stars Background */
      .stars-bg {
          position: fixed;
          top: 0;
          left: 0;
          width: 100%;
          height: 100%;
          background: radial-gradient(white, rgba(184, 55, 55, 0.2) 2px, transparent 3px);
          background-size: 50px 50px;
          opacity: 0.1;
          z-index: -1;
      }
      
      /* Services Section */
      .seo-services {
          padding: 80px 0 0;
          position: relative;
          overflow: hidden;
         

      }
      
      .service-label {
          margin-bottom: 20px;
      }
      
      .service-label span {
          color: maroon;
          font-weight: 600;
          font-size: 14px;
          
          letter-spacing: 1px;
          display: inline-block;
      }
      
      .service-label i {
          margin-right: 5px;
      }
      
      .main-heading {
          color: white;
          font-size: 42px;
          font-weight: 700;
          margin-bottom: 60px;
          line-height: 1.2;
      }
      
      .services-row {
          justify-content: center;
          margin-bottom: 50px;
      }
      
      /* Service Cards */
      .service-card {
          background-color: maroon;
          border-radius: 10px;
          padding: 24px;
          margin-left: 2%;
          margin-right: 2%;
          display: flex;
          flex-direction: column;
          transition: transform 0.3s ease;
          
      }
      
      .service-card:hover {
          transform: translateY(-10px);
      }
      
      .card-header {
          display: flex;
          justify-content: space-between;
          align-items: flex-start;
          
      }
      
      .icon-container {
          width: 50px;
          height: 50px;
          border: 1px solid white;
          border-radius: 50%;
          display: flex;
          align-items: center;
          justify-content: center;
      }
      
      .icon-container i {
          color: white;
          font-size: 20px;
      }
      
      .service-number {
          color: white;
          font-weight: bold;
          font-size: 16px;
      }
      
      .service-title {
          font-size: 22px;
          font-weight: 600;
          margin-bottom: 15px;
          color: white
      }
      
      .service-description {
          font-size: 14px;
          color: #cccccc;
          margin-top: auto;
          line-height: 1.5;
      }
      
      /* Rocket Section */
      .rocket-section {
          position: relative;
          height: 300px;
          margin-top: 0px;
      }
      
      .card1{
        margin-top: 150px;
      
      }
      
      .card2{
        margin-top: 75px;
      }
      
     
        .curved-line {
    position: absolute;
    top: -250px;
    left: 50%;
    transform: translateX(-50%);
    width: 100%;
    height: 2050px;
    border-top: 3px solid #ff8c00; /* Only top border needed */
    border-radius: 50%;
    z-index: 1;
}

      .rocket-container {
          position: absolute;
          bottom: 200px;
          left: 50%;
          transform: translateX(-50%);
          z-index: 2;
      }
      
      .rocket-image {
    width: 180px;
    height: auto;
    margin-top: 800px;
    animation: floatUpDown 3s ease-in-out infinite; /* Smooth up & down motion */
}

@keyframes floatUpDown {
    0%, 100% {
        transform: translateY(0); /* Start and End at the same position */
    }
    50% {
        transform: translateY(-30px); /* Moves up by 30px */
    }
}

      .cloud-shape {
          position: absolute;
          bottom: 0px;
          height: 80px;
          background-color: rgb(255, 254, 254);
          border-radius: 50% 50% 0 0;
      }
      
      .cloud-shape.left {
          left: 0;
          width: 40%;
      }
      
      .cloud-shape.right {
          right: 0;
          width: 40%;
      }
      
      /* Responsive Adjustments */
      @media (max-width: 992px) {
          .main-heading {
              font-size: 36px;
          }
          
          .services-row {
              margin-bottom: 30px;
          }
          .card1{
        margin-top: 0px;
      
      }

      .rocket-section {
              height: 250px;
              display: none;
          }
      .card2{
        margin-top: 0px;
      }
      }
      
      @media (max-width: 768px) {
          .main-heading {
              font-size: 30px;
              margin-bottom: 40px;
          }
          
          .rocket-section {
              height: 250px;
              display: none;
          }
          
          .curved-line {
              width: 90%;
          }
          .card1{
        margin-top: 0px;
      
      }
      
      .card2{
        margin-top: 0px;
      }
      }
      
      @media (max-width: 576px) {
          .seo-services {
              padding: 50px 0 0;
          }
          
          .main-heading {
              font-size: 26px;
          }
          
          .service-card {
              margin-bottom: 20px;
          }
          .card1{
        margin-top: 0px;
      
      }
      .rocket-section {
              height: 250px;
              display: none;
          }
      
      .card2{
        margin-top: 0px;
      }
      }

    


/* Image Placeholder */
.image-placeholder {
    width: 100%;
    height: 400px;
    background-color: #f1f5f9;
    border-radius: 8px;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
}

.placeholder-icon {
    width: 60px;
    height: 60px;
    background-color: #ffffff;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 2;
    border: 1px solid #e2e8f0;
}

.placeholder-icon i {
    font-size: 24px;
    color: #94a3b8;
}

.placeholder-lines {
    position: absolute;
    width: 100%;
    height: 100%;
    top: 0;
    left: 0;
}

.line {
    position: absolute;
    background-color: #e2e8f0;
}

.horizontal {
    width: 100%;
    height: 1px;
    top: 50%;
    left: 0;
}

.vertical {
    width: 1px;
    height: 100%;
    top: 0;
    left: 50%;
}

.diagonal-1 {
    width: 1px;
    height: 141%;
    top: -20%;
    left: 50%;
    transform: rotate(45deg);
}

.diagonal-2 {
    width: 1px;
    height: 141%;
    top: -20%;
    left: 50%;
    transform: rotate(-45deg);
}

/* Stats Box */
.stats-box {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    background-color: maroon;
    color: white;
    padding: 20px;
    text-align: center;
}

.stats-number {
    font-size: 36px;
    font-weight: 700;
    margin: 0;
}

/* Content Section */
.content-section {
    padding: 20px;
    margin-bottom: 20px;
}

/* Services List */
.services-list {
    margin-bottom: 30px;
}

.service-item {
    display: flex;
    align-items: center;
    margin-bottom: 15px;
}

.service-icon {
    margin-right: 10px;
    color: maroon;
    font-size: 12px;
}

.service-text {
    font-size: 16px;
    color: #334155;
}

/* Learn More Button */
.learn-more-btn {
    background-color: maroon;
    color: white;
    border: none;
    border-radius: 4px;
    padding: 10px 10px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
}

.learn-more-btn:hover {
    background-color: rgb(85, 15, 15);
}

.learn-more-btn i {
    margin-left: 8px;
}

/* Live Chat Button */
.live-chat-btn {
   
   
    
    background-color: #ffffff;
    border-radius: 50px;
    padding: 10px 10px;
   
    align-items: center;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    cursor: pointer;
    transition: all 0.3s ease;
    
    width: 120px
}

.live-chat-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
}

.chat-icon {
    width: 36px;
    height: 36px;
    background-color: maroon;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-right: 10px;
}

.chat-icon i {
    color: white;
    font-size: 16px;
}

.chat-text {
    font-size: 16px;
    font-weight: 600;
    color: #0f172a;
}

/* Responsive Adjustments */
@media (max-width: 992px) {
    .main-heading {
        font-size: 32px;
    }
}

@media (max-width: 768px) {
    .image-placeholder {
        height: 300px;
        margin-bottom: 20px;
    }
    
    .main-heading {
        font-size: 28px;
    }
    
    .stats-box {
        position: relative;
        margin-top: -20px;
        margin-bottom: 20px;
    }
}

@media (max-width: 576px) {
    .main-heading {
        font-size: 24px;
    }
    
    .live-chat-btn {
        padding: 8px 16px;
    }
    
    .chat-icon {
        width: 32px;
        height: 32px;
    }
    
    .chat-text {
        font-size: 14px;
    }
}

.main-heading {
    font-size: 36px;
    font-weight: 700;
    
    margin-bottom: 20px;
    line-height: 1.2;
}

.main-text {
    font-size: 16px;
    color: #475569;
    margin-bottom: 30px;
}

/* Custom Section */
.custom-container {
    display: flex; /* Aligns elements in a row */
    justify-content: space-between; /* Pushes items to left & right */
    align-items: center; /* Centers vertically */
    gap: 50px; /* Adjust spacing between left & right sections */
}

.custom-section {
    flex: 1; /* Makes left section flexible */
}

.services-list {
    flex: 1.5; /* Makes right section larger */
}


.custom-heading {
    font-size: 20px;
    font-weight: 500;
    color: #0f172a;
    margin-bottom: 15px;
}

.success-text {
    font-size: 14px;
    color: #64748b;
}



.services-section {
    
    background-color: #f7f7f7;
    min-height: 100vh;
    display: flex;
    align-items: center;
}


/* Left Column */
.left-column {
    flex: 1;
    min-width: 300px;
    max-height: 80vh;
    overflow-y: auto;
  ;
    /* Styling the scrollbar */
    scrollbar-width: thin;
    scrollbar-color: #e0e0e0 #f7f7f7;
}

.left-column::-webkit-scrollbar {
    width: 6px;
}

.left-column::-webkit-scrollbar-track {
    background: #f7f7f7;
}

.left-column::-webkit-scrollbar-thumb {
    background-color: #e0e0e0;
    border-radius: 6px;
}

.content-wrapper {
    padding: 20px;
}

h2 {
    font-size: 2.5rem;
    font-weight: 600;
    margin-bottom: 20px;
    line-height: 1.2;
    
}

h2 span {
    display: block;
    color: maroon;
}

.left-column p {
    font-size: 1rem;
    margin-bottom: 30px;
    color: #666;
}




/* Right Column */
.right-column {
    flex: 1;
    min-width: 300px;
}

.timeline {
    position: relative;
    padding: 20px 0;
}

.timeline-item {
    display: flex;
    margin-bottom: 30px;
    position: relative;
}

.timeline-icon {
    width: 50px;
    height: 50px;
    background-color: white;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-right: 20px;
    border: 2px solid maroon;
    z-index: 2;
    color: maroon;
}

.timeline-icon svg {
    width: 24px;
    height: 24px;
}

.timeline-content {
    background-color: white;
    border-radius: 8px;
    padding: 20px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
    flex: 1;
}

.timeline-content h3 {
    font-size: 1.2rem;
    margin-bottom: 10px;
    color: #333;
}

.timeline-content p {
    font-size: 0.9rem;
    color: #666;
}

.timeline-connector {
    position: absolute;
    left: 25px;
    width: 2px;
    height: 30px;
    background-color: maroon;
    margin-left: -1px;
    z-index: 1;
}

/* Responsive Design */
@media (max-width: 768px) {
    
    
    .left-column, .right-column {
        width: 100%;
    }
    
    .left-column {
        max-height: none;
        overflow-y: visible;
        padding-right: 0;
    }
    
    h2 {
        font-size: 2rem;
    }
}
body {
    overflow-x: hidden;
}

          </style>
</head>

<body>
  @include('include.header')
      <!-- Banner -->
      <div class="service-banner">
        <img src="../images/onalo all banner-02.jpg" alt="" style="width:100%">
      </div>
      <!-- Skill to improve company brand -->
      <!-- <div class="about-section">
        <div class="about-wrapper">
          <div class="about-image">
            <img src="../images/laptop-2.jpg" data-aos="fade-right" data-aos-duration="1000">
          </div>
          <div class="about-content">
            <span class="about-badge" data-aos="fade-left" data-aos-duration="2000">About Company</span>
            <h1 class="about-title" data-aos="fade-left" data-aos-duration="2000">Let’s make something awesome together
            </h1>
            <p class="about-text" data-aos="fade-left" data-aos-duration="1000">We're not just another agency – we're
              your digital growth partners. With years of industry experience and a passion for innovation, our team is
              dedicated to delivering measurable results propel your business forward.
            </p>
            <div class="custom-container">
              <div class="left-container">
                <h1>Analytics Reporting</h1>
                <p>Lorem ipsum dolor sit, amet consectetur adipisicing elit. Quo voluptate dignissimos debitis.</p>
              </div>
              <div class="right-container">
                <h1>Data Guard Sentinel</h1>
                <p>Lorem ipsum dolor sit, amet consectetur adipisicing elit. Quo voluptate dignissimos debitis.</p>
              </div>
            </div>
            <div class="action-buttons" data-aos="fade-up" data-aos-duration="1000">
              <button class="explore-btn">Explore More</button>
              <div class="action-icon">
                <img src="../../images/rightArrow.png" alt="">
              </div>
            </div>
          </div>
        </div>
      </div> -->
      <!-- Skill to improve company brand2 -->
      {{-- <div class="about-section">
        <div class="about-wrapper">
          <div class="about-image">
            <img src="../images/skill softex.png" data-aos="fade-right" data-aos-duration="1000">
          </div>
          <div class="about-content">
            <span class="about-badge" data-aos="fade-left" data-aos-duration="2000" style="width: 120px; color: maroon">ABOUT US</span>
            <h1 class="about-title" data-aos="fade-left" data-aos-duration="2000">Boost Your Business with Results-Driven Marketing</h1>
            <div class="content-container">
              <p class="about-text" data-aos="fade-left" data-aos-duration="700">Onalo Media, part of <b><a href="https://ayeshasolutionsgroup.com/" style="text-decoration: none">Ayesha Solutions Group</a></b>, specializes in SEO, social media marketing, paid ads, and branding to boost visibility and conversions. With data-driven strategies, we help businesses grow and succeed. Let’s build your brand and dominate the market!
              </p>
              
            </div>
            <div>
              <h3>Need Custom?</h3>
              <p>We completed 85% success<br> project in business
              </p>
              <button class="text-light btn"  style="background-color: maroon; border-radius: 30px; width: 220px">Learn More<img src="images/arrow-up-right.png" alt=""></button>
            </div>
            <div class="feature-container" data-aos="fade-up" data-aos-duration="1000">
              <div class="feature-box">
                <span class="feature-icon">
                  <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="15" height="15" viewBox="0 0 30 30"
                    style="fill:#FFFFFF;">
                    <path
                      d="M 26.980469 5.9902344 A 1.0001 1.0001 0 0 0 26.292969 6.2929688 L 11 21.585938 L 4.7070312 15.292969 A 1.0001 1.0001 0 1 0 3.2929688 16.707031 L 10.292969 23.707031 A 1.0001 1.0001 0 0 0 11.707031 23.707031 L 27.707031 7.7070312 A 1.0001 1.0001 0 0 0 26.980469 5.9902344 z">
                    </path>
                  </svg>
                </span>
                <p>SEO & Paid Ads Mastery
                </p>
              </div>
              <div class="feature-box">
                <span class="feature-icon">
                  <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="15" height="15" viewBox="0 0 30 30"
                    style="fill:#FFFFFF;">
                    <path
                      d="M 26.980469 5.9902344 A 1.0001 1.0001 0 0 0 26.292969 6.2929688 L 11 21.585938 L 4.7070312 15.292969 A 1.0001 1.0001 0 1 0 3.2929688 16.707031 L 10.292969 23.707031 A 1.0001 1.0001 0 0 0 11.707031 23.707031 L 27.707031 7.7070312 A 1.0001 1.0001 0 0 0 26.980469 5.9902344 z">
                    </path>
                  </svg>
                </span>
                <p>Branding & Social Media Growth  </p>
              </div>
              <div class="feature-box">
                <span class="feature-icon">
                  <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="15" height="15" viewBox="0 0 30 30"
                    style="fill:#FFFFFF;">
                    <path
                      d="M 26.980469 5.9902344 A 1.0001 1.0001 0 0 0 26.292969 6.2929688 L 11 21.585938 L 4.7070312 15.292969 A 1.0001 1.0001 0 1 0 3.2929688 16.707031 L 10.292969 23.707031 A 1.0001 1.0001 0 0 0 11.707031 23.707031 L 27.707031 7.7070312 A 1.0001 1.0001 0 0 0 26.980469 5.9902344 z">
                    </path>
                  </svg>
                </span>
                <p>Data-Driven Marketing Solutions</p>
              </div>
              <div class="feature-box">
                <span class="feature-icon">
                  <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="15" height="15" viewBox="0 0 30 30"
                    style="fill:#FFFFFF;">
                    <path
                      d="M 26.980469 5.9902344 A 1.0001 1.0001 0 0 0 26.292969 6.2929688 L 11 21.585938 L 4.7070312 15.292969 A 1.0001 1.0001 0 1 0 3.2929688 16.707031 L 10.292969 23.707031 A 1.0001 1.0001 0 0 0 11.707031 23.707031 L 27.707031 7.7070312 A 1.0001 1.0001 0 0 0 26.980469 5.9902344 z">
                    </path>
                  </svg>
                </span>
                <p>Maximized Business Conversions</p>
              </div>
            </div>

            <div class="action-buttons" data-aos="fade-up" data-aos-duration="1000">
              
            </div>
          </div>
        </div>
      </div>
       --}}

  
    
        <div class="row mt-5">
            <!-- Left Column with Image Placeholder -->
            <div class="col-md-6 position-relative">
                <div class="image-placeholder">
                    <div class="placeholder-icon" data-aos="fade-right" data-aos-duration="1000">
                     
                        <img src="../images/skill softex.png" data-aos="fade-right" data-aos-duration="1000">
                      
                    </div>
                    
                </div>
                
                <!-- Stats Box -->
                
            </div>
            
            <!-- Right Column with Content -->
            <div class="col-md-6">
                <div class="content-section" data-aos="fade-left" data-aos-duration="1000">
                    <h1 class="main-heading" style="color: maroon">Driving Growth with Our Expertise and Passion</h1>
                    
                    <p class="main-text">
                        At the core of our journey lies a commitment to driving growth fueled by a combination of expertise and passion. We believe growth is not just about numbers— it's about creating meaningful impact, fostering innovation, and building relationships that last. Our team brings a wealth of knowledge, experience, and dedication to every project.
                    </p>
                    
                    <div class="custom-container">
                      <!-- Left Section -->
                      <div class="custom-section">
                          <h3 class="custom-heading">Need Custom?</h3>
                          
                          <div class="success-text">
                              We completed 85% success project in business
                          </div>
                  
                          <a href="{{ url('/services') }}" class="learn-more-btn" style="text-decoration: none; height: 50px;">
                              LEARN MORE<i class="fa-solid fa-arrow-right"></i> </a>
                          
                      </div>
                  
                      <!-- Right Section -->
                      <div class="services-list">
                          <div class="service-item">
                              <div class="service-icon">
                                  <i class="fa-solid fa-circle"></i>
                              </div>
                              <span class="service-text">Marketing professional</span>
                          </div>
                  
                          <div class="service-item">
                              <div class="service-icon">
                                  <i class="fa-solid fa-circle"></i>
                              </div>
                              <span class="service-text">Help businesses increase</span>
                          </div>
                  
                          <div class="service-item">
                              <div class="service-icon">
                                  <i class="fa-solid fa-circle"></i>
                              </div>
                              <span class="service-text">Latest technologies</span>
                          </div>
                  
                          <div class="service-item">
                              <div class="service-icon">
                                  <i class="fa-solid fa-circle"></i>
                              </div>
                              <span class="service-text">Measurable results</span>
                          </div>
                          <div class="live-chat-btn">
                            <a href="https://wa.me/212669882204" target="_blank" class="chat-icon">
                                <i class="fa-brands fa-whatsapp" style="font-size: 25px;"></i>
                            </a>
                        </div>
                        
                          
                            <span class="chat-text">Chat Now</span>
                        </div>
                    
                      </div>
                  </div>
                  </div>
                  </div>
                  </div>
                </div>
                  



    
    <div class="row justify-content-center">
      <div class="col-md-10 text-center">
          <div class="service-label" data-aos="fade-left" data-aos-duration="1000">
              <span><i class="fa-solid fa-bolt-lightning" data-aos="fade-left" data-aos-duration="1000"></i> Our Expertise</span>
          </div>
          </div>
        </div>

        <section class="services-section d-flex flex-wrap align-items-start justify-content-center gap-5 px-3 py-5">
          <div class="left-column" data-aos="fade-right" data-aos-duration="1000">
              <div class="content-wrapper">
                  <h2>Where Expertise Meets <span>Exceptional Results</span></h2>
                  <p>We're experts in transformational solutions and projects to drive your business. We bring deep knowledge, elite strategies and solutions to every project.</p>
                  <a href="{{ url('/contact') }}" class="learn-more-btn" style="text-decoration: none">Contact Us</a>
              </div>
          </div>
      
          <div class="right-column" data-aos="fade-left" data-aos-duration="1000">
            <div class="timeline">
                <!-- Item 1 -->
                <div class="timeline-item">
                    <div class="timeline-icon">
                        <!-- Transparency & Communication -->
                        <svg xmlns="http://www.w3.org/2000/svg" fill="none" stroke="currentColor" stroke-width="2"
                            stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                            <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2z" />
                        </svg>
                    </div>
                    <div class="timeline-content">
                        <h3>Transparency & Communication</h3>
                        <p>Transparent processes that keep you in the loop during planning, execution, and delivery.</p>
                    </div>
                </div>
        
                <div class="timeline-connector"></div>
        
                <!-- Item 2 -->
                <div class="timeline-item">
                    <div class="timeline-icon">
                        <!-- Cutting Edge Tools & Techniques -->
                        <svg xmlns="http://www.w3.org/2000/svg" fill="none" stroke="currentColor" stroke-width="2"
                            stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                            <path d="M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z" />
                        </svg>
                    </div>
                    <div class="timeline-content">
                        <h3>Cutting Edge Tools & Techniques</h3>
                        <p>We deploy modern technology, methodology, and best practices.</p>
                    </div>
                </div>
        
                <div class="timeline-connector"></div>
        
                <!-- Item 3 -->
                <div class="timeline-item">
                    <div class="timeline-icon">
                        <!-- Dedicated Support & Expertise -->
                        <svg xmlns="http://www.w3.org/2000/svg" fill="none" stroke="currentColor" stroke-width="2"
                            stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2" />
                            <circle cx="9" cy="7" r="4" />
                            <path d="M23 21v-2a4 4 0 0 0-3-3.87" />
                            <path d="M16 3.13a4 4 0 0 1 0 7.75" />
                        </svg>
                    </div>
                    <div class="timeline-content">
                        <h3>Dedicated Support & Expertise</h3>
                        <p>Ongoing guidance, technical consulting, and implementation.</p>
                    </div>
                </div>
        
                <div class="timeline-connector"></div>
        
                <!-- Item 4 -->
                <div class="timeline-item">
                    <div class="timeline-icon">
                        <!-- Results-Oriented Culture -->
                        <svg xmlns="http://www.w3.org/2000/svg" fill="none" stroke="currentColor" stroke-width="2"
                            stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                            <polyline points="22 12 18 12 15 21 9 3 6 12 2 12" />
                        </svg>
                    </div>
                    <div class="timeline-content">
                        <h3>Results-Oriented Culture</h3>
                        <p>Clear metrics, measurable outcomes, and continuous improvement.</p>
                    </div>
                </div>
            </div>
        </div>
       
      

 
<div class="row justify-content-center">
                <div class="col-md-10 text-center">
                    <div class="service-label" data-aos="fade-left" data-aos-duration="1000">
                        <span><i class="fa-solid fa-bolt-lightning" data-aos="fade-left" data-aos-duration="1000"></i> Our Services</span>
                    </div>
                    </div>
                 
    <section class="seo-services skills-section" data-aos="fade-right" data-aos-duration="1000">
        
   
            <div class="row justify-content-center">
                <div class="col-md-10 text-center">
                    
               
                    <h3 class="main-heading" data-aos="fade-left" data-aos-duration="1000">Achieve Top Rankings with Cutting-Edge SEO Services!</h3>
                </div>
            </div>

            <div class=" row services-row" data-aos="fade-up" data-aos-duration="2000"> 
                <!-- Service Card 1 -->
                
                <div class="col-lg  mb-2">
                    <div class="service-card card1">
                        <div class="card-header">
                            <div class="icon-container">
                                <i class="fa-solid fa-scroll"></i>
                            </div>
                            <span class="service-number">01.</span>
                        </div>
                        <h3 class="service-title">Content Marketing</h3>
                        <p class="service-description">Content marketing isn't just about words; it's about connection. By help into loyal customers.</p>
                    </div>
                </div>

                <!-- Service Card 2 -->
                <div class="col-lg mb-2">
                    <div class="service-card card2">
                        <div class="card-header">
                            <div class="icon-container">
                                <i class="fa-solid fa-rocket"></i>
                            </div>
                            <span class="service-number">02.</span>
                        </div>
                        <h3 class="service-title">SEO Optimization</h3>
                        <p class="service-description">We optimize every click, every keyword, and every page to a brand of search results.</p>
                    </div>
                </div>

                <!-- Service Card 3 -->
                <div class="col-lg  mb-2">
                    <div class="service-card card3">
                        <div class="card-header">
                            <div class="icon-container">
                                <i class="fa-solid fa-magnifying-glass-chart"></i>
                            </div>
                            <span class="service-number">03.</span>
                        </div>
                        <h3 class="service-title">Analytics & Report</h3>
                        <p class="service-description">our analytics and reporting, you'll gain a clear picture of your the opportunities to grow.</p>
                    </div>
                </div>

                <!-- Service Card 4 -->
                <div class="col-lg mb-2">
                    <div class="service-card card2">
                        <div class="card-header">
                            <div class="icon-container">
                                <i class="fa-solid fa-lightbulb"></i>
                            </div>
                            <span class="service-number">04.</span>
                        </div>
                        <h3 class="service-title">Brand Strategy</h3>
                        <p class="service-description">Your brand's journey starts with a powerful strategy aligns vision with impact your unique story.</p>
                    </div>
                </div>

                <!-- Service Card 5 -->
                <div class="col-lg  mb-2">
                    <div class="service-card card1">
                        <div class="card-header">
                            <div class="icon-container text-light">
                                <i class="fa-solid fa-gear "></i>
                            </div>
                            <span class="service-number">05.</span>
                        </div>
                        <h3 class="service-title">Influencer Marketing</h3>
                        <p class="service-description">Turn influence into impact of With influencer marketing, we connect and your driving and brand</p>
                    </div>
                </div>
            </div>
        

        <!-- Rocket and Curved Line -->
        <div class="rocket-section" >
            <div class="curved-line"></div>
            
            <div class="cloud-shape left"></div>
            <div class="cloud-shape right"></div>
            <div class="rocket-container">
              <img class="rocket-image" src="images/rocket.png" alt="">
              
              
          </div>
          </div>
        
    </section>



      <!-- Experience -->
      <div class="about-section">
        <div class="about-wrapper">
          <div class="about-content">
            
              <span class="custom-blog-badge me-5" data-aos="fade-left" data-aos-duration="1000" style="width:190px">Why Choose Us?</span>
              
         
            <h1 class="about-title" data-aos="fade-left" data-aos-duration="2000">Maximize Success with Innovative Marketing Strategies.</h1>
            <p class="about-text" data-aos="fade-left" data-aos-duration="1000">We craft strategic marketing solutions that boost visibility, drive engagement, and maximize conversions. With expert SEO, branding, and data-driven campaigns, we help businesses achieve real growth.
            </p>
            <div class="progress-card">
              <div class="progress-items">
                <div class="progress-info">
                  <span class="progress-title">Brand Growth Strategy  </span>
                  <span class="progress-percent">100%</span>
                </div>
                <div class="progress-bar">
                  <div class="progress-fill" style="width: 100%;" data-aos="fade-right" data-aos-duration="1000"></div>
                </div>
              </div>
              <div class="progress-items">
                <div class="progress-info">
                  <span class="progress-title">Performance Marketing </span>
                  <span class="progress-percent">98%</span>
                </div>
                <div class="progress-bar">
                  <div class="progress-fill" style="width: 98%;" data-aos="fade-right" data-aos-duration="1000"></div>
                </div>
              </div>
              <div class="progress-items">
                <div class="progress-info">
                  <span class="progress-title">Conversion Optimization</span>
                  <span class="progress-percent">100%</span>
                </div>
                <div class="progress-bar">
                  <div class="progress-fill" style="width: 100%;" data-aos="fade-right" data-aos-duration="1000"></div>
                </div>
              </div>
            </div>
            
          </div>
          <div class="about-image">
            <img src="../images/laptop-2.jpg" data-aos="fade-right" data-aos-duration="1000">
          </div>
        </div>
      </div>
      <!-- Counter -->
      <section class="counter-section">
        <div class="counter-content">
          <div class="counter-heading">
            {{-- <span class="counter-badge" data-aos="fade-right" data-aos-duration="1000"><h5>COUNTER</h5></span> --}}
            <h1 data-aos="fade-right" data-aos-duration="1000" data-aos-delay="300">Make Your Marketing More Effective
            </h1>
          </div>
          <div class="stats" data-aos="fade-up" data-aos-duration="1000">
            <div class="stat">
              <h3>98+</h3>
              <p>Projects Done</p>
            </div>
            <div class="stat">
              <h3>100%</h3>
              <p>Happy Clients</p>
            </div>
            <div class="stat">
              <h3>12+</h3>
              <p>Team Members</p>
            </div>
          </div>
        </div>
        <div class="counter-image">
          <img src="../images/video.jpg" alt="Team Working">
          <button class="play-button">▶</button>
        </div>
      </section>
      <!-- Team Member -->
      
      <div class="text-center">
        <div class="team-container-upper">
            <div class="custom-blog-container text-center">
                <span class="custom-blog-badge" data-aos="fade-left" data-aos-duration="1000" style="width:120px;">
                    Our Team
                </span>
            </div>
            <h2 class="team-heading mt-3">Meet the creative minds at Onalo Media</h2>
        </div>
    
        <div class="">
          <div class="team-container d-flex flex-wrap justify-content-center gap-4" id="team-container">
            @foreach($teamMembers as $member)
            <div class="team-card text-center shadow p-4 rounded" data-aos="fade-up" data-aos-delay="0" data-aos-duration="1000" 
                 style="width: 280px;">
                <img src="{{ asset($member->image) }}" alt="{{ $member->name }}" 
                     class="team-image" 
                     style="width: 100%; height: 280px; object-fit: cover;">
                <div class="team-info mt-3">
                    <h3 class="team-name fw-bold">{{ $member->name }}</h3>
                    <p class="team-role text-muted text-center">{{ $member->role }}</p>
                </div>
            </div>
            @endforeach
        </div>
        
        </div>
    </div>
    
      <!-- Skills  -->
      <section class="skills-section mb-5">
        <div class="skills-header" data-aos="fade-right" data-aos-duration="1000">
          <h2>Our Skills</h2>
        </div>
        <div class="skills-grid">
          <div class="skill-item" data-aos="fade-up" data-aos-duration="1000">
            <h3>82%</h3>
            <p>SMM</p>
          </div>
          <div class="skill-item" data-aos="fade-up" data-aos-duration="1000" data-aos-delay="200">
            <h3>59%</h3>
            <p>PPC</p>
          </div>
          <div class="skill-item" data-aos="fade-up" data-aos-duration="1000" data-aos-delay="500">
            <h3>99%</h3>
            <p>SEO</p>
          </div>
          <div class="skill-item" data-aos="fade-up" data-aos-duration="1000" data-aos-delay="700">
            <h3>96%</h3>
            <p>Digital Marketing</p>
          </div>
        </div>
      </section>
      <!-- Customer Review -->
      {{-- <div class="custom-testimonials-container">
        <span class="custom-testimonials-label" data-aos="fade-left" data-aos-duration="1000">
          TESTIMONIALS
        </span>
        <div class="custom-testimonials-content">
          <h2 class="custom-testimonials-heading" data-aos="fade-up" data-aos-delay="100" data-aos-duration="1000">
            What Our Awesome Customers Say
          </h2>
          <p class="custom-testimonials-description" data-aos="fade-up" data-aos-delay="100" data-aos-duration="1000">
            It is a long-established fact that a reader will be distracted by the readable content of a page when
            looking at its layout. This is the point of using lorem Ipsum.
          </p>
          <div class="btn-container">
            <button class="custom-carousel-btn-min custom-carousel-prev prevBtn" id="">
              <img class="customer-icon" src="images/left-icon.svg" alt="">
            </button>
            <button class="custom-carousel-btn-min custom-carousel-next nextBtn" id="">
              <img class="customer-icon" src="images/right-icon.svg" alt="">
            </button>
          </div>
        </div>
      </div>
      <div class="custom-carousel-container">
        <button class="custom-carousel-btn custom-carousel-prev prevBtn" id=""><img class="customer-icon"
            src="../images/left-icon.svg" alt=""></button>
        <div class="custom-carousel-wrapper">
          <div class="custom-carousel-track" id="carousel1">
            <div class="custom-carousel-card card-review">
              <div class="custom-card-header-review">
                <div class="custom-rating">
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                </div>
                <div class="custom-quote">&#10078;</div>
              </div>
              <div class="custom-card-profile">
                <div class="custom-avatar">
                  <img src="../images/avatarlogo.png" alt="User Image of Esther Howard" class="custom-avatar-img" />
                </div>
                <div>
                  <h3 class="custom-user-name">Esther Howard</h3>
                  <p class="custom-user-role">Nursing Assistant</p>
                </div>
              </div>
              <p class="custom-card-text">
                Consectetur adipiscing elit. Integer nunc viverra laoreet est the is porta pretium metus
                aliquam eget maecenas porta is nunc viverra Aenean.
              </p>
            </div>
            <div class="custom-carousel-card card-review">
              <div class="custom-card-header-review">
                <div class="custom-rating">
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                </div>
                <div class="custom-quote">&#10078;</div>
              </div>
              <div class="custom-card-profile">
                <div class="custom-avatar">
                  <img src="../images/avatarlogo.png" alt="User Image of John Doe" class="custom-avatar-img" />
                </div>
                <div>
                  <h3 class="custom-user-name">John Doe</h3>
                  <p class="custom-user-role">Software Engineer</p>
                </div>
              </div>
              <p class="custom-card-text">
                Integer nunc viverra laoreet est the is porta pretium metus aliquam eget maecenas porta.
              </p>
            </div>
            <div class="custom-carousel-card card-review">
              <div class="custom-card-header-review">
                <div class="custom-rating">
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9734;</span>
                </div>
                <div class="custom-quote">&#10078;</div>
              </div>
              <div class="custom-card-profile">
                <div class="custom-avatar">
                  <img src="../images/avatarlogo.png" alt="User Image of Jane Smith" class="custom-avatar-img" />
                </div>
                <div>
                  <h3 class="custom-user-name">Jane Smith</h3>
                  <p class="custom-user-role">Graphic Designer</p>
                </div>
              </div>
              <p class="custom-card-text">
                Nunc viverra laoreet est the is porta pretium metus aliquam eget maecenas porta.
              </p>
            </div>
            <div class="custom-carousel-card card-review">
              <div class="custom-card-header-review">
                <div class="custom-rating">
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                  <span class="custom-star">&#9733;</span>
                </div>
                <div class="custom-quote">&#10078;</div>
              </div>
              <div class="custom-card-profile">
                <div class="custom-avatar">
                  <img src="../images/avatarlogo.png" alt="User Image of Michael Brown" class="custom-avatar-img" />
                </div>
                <div>
                  <h3 class="custom-user-name">Michael Brown</h3>
                  <p class="custom-user-role">Project Manager</p>
                </div>
              </div>
              <p class="custom-card-text">
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer nunc viverra laoreet
                est the is porta pretium metus.
              </p>
            </div>
          </div>

        </div>
        <button class="custom-carousel-btn custom-carousel-next nextBtn" id=""><img class="customer-icon"
            src="../images/right-icon.svg" alt=""></button>
      </div>
       --}}
      <!-- Footer -->
     @include('include.footer')

     <script>
      function filterCards(category) {
          // Hide all cards first
          document.querySelectorAll('.card-category').forEach(function (card) {
              card.style.display = 'none';  // Hide all cards
          });
  
          // Show cards of the selected category
          document.querySelectorAll('.card-category').forEach(function (card) {
              if (card.getAttribute('data-category') === category) {
                  card.style.display = 'block';  // Show the cards of the selected category
              }
          });
      }
  
      // Initial state: Show all cards by default
      filterCards('digital');
  </script>
</html>