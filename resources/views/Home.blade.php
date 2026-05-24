<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Onalo Media</title>
<link rel="icon" href="{{ asset('images/Logo3.PNG') }}" type="image/png">
    
    <!-- Styles -->
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    
    <!-- Scripts -->
    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
      
</head>

<body>
   @include('include.header')
  @if(session('success'))
    <div class="alert" id="alertBox" style="background-color: #9213139d; color: #fff; position: fixed; top: 20px; left: 50%; transform: translateX(-50%); z-index: 9999; width: 60%; padding: 15px 20px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2); font-size: 16px;">
        <span class="close-btn" onclick="closeAlert()" style="position: absolute; top: 10px; right: 20px; cursor: pointer; font-size: 22px; font-weight: bold;">&times;</span>
        {{ session('success') }}
    </div>
@endif

@if(session('error'))
    <div class="alert" id="alertBox" style="background-color: #9213139d; color: #fff; position: fixed; top: 20px; left: 50%; transform: translateX(-50%); z-index: 9999; width: 60%; padding: 15px 20px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2); font-size: 16px;">
        <span class="close-btn" onclick="closeAlert()" style="position: absolute; top: 10px; right: 20px; cursor: pointer; font-size: 22px; font-weight: bold;">&times;</span>
        {{ session('error') }}
    </div>
@endif

<script>
    // Auto-hide after 3 seconds with fade-out
    setTimeout(function () {
        let alertBox = document.getElementById('alertBox');
        if (alertBox) {
            alertBox.style.transition = "opacity 0.5s ease";
            alertBox.style.opacity = 0;
            setTimeout(() => alertBox.remove(), 500); // remove after fade
        }
    }, 3000);

    // Close button functionality
    function closeAlert() {
        let alertBox = document.getElementById('alertBox');
        if (alertBox) {
            alertBox.remove();
        }
    }
