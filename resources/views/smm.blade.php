<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Social Media Marketing</title>
<link rel="icon" href="{{ asset('images/Logo3.PNG') }}" type="image/png">

    <!-- Styles -->
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    <link rel="stylesheet" href="{{ asset('css/cardpages.css') }}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">

    <!-- Scripts -->
    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
       


</head>
@include('include.header')
<body>
  
            <div class="banner">
    <img src="../images/onalo all banner-18.jpg" alt="">
</div>

            <!-- Services -->

{{--  
<section class="why-choose-us-section">
    <div class="container">
        <!-- Why Choose Us Cards -->
        <div class="features-container">
            <div class="feature-card main-feature">
                <h3>Why Choose Us</h3>
                <p>We help businesses grow online through engaging content, influencer outreach, and targeted advertising.</p>
            </div>
            
            <div class="feature-card time-feature">
                <div class="feature-icon">
                    <i class="time-icon"></i>
                </div>
                <h4>Save Your Time</h4>
                <p>We manage your social platforms so you can focus on your business</p>
            </div>
            
            <div class="feature-card price-feature">
                <div class="feature-icon">
                    <i class="price-icon"></i>
                </div>
                <h4>Affordable<br>Price For You</h4>
                <p>Get professional social media management at a price that fits your budget</p>
            </div>
            
            <div class="feature-card strategy-feature">
                <div class="feature-icon">
                    <i class="strategy-icon"></i>
                </div>
                <h4>Best Strategy</h4>
                <p>Maximize engagement with expert strategies at affordable rates.</p>
            </div>
        </div>
        
        <!-- Experience Section -->
        
</section>
 --}}

<section class="social-media-marketing-section">
    <div class="container">
        <!-- Header Section -->
        <div class="section-header">
            <div class="tag-line" data-aos="fade-up">ENGAGE & GROW YOUR AUDIENCE</div>
            <h2 class="section-title" data-aos="fade-up" data-aos-delay="100">
                Why Social Media Marketing Is Essential<br>
                for Building a Strong Brand Presence
            </h2>
            <p class="section-description" data-aos="fade-up" data-aos-delay="200">
                In the ever-evolving digital world, social media is where conversations begin and brands are built. It offers a powerful way to connect, influence, and convert your audience in real time.
            </p>
        </div>

        <!-- Benefits Section -->
        <div class="benefits-section" data-aos="fade-up" data-aos-delay="300">
            <div class="benefits-container">
                <!-- Benefit 1 -->
                <div class="benefit-item active" data-benefit="1">
                    <div class="benefit-icon"><i class="fas fa-bullhorn"></i></div>
                    <div class="benefit-image">
                        <img src="images/benefit1.png" alt="Direct Audience Engagement">
                    </div>
                    <h4>Direct Audience<br>Engagement</h4>
                </div>

                <!-- Benefit 2 -->
                <div class="benefit-item" data-benefit="2">
                    <div class="benefit-icon"><i class="fas fa-chart-line"></i></div>
                    <div class="benefit-image">
                        <img src="images/benefit2.png" alt="Increased Brand Awareness">
                    </div>
                    <h4>Increased Brand<br>Awareness</h4>
                </div>

                <!-- Benefit 3 -->
                <div class="benefit-item" data-benefit="3">
                    <div class="benefit-icon"><i class="fas fa-users"></i></div>
                    <div class="benefit-image">
                        <img src="images/benefit3.png" alt="Audience Targeting">
                    </div>
                    <h4>Advanced Audience<br>Targeting</h4>
                </div>

                <!-- Benefit 4 -->
                <div class="benefit-item" data-benefit="4">
                    <div class="benefit-icon"><i class="fas fa-hand-holding-usd"></i></div>
                    <div class="benefit-image">
                        <img src="images/benefit4.png" alt="Cost-Effective Campaigns">
                    </div>
                    <h4>Cost-Effective<br>Campaigns</h4>
                </div>

                <!-- Benefit 5 -->
                <div class="benefit-item" data-benefit="5">
                    <div class="benefit-icon"><i class="fas fa-star"></i></div>
                    <div class="benefit-image">
                        <img src="images/benefit5.png" alt="Brand Loyalty">
                    </div>
                    <h4>Build Customer<br>Loyalty</h4>
                </div>
            </div>

            <div class="benefits-indicator">
                <div class="indicator active" data-index="0"></div>
                <div class="indicator" data-index="1"></div>
                <div class="indicator" data-index="2"></div>
                <div class="indicator" data-index="3"></div>
                <div class="indicator" data-index="4"></div>
            </div>
        </div>

        <!-- Benefit Details Section -->
        <div class="benefit-details-section">
            <!-- Benefit Detail 1 -->
            <div class="benefit-detail active" data-detail="1">
                <div class="detail-content">
                    <h3>Direct Audience Engagement</h3>
                    <p>Social media allows brands to interact with users directly, build trust, and create meaningful relationships through comments, messages, and real-time responses.</p>
                    <ul>
                        <li>Two-way conversations with followers</li>
                        <li>Instant feedback from your audience</li>
                        <li>Build community and loyalty</li>
                        <li>Respond to trends and queries quickly</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit1.png" alt="Direct Audience Engagement">
                </div>
            </div>

            <!-- Benefit Detail 2 -->
            <div class="benefit-detail" data-detail="2">
                <div class="detail-content">
                    <h3>Increased Brand Awareness</h3>
                    <p>By being present on platforms like Facebook, Instagram, and LinkedIn, you increase your visibility and brand recall every time a user scrolls through their feed.</p>
                    <ul>
                        <li>Wider brand exposure across demographics</li>
                        <li>Share content that tells your story</li>
                        <li>Go viral with the right strategy</li>
                        <li>Use visuals to reinforce your message</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit2.png" alt="Increased Brand Awareness">
                </div>
            </div>

            <!-- Benefit Detail 3 -->
            <div class="benefit-detail" data-detail="3">
                <div class="detail-content">
                    <h3>Advanced Audience Targeting</h3>
                    <p>Social platforms offer precise targeting options based on interests, behaviors, location, and more—ensuring your ads reach the right people.</p>
                    <ul>
                        <li>Target based on age, interests, and more</li>
                        <li>Retarget website visitors and leads</li>
                        <li>Create lookalike audiences</li>
                        <li>Boost ROI with data-driven ads</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit3.png" alt="Audience Targeting">
                </div>
            </div>

            <!-- Benefit Detail 4 -->
            <div class="benefit-detail" data-detail="4">
                <div class="detail-content">
                    <h3>Cost-Effective Campaigns</h3>
                    <p>Compared to traditional media, social media ads offer lower costs and higher flexibility—letting you start small and scale based on performance.</p>
                    <ul>
                        <li>Low-budget campaigns with high impact</li>
                        <li>Track spending and performance live</li>
                        <li>Adjust strategy in real time</li>
                        <li>Test different creatives easily</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit4.png" alt="Cost-Effective Campaigns">
                </div>
            </div>

            <!-- Benefit Detail 5 -->
            <div class="benefit-detail" data-detail="5">
                <div class="detail-content">
                    <h3>Build Customer Loyalty</h3>
                    <p>Posting valuable content consistently builds trust and encourages repeat engagement. Loyal customers also become brand advocates by sharing and recommending you.</p>
                    <ul>
                        <li>Create a community of loyal followers</li>
                        <li>Respond to reviews and comments</li>
                        <li>Run giveaways and interactive posts</li>
                        <li>Strengthen emotional connection</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit5.png" alt="Brand Loyalty">
                </div>
            </div>
        </div>

        <!-- Content Section -->
        <div class="content-section">
            <div class="content-image" data-aos="fade-right">
                <img src="images/seo1.png" alt="Social Media Dashboard" class="dashboard-image">
            </div>

            <div class="content-text" data-aos="fade-left">
                <h3>Level Up Your Brand With Strategic Social Media Marketing</h3>

                <p>We help businesses build stronger relationships with their audience by curating engaging content, running effective ad campaigns, and managing community interactions across all platforms.</p>

                <p>Partner with us to transform your social presence into a powerful lead and revenue-generating machine.</p>

                <a href="{{ url('/contact') }}" class="cta-button1">CONTACT US TODAY</a>
            </div>
        </div>
    </div>
</section>