</script>


            <!-- Hero Section -->
            <div class="containers">
                <!-- Content -->
                <div class="content">
                    {{-- <div class="box">
                        <p class="box-text">Onalo Media Expertise</p>

                    </div> --}}
                    <h1 class="title mt-5">
                       
                    </h1>
                    
                    <p class="description">
                        Our dedicated team of SEO professionals is committed to driving targeted traffic to your website and increasing your online visibility.
                    </p>
                    
                    {{-- <p class="highlighted-text" data-aos="fade-right" data-aos-duration="1000">##Analyze Your Website
                        With SEOMAX</p> --}}
                    {{-- <div class="input-container" data-aos="fade-right" data-aos-duration="1000" data-aos-delay="100">
                        <input type="text" placeholder="Your Web URL" class="url-input" />
                        <button class="analyze-button">
                            <p class="analyze-text">Analyze Website</p>
                            <p class="analyze-text-mobile">Analyze</p>
                            <svg xmlns="http://www.w3.org/2000/svg" class="arrow-icon" viewBox="0 0 20 20"
                                fill="currentColor">
                                <path fill-rule="evenodd"
                                    d="M10.293 15.707a1 1 0 010-1.414L13.586 11H4a1 1 0 110-2h9.586l-3.293-3.293a1 1 0 111.414-1.414l5 5a1 1 0 010 1.414l-5 5a1 1 0 01-1.414 0z"
                                    clip-rule="evenodd" />
                            </svg>
                        </button>
                    </div> --}}
                </div>
                <!-- Navigation Buttons -->
                <button class="prev"><img src="images/left-icon.svg" alt=""></button>
                <button class="next"><img src="images/right-icon.svg" alt=""></button>
            </div>
            <!-- Skill to improve company brand -->
            <div class="about-section">
                <div class="about-wrapper">
                    <div class="about-image">
                        <img src="./images/skill softex.png" data-aos="fade-right" data-aos-duration="1000">
                    </div>
                    <div class="about-content">
                        <span class="about-badge" data-aos="fade-left" data-aos-duration="2000" style="width: 180px">About Company</span>
                        <h1 class="about-title" data-aos="fade-left" data-aos-duration="2000">Transforming Brands with Creative Excellence</h1>

                        <p class="about-text" data-aos="fade-left" data-aos-duration="1000">Onalo Media is a branch of Ayesha Solutions Group, delivering innovative marketing, print, and digital media solutions to help businesses thrive in the digital era.</p>

                        <div class="progress-wrapper" data-aos="fade-up" data-aos-duration="1000">
                            <!-- Progress Circle 1 -->
                            <div class="progress-item">
                                <div class="progress-circle">
                                    <svg class="progress-svg">
                                        <circle cx="50%" cy="50%" r="35" class="progress-bg"></circle>
                                        <circle cx="50%" cy="50%" r="35" class="progress-bar" stroke-dasharray="220"
                                            stroke-dashoffset="0"></circle>
                                    </svg>
                                    <div class="progress-text">100%</div>
                                </div>
                                <p class="progress-label">Brand Strategy & Positioning</p>
                            </div>

                            <!-- Progress Circle 2 -->
                            <div class="progress-item">
                                <div class="progress-circle">
                                    <svg class="progress-svg">
                                        <circle cx="50%" cy="50%" r="35" class="progress-bg"></circle>
                                        <circle cx="50%" cy="50%" r="35" class="progress-bar" stroke-dasharray="220"
                                            stroke-dashoffset="5"></circle>
                                    </svg>
                                    <div class="progress-text">95%</div>
                                </div>
                                <p class="progress-label">Content Marketing & SEO</p>
                            </div>
                        </div>

                        <div class="progress-wrapper" data-aos="fade-up" data-aos-duration="1000">
                            <!-- Progress Circle 3 -->
                            <div class="progress-item">
                                <div class="progress-circle">
                                    <svg class="progress-svg">
                                        <circle cx="50%" cy="50%" r="35" class="progress-bg"></circle>
                                        <circle cx="50%" cy="50%" r="35" class="progress-bar" stroke-dasharray="220"
                                            stroke-dashoffset="10"></circle>
                                    </svg>
                                    <div class="progress-text">90%</div>
                                </div>
                                <p class="progress-label">Social Media Advertising</p>
                            </div>

                            <!-- Progress Circle 4 -->
                            <div class="progress-item">
                                <div class="progress-circle">
                                    <svg class="progress-svg">
                                        <circle cx="50%" cy="50%" r="35" class="progress-bg"></circle>
                                        <circle cx="50%" cy="50%" r="35" class="progress-bar" stroke-dasharray="220"
                                            stroke-dashoffset="0"></circle>
                                    </svg>
                                    <div class="progress-text">100%</div>
                                </div>
                                <p class="progress-label">Lead Generation & Conversion</p>
                            </div>
                        </div>

                        <div class="action-buttons" data-aos="fade-up" data-aos-duration="1000">
                            <a href="{{ url('/about') }}" style="text-decoration: none"><button class="explore-btn">Explore More</button></a>
                            <div class="action-icon">
                                <a href="{{ url('/about') }}" style="text-decoration: none"><img src="./images/arrow-up-right.png" alt="">
                                </a></div>
                        </div>
                    </div>
                </div>
                <div class="custom-seo-header">
                    
                    <a href="{{ url('/contact') }}" style="text-decoration: none"><button class="custom-seo-btn md:block hidden" data-aos="fade-right" data-aos-duration="1000"
                        data-aos-delay="700">
                        Request A Free Consultation
                    </button></a>
                </div>
            </div>
            <!-- Services upper -->
            <div class="custom-seo-container">
                <div class="custom-section text-center">
                    <span class="custom-tag1" data-aos="fade-left" data-aos-duration="1000" style="width:140px"><h6>Our Services</h6></span>
                    
                </div>
            
                <h1 class="custom-seo-title">
                    Features Loved by Clients of ONALO MEDIA
                </h1>
            
                <!-- Filter Buttons -->
                <div class="btn-container-services d-flex justify-content-center flex-wrap mb-5">
                    <a href="javascript:void(0);" onclick="filterCards('digital')" class="pricing-button text-decoration-none" data-category="digital" data-aos="fade-right" data-aos-duration="1000">
                        Digital Media
                    </a>
                    <a href="javascript:void(0);" onclick="filterCards('print')" class="pricing-button text-decoration-none" data-category="print" data-aos="fade-right" data-aos-duration="1000">
                        Print Media
                    </a>
                </div>
                
                <!-- Services Section -->
                <div class="row justify-content-center g-4" id="card-container">
                    @foreach ($cards as $card)
                        <div class="col-12 col-sm-6 col-md-6 col-lg-3 card-category" data-category="{{ $card->category }}">
                             <a href="{{ $card->link }}" class="d-block text-decoration-none h-100">
                                <div class="custom-card1 h-100 d-flex flex-column justify-content-start" data-aos="fade-up" data-aos-duration="700">
                                    <div class="custom-card-header mb-3">
                                        <div class="custom-card-icon">
                                            <img src="{{ asset($card->image) }}" alt="{{ $card->title }}" class="img-fluid">
                                        </div>
                                    </div>
                                    <h1 class="custom-card-heading">{{ $card->title }}</h1>
                                    <p class="custom-card-description">{{ $card->description }}</p>
                                </div>
                            </a>
                        </div>
                    @endforeach
                </div>
            </div>
            

      <!-- Work Process -->
     
      
      
    
    
 

<div class="custom-section mt-5">
               
                
            </div>
             <div class="custom-blog-container text-center">
                    <span class="custom-blog-badge" data-aos="fade-left" data-aos-duration="1000" style="width:140px"><h6>How It works</h6></span>
               
            
                <h1 class="custom-seo-title">
                    Work Process Of ONALO MEDIA
                </h1>
            <div class="custom-container2">
                <div class="custom-left">
                    <div class="custom-card" data-aos="fade-right" data-aos-duration="700">
                        <div class="custom-icon">
                            <img src="./images/settings.png" class="custom-img" alt="">
                        </div>
                        <div class="custom-content">
                            <h1 class="custom-title">Understanding Your Business
                            </h1>
                            <p>We begin by analyzing your brand, target audience, and marketing goals to create a solid foundation for your strategy.</p>
                        </div>
                    </div>
                    <div class="custom-card hovered" data-aos="fade-right" data-aos-duration="700" data-aos-delay="100">
                        <div class="custom-icon">
                            <img src="./images/world.svg" class="custom-img" alt="">
                        </div>
                        <div class="custom-content">
                            <h1 class="custom-title">Strategic Planning & Research</h1>
                            <p>Our team conducts in-depth market research and competitor analysis to develop a customized marketing plan.</p>
                        </div>
                    </div>
                    <div class="custom-card" data-aos="fade-right" data-aos-duration="700" data-aos-delay="200">
                        <div class="custom-icon">
                            <img src="./images/envelope.png" class="custom-img" alt="">
                        </div>
                        <div class="custom-content">
                            <h1 class="custom-title">Implementation & Execution</h1>
                            <p>We launch data-driven campaigns across multiple digital channels, ensuring maximum reach and engagement.</p>
                        </div>
                    </div>
                    <div class="custom-card hovered" data-aos="fade-right" data-aos-duration="700" data-aos-delay="100">
                        <div class="custom-icon">
                            <img src="./images/world.svg" class="custom-img" alt="">
                        </div>
                        <div class="custom-content">
                            <h1 class="custom-title">Performance Tracking & Optimization</h1>
                            <p>We continuously monitor campaign performance, refine strategies, and optimize results for sustained growth.</p>
                        </div>
                    </div>
                </div>
                <div class="custom-right">
                    <img src="./images/work process of softex.png" class="custom-img-full" alt="">
                </div>
            </div>
        </div>

        <section class="image-section">
            <div class="image-container">
                <img src="./images/flowchart.png" class="custom-img-full" alt="Flowchart" data-aos="fade-left" data-aos-duration="700">
            </div>
        </section>
            
            <section class="custom-step-section">
                <div class="custom-step-container ">

                    <div class="custom-step-item" data-aos="fade-up" data-aos-duration="700" data-aos-once="true">
                        <div class="custom-step-icon custom-bg-orange">
                            <img width="40" height="40" src="https://img.icons8.com/ios/50/FFFFFF/case-study.png"
                                alt="case-study" />
                        </div>
                        <h4 class="custom-step-title">Research</h4>
                        <p class="custom-step-text">We dig deep into market trends, competitors, and audience behavior to craft the perfect strategy.</p>
                        <span class="custom-step-badge custom-badge-blue">1ST STEP</span>
                    </div>

                    <div class="custom-step-item" data-aos="fade-up" data-aos-duration="700" data-aos-delay="300" data-aos-once="true">
                        <div class="custom-step-icon custom-bg-blue">
                            <img width="40" height="40"
                                src="https://img.icons8.com/ios-filled/50/FFFFFF/sorting-options.png"
                                alt="sorting-options" />
                        </div>
                        <h4 class="custom-step-title">Customize</h4>
                        <p class="custom-step-text">Your business is unique, and so is our approach. We shape solutions that fit your goals perfectly.</p>
                        <span class="custom-step-badge custom-badge-orange">2ND STEP</span>
                    </div>

                    <div class="custom-step-item" data-aos="fade-up" data-aos-duration="700" data-aos-delay="500" data-aos-once="true">
                        <div class="custom-step-icon custom-bg-orange">
                            <img width="40" height="40"
                                src="https://img.icons8.com/external-smashingstocks-mixed-smashing-stocks/68/FFFFFF/external-targeting-finance-trading-and-banking-smashingstocks-mixed-smashing-stocks-2.png"
                                alt="external-targeting-finance-trading-and-banking-smashingstocks-mixed-smashing-stocks-2" />
                        </div>
                        <h4 class="custom-step-title">Targeting</h4>
                        <p class="custom-step-text">Reaching the right people at the right time, our smart targeting turns leads into loyal customers.</p>
                        <span class="custom-step-badge custom-badge-blue">3RD STEP</span>
                    </div>

                    <div class="custom-step-item"data-aos="fade-up" data-aos-duration="700" data-aos-delay="700" data-aos-once="true">
                        <div class="custom-step-icon custom-bg-blue">
                            <img width="40" height="40" src="https://img.icons8.com/wired/64/FFFFFF/define-location.png"
                                alt="define-location" />
                        </div>
                        <h4 class="custom-step-title">Result</h4>
                        <p class="custom-step-text">More visibility, more engagement, and real growth you can see and measure.</p>
                        <span class="custom-step-badge custom-badge-orange">4TH STEP</span>
                    </div>

                </div>
            </section>
            
            <!-- Case Studies -->
            <div class="team-container-upper">
                <span class="Case-studies-tag mt-5" data-aos="fade-left" data-aos-duration="1000" style="width:190px">Featured Projects</span>
                <h2 class="team-heading">Our Case Studies</h2>
            </div>
            <div class="grid-container" id="grid-container">
                <div class="card-case-studies card-large">
                    <img src="/images/28.png" alt="Web Design" />
                    <p class="card-title-case-studies">Web Design</p>
                </div>
                <div class="card-case-studies card-large">
                    <img src="/images/5898.png" alt="Social Media Posts" />
                    <p class="card-title-case-studies">Social Media Posts</p>
                </div>
                <div class="card-case-studies">
                    <img src="images/32.png" alt="Marketing Campaign" />
                    <p class="card-title-case-studies">Marketing Campaign</p>
                </div>
                <div class="card-case-studies">
                    <img src="images/29.png" alt="Motion Graphics" />
                    <p class="card-title-case-studies">Motion Graphics</p>
                </div>
                <div class="card-case-studies">
                    <img src="images/30.png" alt="Brand Design" />
                    <p class="card-title-case-studies">Brand Design</p>
                </div>
                <div class="card-case-studies">
                    <img src="images/31.png" alt="Packaging Design" />
                    <p class="card-title-case-studies">Packaging Design</p>
                </div>
            </div>
            <!-- Team Member -->
            
            <div class="text-center">
                <div class="team-container-upper">
                    <div class="custom-blog-container text-center">
                        <span class="custom-blog-badge" data-aos="fade-left" data-aos-duration="1000" style="width:120px;">
                            OUR TEAM
                        </span>
                    </div>
                    <h2 class="team-heading mt-3">Meet the creative minds at Onalo Media</h2>
                </div>
            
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
            
            
            
            <!-- Pricing -->
             {{--<div class="pricing-header">
                <span class="pricing-badge" data-aos="fade-left" data-aos-duration="1000">
                    Pricing plan
                </span>
                <h2 class="pricing-title-upper">
                    SEO Marketing Pricing Plans
                </h2>
            </div>
            <div class="pricing-grid">
                <!-- Card 1 -->
                <div class="pricing-card pricing-card-basic" data-aos="fade-up" data-aos-delay="200"
                    data-aos-duration="1000">
                    <p class="pricing-title">BASIC</p>
                    <p class="pricing-description">Ideal for small businesses and startups looking to establish an
                        online presence.</p>
                    <div class="pricing-features">
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Local SEO optimization</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Basic content optimization</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Monthly performance reports</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Comprehensive website audit</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Technical SEO enhancementsdit</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Review generation management</p>
                        </div>
                    </div>
                    <div class="pricing-footer">
                        <h1 class="pricing-cost">$599</h1>
                        <p class="pricing-period">/Month</p>
                    </div>
                    <button class="pricing-button">Choose</button>
                </div>
                <!-- Card 2 -->
                <div class="pricing-card pricing-card-standard" data-aos="fade-up" data-aos-duration="1000">
                    <p class="pricing-title">PREMIUM</p>
                    <p class="pricing-description">For businesses ready to take their online presence to the next level.
                    </p>
                    <div class="pricing-features">
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Local SEO optimization</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Basic content optimization</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Monthly performance reports</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Comprehensive website audit</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Technical SEO enhancementsdit</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Review generation management</p>
                        </div>
                    </div>
                    <div class="pricing-footer">
                        <h1 class="pricing-cost">$699</h1>
                        <p class="pricing-period">/Month</p>
                    </div>
                    <button class="pricing-button">Choose</button>
                </div>
                <div class="pricing-card pricing-card-standard" data-aos="fade-up" data-aos-delay="100"
                    data-aos-duration="1000">
                    <p class="pricing-title">ADVANCE</p>
                    <p class="pricing-description">For businesses ready to take their online presence to the next level.
                    </p>
                    <div class="pricing-features">
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Local SEO optimization</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Basic content optimization</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Monthly performance reports</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Comprehensive website audit</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Technical SEO enhancementsdit</p>
                        </div>
                        <div class="feature">
                            <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                                <path
                                    d="M12 0C5.371 0 0 5.371 0 12s5.371 12 12 12 12-5.371 12-12S18.629 0 12 0zM10 18l-6-6 1.414-1.414L10 15.172l8.586-8.586L20 8l-10 10z" />
                            </svg>
                            <p class="feature-text">Review generation management</p>
                        </div>
                    </div>
                    <div class="pricing-footer">
                        <h1 class="pricing-cost">$799</h1>
                        <p class="pricing-period">/Month</p>
                    </div>
                    <button class="pricing-button">Choose</button>
                </div>
            </div> --}}
            <!-- Customer Review -->
            {{-- <div class="custom-testimonials-container">
                <span class="custom-testimonials-label" data-aos="fade-left" data-aos-duration="1000" style="margin-left:450px;">
                    TESTIMONIALS
                </span>
                <div class="custom-testimonials-content">
                    <h2 class="custom-testimonials-heading" data-aos="fade-up" data-aos-delay="100"
                        data-aos-duration="1000">
                        What Our Awesome Customers Say
                    </h2>
                    <p class="custom-testimonials-description" data-aos="fade-up" data-aos-delay="100"
                        data-aos-duration="1000">
                        It is a long-established fact that a reader will be distracted by the readable content of a page
                        when looking at its layout. This is the point of using lorem Ipsum.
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
                <button class="custom-carousel-btn custom-carousel-prev prevBtn" id="">
                    <img class="customer-icon" src="images/left-icon.svg" alt=""></button>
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
                                    <img src="../images/avatarlogo.png" alt="User Image of Esther Howard"
                                        class="custom-avatar-img" />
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
                                    <img src="../images/avatarlogo.png" alt="User Image of John Doe"
                                        class="custom-avatar-img" />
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
                                    <img src="../images/avatarlogo.png" alt="User Image of Jane Smith"
                                        class="custom-avatar-img" />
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
                                    <img src="../images/avatarlogo.png" alt="User Image of Michael Brown"
                                        class="custom-avatar-img" />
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
                        src="images/right-icon.svg" alt=""></button>
            </div> --}}
            <!-- Blog -->
            
                <div class="custom-blog-container text-center mb-4">
                    <span class="custom-blog-badge" data-aos="fade-left" data-aos-duration="1000" style="width:120px;">OUR BLOG</span>
                    <h2 class="custom-blog-heading">Our Latest Articles & Blog</h2>
                </div>
            
                <div class="d-flex flex-wrap gap-3 justify-content-center">
                    @foreach($blogs as $blog)
                    <div class="card shadow-sm border-0" style="width: 350px;">
                        <img src="{{ asset($blog->image) }}" alt="Blog Image" class="card-img-top">
                        <div class="card-body text-center">
                            <div class="text-muted mb-2">
                                <span class="fw-bold">{{ $blog->author }}</span> | 
                                <span>{{ \Carbon\Carbon::parse($blog->published_at)->format('F d, Y') }}</span>
                            </div>
                            <h5 class="card-title">{{ $blog->title }}</h5>
                            <a href="{{ route('blogs.show', $blog->id) }}" class="btn text-light" style="background-color: maroon">Read More</a>
                        </div>
                    </div>
                    @endforeach
                </div>
           
            
            
                  
                  <!-- Full-screen modal for showing complete blog -->
                  {{-- <div id="full-blog-modal" class="modal" style="display:none;">
                    <div class="modal-content">
                        <span id="close-btn" class="close-btn">&times;</span>
                        <h2 id="modal-title"></h2>
                        <p id="modal-author"></p>
                        <p id="modal-date"></p>
                        <p id="modal-description"></p>
                    </div>
                </div> --}}
                </div>
            
  
  
            <!-- Contact US -->
            <div class="custom-testimonials-container mt-r">
                <div class="custom-blog-container text-center">
                    <span class="custom-blog-badge" data-aos="fade-left" data-aos-duration="1000" style="width:150px">CONTACT US</span>
                    
                </div>
                <div class="custom-testimonials-content">
                    <h2 class="custom-testimonials-heading" data-aos="fade-up" data-aos-delay="100"
                        data-aos-duration="1000">
                        How Can We Assist You Today?
                    </h2>
                    <p class="custom-testimonials-description mt-5" data-aos="fade-up" data-aos-delay="100"
                        data-aos-duration="1000">
                        We’re here to answer your questions and help you every step of the way. Reach out to us for inquiries, collaborations, or support.
                    </p>
                </div>
            </div>
            <div class="Contact-container">
                <div class="contact-wrapper" id="contactWrapper">
                    <div class="form-container">
                        <h1 class="form-title">Get in Touch</h1>
                        <form action="{{ url('/contact') }}" method="POST" class="contact-form">
                            @csrf
                            <div class="form-info-boxes m-2">
                                <input type="text" name="first_name" class="form-input " placeholder="First Name" required />
                                <input type="text" name="last_name" class="form-input" placeholder="Last Name" required />
                            </div>
                            <div class="form-info-boxes m-2">
                                <input type="email" name="email" class="form-input" placeholder="Email Address" required />
                                <input type="tel" name="phone" class="form-input" placeholder="Phone Number" required />
                            </div>
                            <div class="form-info-boxes m-2">
                                <select name="country" class="form-input" required>
                                    
                                        <option value="" disabled selected>Select Country</option>
                                        <option value="Afghanistan">Afghanistan</option>
                                        <option value="Albania">Albania</option>
                                        <option value="Algeria">Algeria</option>
                                        <option value="Andorra">Andorra</option>
                                        <option value="Angola">Angola</option>
                                        <option value="Antigua and Barbuda">Antigua and Barbuda</option>
                                        <option value="Argentina">Argentina</option>
                                        <option value="Armenia">Armenia</option>
                                        <option value="Australia">Australia</option>
                                        <option value="Austria">Austria</option>
                                        <option value="Azerbaijan">Azerbaijan</option>
                                        <option value="Bahamas">Bahamas</option>
                                        <option value="Bahrain">Bahrain</option>
                                        <option value="Bangladesh">Bangladesh</option>
                                        <option value="Barbados">Barbados</option>
                                        <option value="Belarus">Belarus</option>
                                        <option value="Belgium">Belgium</option>
                                        <option value="Belize">Belize</option>
                                        <option value="Benin">Benin</option>
                                        <option value="Bhutan">Bhutan</option>
                                        <option value="Bolivia">Bolivia</option>
                                        <option value="Bosnia and Herzegovina">Bosnia and Herzegovina</option>
                                        <option value="Botswana">Botswana</option>
                                        <option value="Brazil">Brazil</option>
                                        <option value="Brunei">Brunei</option>
                                        <option value="Bulgaria">Bulgaria</option>
                                        <option value="Burkina Faso">Burkina Faso</option>
                                        <option value="Burundi">Burundi</option>
                                        <option value="Cabo Verde">Cabo Verde</option>
                                        <option value="Cambodia">Cambodia</option>
                                        <option value="Cameroon">Cameroon</option>
                                        <option value="Canada">Canada</option>
                                        <option value="Central African Republic">Central African Republic</option>
                                        <option value="Chad">Chad</option>
                                        <option value="Chile">Chile</option>
                                        <option value="China">China</option>
                                        <option value="Colombia">Colombia</option>
                                        <option value="Comoros">Comoros</option>
                                        <option value="Congo">Congo</option>
                                        <option value="Costa Rica">Costa Rica</option>
                                        <option value="Croatia">Croatia</option>
                                        <option value="Cuba">Cuba</option>
                                        <option value="Cyprus">Cyprus</option>
                                        <option value="Czech Republic">Czech Republic</option>
                                        <option value="Denmark">Denmark</option>
                                        <option value="Djibouti">Djibouti</option>
                                        <option value="Dominica">Dominica</option>
                                        <option value="Dominican Republic">Dominican Republic</option>
                                        <option value="Ecuador">Ecuador</option>
                                        <option value="Egypt">Egypt</option>
                                        <option value="El Salvador">El Salvador</option>
                                        <option value="Equatorial Guinea">Equatorial Guinea</option>
                                        <option value="Eritrea">Eritrea</option>
                                        <option value="Estonia">Estonia</option>
                                        <option value="Eswatini">Eswatini</option>
                                        <option value="Ethiopia">Ethiopia</option>
                                        <option value="Fiji">Fiji</option>
                                        <option value="Finland">Finland</option>
                                        <option value="France">France</option>
                                        <option value="Gabon">Gabon</option>
                                        <option value="Gambia">Gambia</option>
                                        <option value="Georgia">Georgia</option>
                                        <option value="Germany">Germany</option>
                                        <option value="Ghana">Ghana</option>
                                        <option value="Greece">Greece</option>
                                        <option value="Grenada">Grenada</option>
                                        <option value="Guatemala">Guatemala</option>
                                        <option value="Guinea">Guinea</option>
                                        <option value="Guinea-Bissau">Guinea-Bissau</option>
                                        <option value="Guyana">Guyana</option>
                                        <option value="Haiti">Haiti</option>
                                        <option value="Honduras">Honduras</option>
                                        <option value="Hungary">Hungary</option>
                                        <option value="Iceland">Iceland</option>
                                        <option value="India">India</option>
                                        <option value="Indonesia">Indonesia</option>
                                        <option value="Iran">Iran</option>
                                        <option value="Iraq">Iraq</option>
                                        <option value="Ireland">Ireland</option>
                                        <option value="Israel">Israel</option>
                                        <option value="Italy">Italy</option>
                                        <option value="Jamaica">Jamaica</option>
                                        <option value="Japan">Japan</option>
                                        <option value="Jordan">Jordan</option>
                                        <option value="Kazakhstan">Kazakhstan</option>
                                        <option value="Kenya">Kenya</option>
                                        <option value="Kiribati">Kiribati</option>
                                        <option value="Korea, North">Korea, North</option>
                                        <option value="Korea, South">Korea, South</option>
                                        <option value="Kuwait">Kuwait</option>
                                        <option value="Kyrgyzstan">Kyrgyzstan</option>
                                        <option value="Laos">Laos</option>
                                        <option value="Latvia">Latvia</option>
                                        <option value="Lebanon">Lebanon</option>
                                        <option value="Lesotho">Lesotho</option>
                                        <option value="Liberia">Liberia</option>
                                        <option value="Libya">Libya</option>
                                        <option value="Liechtenstein">Liechtenstein</option>
                                        <option value="Lithuania">Lithuania</option>
                                        <option value="Luxembourg">Luxembourg</option>
                                        <option value="Madagascar">Madagascar</option>
                                        <option value="Malawi">Malawi</option>
                                        <option value="Malaysia">Malaysia</option>
                                        <option value="Maldives">Maldives</option>
                                        <option value="Mali">Mali</option>
                                        <option value="Malta">Malta</option>
                                        <option value="Marshall Islands">Marshall Islands</option>
                                        <option value="Mauritania">Mauritania</option>
                                        <option value="Mauritius">Mauritius</option>
                                        <option value="Mexico">Mexico</option>
                                        <option value="Micronesia">Micronesia</option>
                                        <option value="Moldova">Moldova</option>
                                        <option value="Monaco">Monaco</option>
                                        <option value="Mongolia">Mongolia</option>
                                        <option value="Montenegro">Montenegro</option>
                                        <option value="Morocco">Morocco</option>
                                        <option value="Mozambique">Mozambique</option>
                                        <option value="Myanmar">Myanmar</option>
                                        <option value="Namibia">Namibia</option>
                                        <option value="Nauru">Nauru</option>
                                        <option value="Nepal">Nepal</option>
                                        <option value="Netherlands">Netherlands</option>
                                        <option value="New Zealand">New Zealand</option>
                                        <option value="Nicaragua">Nicaragua</option>
                                        <option value="Niger">Niger</option>
                                        <option value="Nigeria">Nigeria</option>
                                        <option value="North Macedonia">North Macedonia</option>
                                        <option value="Norway">Norway</option>
                                        <option value="Oman">Oman</option>
                                        <option value="Pakistan">Pakistan</option>
                                        <option value="Palau">Palau</option>
                                        <option value="Panama">Panama</option>
                                        <option value="Papua New Guinea">Papua New Guinea</option>
                                        <option value="Paraguay">Paraguay</option>
                                        <option value="Peru">Peru</option>
                                        <option value="Philippines">Philippines</option>
                                        <option value="Poland">Poland</option>
                                        <option value="Portugal">Portugal</option>
                                        <option value="Puerto Rico">Puerto Rico</option>
                                        <option value="Qatar">Qatar</option>
                                        <option value="Romania">Romania</option>
                                        <option value="Russia">Russia</option>
                                        <option value="Rwanda">Rwanda</option>
                                        <option value="Saint Kitts and Nevis">Saint Kitts and Nevis</option>
                                        <option value="Saint Lucia">Saint Lucia</option>
                                        <option value="Saint Vincent and the Grenadines">Saint Vincent and the Grenadines</option>
                                        <option value="Samoa">Samoa</option>
                                        <option value="San Marino">San Marino</option>
                                        <option value="Sao Tome and Principe">Sao Tome and Principe</option>
                                        <option value="Saudi Arabia">Saudi Arabia</option>
                                        <option value="Senegal">Senegal</option>
                                        <option value="Serbia">Serbia</option>
                                        <option value="Seychelles">Seychelles</option>
                                        <option value="Sierra Leone">Sierra Leone</option>
                                        <option value="Singapore">Singapore</option>
                                        <option value="Slovakia">Slovakia</option>
                                        <option value="Slovenia">Slovenia</option>
                                        <option value="Solomon Islands">Solomon Islands</option>
                                        <option value="Somalia">Somalia</option>
                                        <option value="South Africa">South Africa</option>
                                        <option value="South Korea">South Korea</option>
                                        <option value="South Sudan">South Sudan</option>
                                        <option value="Spain">Spain</option>
                                        <option value="Sri Lanka">Sri Lanka</option>
                                        <option value="Sudan">Sudan</option>
                                        <option value="Suriname">Suriname</option>
                                        <option value="Sweden">Sweden</option>
                                        <option value="Switzerland">Switzerland</option>
                                        <option value="Syria">Syria</option>
                                        <option value="Taiwan">Taiwan</option>
                                        <option value="Tajikistan">Tajikistan</option>
                                        <option value="Tanzania">Tanzania</option>
                                        <option value="Thailand">Thailand</option>
                                        <option value="Togo">Togo</option>
                                        <option value="Tonga">Tonga</option>
                                        <option value="Trinidad and Tobago">Trinidad and Tobago</option>
                                        <option value="Tunisia">Tunisia</option>
                                        <option value="Turkey">Turkey</option>
                                        <option value="Turkmenistan">Turkmenistan</option>
                                        <option value="Tuvalu">Tuvalu</option>
                                        <option value="Uganda">Uganda</option>
                                        <option value="Ukraine">Ukraine</option>
                                        <option value="United Arab Emirates">United Arab Emirates</option>
                                        <option value="United Kingdom">United Kingdom</option>
                                        <option value="United States">United States</option>
                                        <option value="Uruguay">Uruguay</option>
                                        <option value="Uzbekistan">Uzbekistan</option>
                                        <option value="Vanuatu">Vanuatu</option>
                                        <option value="Vatican City">Vatican City</option>
                                        <option value="Venezuela">Venezuela</option>
                                        <option value="Vietnam">Vietnam</option>
                                        <option value="Yemen">Yemen</option>
                                        <option value="Zambia">Zambia</option>
                                        <option value="Zimbabwe">Zimbabwe</option>
                                                            
                                
                                </select>
                            </div>
                            <textarea name="message" class="form-input form-text-area m-2" placeholder="Your Message" required></textarea>
                           
                            <button type="submit" class="form-btn">
                                Consultation <span>→</span>
                            </button>
                         


                        </form>
                    </div>
                
                    <div style="width: 50%"><iframe width="100%" height="600" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" src="https://maps.google.com/maps?width=100%25&amp;height=600&amp;hl=en&amp;q=3050,%20Manhattan,%20Kansas%2066506,%20USA+(Onalo%20media)&amp;t=&amp;z=14&amp;ie=UTF8&amp;iwloc=B&amp;output=embed"><a href="https://www.mapsdirections.info/calcular-la-población-en-un-mapa">Mapa de población</a></iframe></div>
                </div>
                </div>
                </div>
            </div>  
        </div>


           
            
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
            
                    // Remove 'active' class from all buttons
                    document.querySelectorAll('.pricing-button').forEach(function (btn) {
                        btn.classList.remove('active');
                    });
            
                    // Add 'active' class to the clicked button
                    const activeBtn = document.querySelector(`.pricing-button[data-category="${category}"]`);
                    activeBtn.classList.add('active');
                }
            
                // Initial state: Show all cards by default
                filterCards('digital');
            </script>
            