<section class="services-section">
    <div class="container">
        <div class="services-header">
            <div class="services-label">WHAT WE DO BEST</div>
            <h2 class="services-title">Social Media Marketing Services</h2>
            <p class="services-description">
                We help brands grow and connect with their audience through smart strategies, engaging content, and impactful ad campaigns on all major platforms.
            </p>
        </div>

        <div class="services-grid">
            <!-- Service Card 1: Social Media Strategy -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Social Media Strategy</h3>
                    <p class="service-card-description">
                        We develop tailored social strategies that align with your brand, audience, and business goals for long-term success.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/sms.avif') }}" alt="Social Media Strategy" class="service-image">
                </div>
            </div>

            <!-- Service Card 2: Campaign Management -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/sms.jpg') }}" alt="Campaign Management" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Campaign Management</h3>
                    <p class="service-card-description">
                        From content calendars to analytics, we handle your campaigns end-to-end for better engagement and ROI.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
            </div>

            <!-- Service Card 3: Paid Advertising -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Paid Advertising</h3>
                    <p class="service-card-description">
                        Maximize reach with Facebook, Instagram, and YouTube ads—optimized to drive traffic, leads, and conversions.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/paidad.jpg') }}" alt="Paid Advertising" class="service-image">
                </div>
            </div>

            <!-- Service Card 4: Content Creation -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/ccp.avif') }}" alt="Content Creation" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Creative Content Production</h3>
                    <p class="service-card-description">
                        We create eye-catching visuals, videos, and stories that get people talking and sharing your brand.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
            </div>
        </div>

        <div class="view-all-container">
            <a href="{{ url('/services') }}" class="view-all-button">
                <span class="view-all-dot"></span>
                VIEW ALL SERVICES
            </a>
        </div>
    </div>
</section>


<section class="how-we-work-section">
    <div class="container">
        <div class="header-section justify-content-center">
            <div class="header-content text-center">
                <h1 class="section-title">How We Work</h1>
                <p class="section-subtitle">
                    Our social media marketing strategy blends creativity, data, and influencer collaborations to grow your brand across platforms.
                </p>
            </div>
        </div>

        <div class="divider"></div>

        <div class="content-section1">
            <div class="navigation-menu">
                <ul class="process-steps">
                    <li class="step-item" data-step="1"><a href="#strategy" class="step-link" id="strategy-link">Strategy Development</a></li>
                    <li class="step-item" data-step="2"><a href="#messaging" class="step-link" id="messaging-link">Messaging Alignment</a></li>
                    <li class="step-item" data-step="3"><a href="#account" class="step-link" id="account-link">Account Structure</a></li>
                    <li class="step-item" data-step="4"><a href="#audience" class="step-link" id="audience-link">Audience Targeting</a></li>
                    <li class="step-item" data-step="5"><a href="#testing" class="step-link" id="testing-link">Testing & Optimization</a></li>
                </ul>
            </div>

            <div class="step-content-container">
                <!-- Step 1 -->
                <div class="step-content" id="strategy">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-19.png') }}" alt="Strategy Development">
                    </div>
                    <div class="step-details">
                        <div class="step-number">01/</div>
                        <h2 class="step-title">Strategy Development</h2>
                        <div class="step-subtitle">Crafting Your Roadmap</div>
                        <p class="step-description">
                            We start by defining your brand’s goals and setting measurable KPIs. Our tailored roadmap outlines content themes, platform focus, and campaign milestones.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Clear Goal Setting</li>
                            <li><span class="check-icon"></span> Deep Audience Research</li>
                            <li><span class="check-icon"></span> Platform & Content Strategy</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 2 -->
                <div class="step-content" id="messaging">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-20.png') }}" alt="Messaging Alignment">
                    </div>
                    <div class="step-details">
                        <div class="step-number">02/</div>
                        <h2 class="step-title">Messaging Alignment</h2>
                        <div class="step-subtitle">Telling Your Story</div>
                        <p class="step-description">
                            We align social messaging with your brand’s voice, ensuring consistency across platforms. Every piece of content supports your mission and resonates with your audience.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Consistent Storytelling</li>
                            <li><span class="check-icon"></span> Audience-Centric Messaging</li>
                            <li><span class="check-icon"></span> Platform-Specific Content</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 3 -->
                <div class="step-content" id="account">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-21.png') }}" alt="Account Structure">
                    </div>
                    <div class="step-details">
                        <div class="step-number">03/</div>
                        <h2 class="step-title">Account Structure</h2>
                        <div class="step-subtitle">Optimized for Performance</div>
                        <p class="step-description">
                            We organize your accounts to capture attention at each stage of the buyer journey. From brand awareness to conversion, every campaign has a purpose.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Professional Profile Setup</li>
                            <li><span class="check-icon"></span> Segmenting by Intent</li>
                            <li><span class="check-icon"></span> Strategic Content Calendar</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 4 -->
                <div class="step-content" id="audience">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-23.png') }}" alt="Audience Targeting">
                    </div>
                    <div class="step-details">
                        <div class="step-number">04/</div>
                        <h2 class="step-title">Audience Targeting</h2>
                        <div class="step-subtitle">Reaching the Right People</div>
                        <p class="step-description">
                            Using data and insights, we precisely target audiences based on behavior, demographics, and interests — ensuring your message reaches those who matter most.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Advanced Targeting Techniques</li>
                            <li><span class="check-icon"></span> Custom Audience Segments</li>
                            <li><span class="check-icon"></span> Retargeting Strategy</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 5 -->
                <div class="step-content" id="testing">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-24.png') }}" alt="Testing">
                    </div>
                    <div class="step-details">
                        <div class="step-number">05/</div>
                        <h2 class="step-title">Testing & Optimization</h2>
                        <div class="step-subtitle">Maximizing Results</div>
                        <p class="step-description">
                            We continuously test ad creatives, formats, and targeting strategies to find the best-performing combinations. Data fuels every optimization decision.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> A/B Testing Campaigns</li>
                            <li><span class="check-icon"></span> Performance Analytics</li>
                            <li><span class="check-icon"></span> Dynamic Adjustments</li>
                        </ul>
                    </div>
                </div>

            </div>
        </div>
    </div>