<script>
    // Get all the close buttons
    const closeButtons = document.querySelectorAll('.close-btn');

    // Add click event listener to each close button
    closeButtons.forEach(button => {
        button.addEventListener('click', function() {
            // Get the parent alert div
            const alertDiv = button.parentElement;
            
            // Fade out the alert and then remove it
            alertDiv.style.opacity = '0';
            
            // Wait for the fade-out effect to finish before removing
            setTimeout(() => {
                alertDiv.remove();
            }, 2000); // Match this with the transition time
        });
    });
</script>

{{-- <script>
document.addEventListener("DOMContentLoaded", function () {
    let readMoreButtons = document.querySelectorAll(".btn-sm");
    let modal = document.getElementById("full-blog-modal");
    let closeModal = document.getElementById("close-btn");

    readMoreButtons.forEach(button => {
        button.addEventListener("click", function (event) {
            event.preventDefault();
            let blogId = this.getAttribute("data-id");

            fetch(`/get-blog/${blogId}`)
                .then(response => response.json())
                .then(data => {
                    document.getElementById("modal-title").textContent = data.title;
                    document.getElementById("modal-author").textContent = "By: " + data.author;
                    document.getElementById("modal-date").textContent = "Published on: " + data.published_at;
                    document.getElementById("modal-description").textContent = data.description;

                    modal.style.display = "block";
                })
                .catch(error => console.log("Error fetching blog:", error));
        });
    });

    closeModal.addEventListener("click", function () {
        modal.style.display = "none";
    });

    window.addEventListener("click", function (event) {
        if (event.target === modal) {
            modal.style.display = "none";
        }
    });
});
</script> --}}


</body>
</html>