</section>





    {{-- <section class="social-media-section">
        <div class="container">
            <div class="content-wrapper">
                <!-- Left Side - Image with Floating Elements -->
                <div class="image-section">
                    <div class="main-image-container">
                        <div class="background-circle"></div>
                        <img src="images/seo.png" alt="Social Media Expert" class="main-image">
                        
                        <!-- Floating Statistics -->
                        <div class="floating-stat stat-1" data-animation="float-1">
                            <div class="stat-icon">
                                <i class="fas fa-chart-line"></i>
                            </div>
                            <div class="stat-content">
                                <span class="stat-number">120%</span>
                                <span class="stat-label">Engagement</span>
                            </div>
                        </div>
                        
                        <div class="floating-stat stat-2" data-animation="float-2">
                            <div class="stat-content">
                                <span class="stat-number">85%</span>
                                <span class="stat-label">Sales Growth</span>
                            </div>
                        </div>
                        
                        <div class="floating-chart" data-animation="float-3">
                            <div class="chart-container">
                                <canvas id="trendChart" width="80" height="40"></canvas>
                            </div>
                            <span class="chart-label">Growth</span>
                        </div>
                    </div>
                </div>
                
                <!-- Right Side - Content -->
                <div class="content-section">
                    <div class="badge">ABOUT SOCIALLY</div>
                    
                    <h2 class="main-heading">
                        15 Years Of Experiences In<br>
                        <span class="highlight">Search Engine Optimization</span>
                    </h2>
                    
                    <p class="description">
                        Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua
                    </p>
                    
                    <div class="features-list">
                        <div class="feature-item" data-aos="fade-left" data-aos-delay="100">
                            <div class="feature-icon">
                                <i class="fas fa-search"></i>
                            </div>
                            <div class="feature-content">
                                <h4>Optimization Engine Rank</h4>
                                <p>Lorem ipsum dolor sit amet consectetur adipiscing elit</p>
                            </div>
                        </div>
                        
                        <div class="feature-item" data-aos="fade-left" data-aos-delay="200">
                            <div class="feature-icon">
                                <i class="fas fa-users"></i>
                            </div>
                            <div class="feature-content">
                                <h4>Listen & Engage With Followers</h4>
                                <p>Lorem ipsum dolor sit amet consectetur adipiscing elit</p>
                            </div>
                        </div>
                        
                        <div class="feature-item" data-aos="fade-left" data-aos-delay="300">
                            <div class="feature-icon">
                                <i class="fas fa-star"></i>
                            </div>
                            <div class="feature-content">
                                <h4>Higher Customer Satisfaction</h4>
                                <p>Lorem ipsum dolor sit amet consectetur adipiscing elit</p>
                            </div>
                        </div>
                        
                        <div class="feature-item" data-aos="fade-left" data-aos-delay="400">
                            <div class="feature-icon">
                                <i class="fas fa-chart-bar"></i>
                            </div>
                            <div class="feature-content">
                                <h4>Advanced Analytics & Reporting</h4>
                                <p>Lorem ipsum dolor sit amet consectetur adipiscing elit</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section> --}}

    <script src="https://unpkg.com/aos@next/dist/aos.js"></script>
    <script src="js/cardpages.js"></script>

    
    
@include('include.footer')
</body>
</html>