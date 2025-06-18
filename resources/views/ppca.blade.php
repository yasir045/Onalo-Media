<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pay Per Click Advertising</title>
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
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  </head>
<body>
    @include('include.header')
        <div class="banner">
    <img src="../images/onalo all banner-20.jpg" alt="">
</div>

    <section class="seo-services-section">
    <div class="container">
        <!-- Header Section -->
        <div class="section-header">
            <div class="tag-line" data-aos="fade-up">START PPC & BOOST YOUR VISIBILITY</div>
            <h2 class="section-title" data-aos="fade-up" data-aos-delay="100">
                Reasons Why Pay-Per-Click Advertising<br>
                Can Drive Instant Traffic and Sales
            </h2>
            <p class="section-description" data-aos="fade-up" data-aos-delay="200">
                With PPC advertising, your business can appear at the top of search results instantly. It’s a cost-effective way to drive targeted traffic, increase conversions, and achieve measurable marketing results with every click.
            </p>
        </div>

        <!-- Benefits Section -->
        <div class="benefits-section" data-aos="fade-up" data-aos-delay="300">
            <div class="benefits-container">
                <div class="benefit-item active" data-benefit="1">
                    <div class="benefit-icon">
                        <i class="fas fa-bullseye"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit1.png" alt="Targeted Campaigns">
                    </div>
                    <h4>Highly Targeted<br>Campaigns</h4>
                </div>
                <div class="benefit-item" data-benefit="2">
                    <div class="benefit-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit2.png" alt="Immediate Results">
                    </div>
                    <h4>Immediate<br>Results</h4>
                </div>
                <div class="benefit-item" data-benefit="3">
                    <div class="benefit-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit3.png" alt="Mobile Reach">
                    </div>
                    <h4>Massive Mobile<br>Reach</h4>
                </div>
                <div class="benefit-item" data-benefit="4">
                    <div class="benefit-icon">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit4.png" alt="ROI Focused">
                    </div>
                    <h4>ROI<br>Focused</h4>
                </div>
                <div class="benefit-item" data-benefit="5">
                    <div class="benefit-icon">
                        <i class="fas fa-chart-pie"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit5.png" alt="Performance Tracking">
                    </div>
                    <h4>Performance<br>Tracking</h4>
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
            <div class="benefit-detail active" data-detail="1">
                <div class="detail-content">
                    <h3>Highly Targeted Campaigns</h3>
                    <p>PPC lets you target customers by location, device, keyword, and more. You only pay when someone clicks your ad, ensuring every penny reaches the right audience.</p>
                    <ul>
                        <li>Location and device-based targeting</li>
                        <li>Focus on specific demographics</li>
                        <li>Show ads at optimal times</li>
                        <li>Keyword-driven traffic</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit1.png" alt="Targeted Campaigns">
                </div>
            </div>
            <div class="benefit-detail" data-detail="2">
                <div class="detail-content">
                    <h3>Immediate Results</h3>
                    <p>Unlike organic strategies, PPC delivers instant visibility and traffic. Launch a campaign today and start seeing visitors and conversions immediately.</p>
                    <ul>
                        <li>Ads appear instantly on top results</li>
                        <li>Faster campaign testing and optimization</li>
                        <li>Quickly scale your business reach</li>
                        <li>Outrank competitors in hours</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit2.png" alt="Immediate Results">
                </div>
            </div>
            <div class="benefit-detail" data-detail="3">
                <div class="detail-content">
                    <h3>Massive Mobile Reach</h3>
                    <p>PPC ads are optimized for mobile, ensuring you reach users wherever they are. Take advantage of the mobile-first market with geo-targeted campaigns.</p>
                    <ul>
                        <li>Optimized for all screen sizes</li>
                        <li>Capture location-based searches</li>
                        <li>Reach users via mobile apps and websites</li>
                        <li>Engage on-the-go customers</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit3.png" alt="Mobile Reach">
                </div>
            </div>
            <div class="benefit-detail" data-detail="4">
                <div class="detail-content">
                    <h3>ROI Focused</h3>
                    <p>PPC is highly measurable, meaning you can track ROI in real-time and adjust your strategy for maximum return on every ad dollar spent.</p>
                    <ul>
                        <li>Set custom budgets and bids</li>
                        <li>Real-time performance monitoring</li>
                        <li>Optimize based on conversion data</li>
                        <li>Reduce wasted spend</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit4.png" alt="ROI Focused">
                </div>
            </div>
            <div class="benefit-detail" data-detail="5">
                <div class="detail-content">
                    <h3>Performance Tracking</h3>
                    <p>PPC platforms provide deep insights into ad performance, enabling data-driven decisions and continual campaign improvement.</p>
                    <ul>
                        <li>Detailed metrics and dashboards</li>
                        <li>Track clicks, impressions, and conversions</li>
                        <li>Identify top-performing ads</li>
                        <li>Use A/B testing to refine strategy</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit5.png" alt="Performance Tracking">
                </div>
            </div>
        </div>

        <!-- Content Section -->
        <div class="content-section">
            <div class="content-image" data-aos="fade-right">
                <img src="images/seo1.png" alt="PPC Dashboard" class="dashboard-image">
            </div>
            <div class="content-text" data-aos="fade-left">
                <h3>Boost Your Sales Instantly with PPC. Manage Your Ads with Confidence</h3>
                <p>PPC advertising gives you complete control over your budget, audience, and results. It’s the fastest way to gain traffic, test offers, and generate leads in real-time.</p>
                <p>Whether you're promoting a product, service, or offer, PPC ensures your brand is seen by those who matter most — your ideal customers.</p>
                <a href="{{ url('/contact') }}" class="cta-button1">Contact Us Today</a>
            </div>
        </div>
    </div>
</section>

<section class="services-section">
    <div class="container">
        <div class="services-header">
            <div class="services-label">WHAT WE DO BEST</div>
            <h2 class="services-title">Pay Per Click (PPC) Advertising</h2>
            <p class="services-description">
                We help you reach the right audience at the right time through highly targeted ad campaigns that drive traffic, leads, and conversions.
            </p>
        </div>

        <div class="services-grid">
            <!-- Service Card 1: Google Ads -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Google Ads Management</h3>
                    <p class="service-card-description">
                        Run smart and effective search ads, display ads, and YouTube campaigns that bring real results and measurable ROI.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/googlead.jpg') }}" alt="Google Ads" class="service-image">
                </div>
            </div>

            <!-- Service Card 2: Social Media Ads -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/sma.jpg') }}" alt="Social Media Ads" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Social Media Ads</h3>
                    <p class="service-card-description">
                        We create and manage paid campaigns on Facebook, Instagram, and LinkedIn to increase brand visibility and engagement.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
            </div>

            <!-- Service Card 3: Landing Page Optimization -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Landing Page Optimization</h3>
                    <p class="service-card-description">
                        Increase conversions by creating fast, clear, and compelling landing pages that turn clicks into customers.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/29.png') }}" alt="Landing Page Optimization" class="service-image">
                </div>
            </div>

            <!-- Service Card 4: Performance Tracking -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/ptr.png') }}" alt="Performance Tracking" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Performance Tracking & Reporting</h3>
                    <p class="service-card-description">
                        We monitor every click and conversion, providing detailed reports to keep your budget optimized and results transparent.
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
                    Our pay-per-click advertising process is designed to drive instant traffic, generate leads, and maximize ROI with strategic targeting and continuous optimization.
                </p>
            </div>
        </div>

        <div class="divider"></div>

        <div class="content-section1">
            <div class="navigation-menu">
                <ul class="process-steps">
                    <li class="step-item" data-step="1"><a href="#strategy" class="step-link" id="strategy-link">Campaign Planning</a></li>
                    <li class="step-item" data-step="2"><a href="#messaging" class="step-link" id="messaging-link">Ad Creation</a></li>
                    <li class="step-item" data-step="3"><a href="#account" class="step-link" id="account-link">Targeting Setup</a></li>
                    <li class="step-item" data-step="4"><a href="#audience" class="step-link" id="audience-link">Budget & Bidding</a></li>
                    <li class="step-item" data-step="5"><a href="#testing" class="step-link" id="testing-link">Optimization & Reporting</a></li>
                </ul>
            </div>

            <div class="step-content-container">
                <!-- Step 1 -->
                <div class="step-content" id="strategy">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-19.png') }}" alt="Campaign Planning">
                    </div>
                    <div class="step-details">
                        <div class="step-number">01/</div>
                        <h2 class="step-title">Campaign Planning</h2>
                        <div class="step-subtitle">Setting Clear Objectives</div>
                        <p class="step-description">
                            We start with goal alignment, whether it's traffic, leads, or sales. We select the right platforms (Google, Meta, LinkedIn, etc.) and define KPIs.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Goal-Driven Strategy</li>
                            <li><span class="check-icon"></span> Audience Persona Mapping</li>
                            <li><span class="check-icon"></span> Channel Selection</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 2 -->
                <div class="step-content" id="messaging">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-20.png') }}" alt="Ad Creation">
                    </div>
                    <div class="step-details">
                        <div class="step-number">02/</div>
                        <h2 class="step-title">Ad Creation</h2>
                        <div class="step-subtitle">Crafting Compelling Ads</div>
                        <p class="step-description">
                            We create high-converting text, image, and video ads tailored to platform requirements and user intent to maximize click-through rates.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Creative Ad Copywriting</li>
                            <li><span class="check-icon"></span> Visual Design & Thumbnails</li>
                            <li><span class="check-icon"></span> CTA Optimization</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 3 -->
                <div class="step-content" id="account">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-21.png') }}" alt="Targeting Setup">
                    </div>
                    <div class="step-details">
                        <div class="step-number">03/</div>
                        <h2 class="step-title">Targeting Setup</h2>
                        <div class="step-subtitle">Reaching Ideal Customers</div>
                        <p class="step-description">
                            Using behavioral, demographic, and geographic data, we set up smart audience targeting to make sure your ad is seen by the right people.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Geo & Device Targeting</li>
                            <li><span class="check-icon"></span> Retargeting Campaigns</li>
                            <li><span class="check-icon"></span> Custom Audience Segments</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 4 -->
                <div class="step-content" id="audience">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-23.png') }}" alt="Budget & Bidding">
                    </div>
                    <div class="step-details">
                        <div class="step-number">04/</div>
                        <h2 class="step-title">Budget & Bidding</h2>
                        <div class="step-subtitle">Maximizing Every Click</div>
                        <p class="step-description">
                            We allocate your ad budget smartly and apply manual or automated bidding strategies to get the best possible returns from each campaign.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> ROI-Focused Budgeting</li>
                            <li><span class="check-icon"></span> Smart Bidding Techniques</li>
                            <li><span class="check-icon"></span> Daily & Monthly Caps</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 5 -->
                <div class="step-content" id="testing">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-24.png') }}" alt="Optimization">
                    </div>
                    <div class="step-details">
                        <div class="step-number">05/</div>
                        <h2 class="step-title">Optimization & Reporting</h2>
                        <div class="step-subtitle">Improving Performance Daily</div>
                        <p class="step-description">
                            We track key metrics like CPC, CTR, and conversions, then refine your campaigns weekly based on real-time performance data.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> A/B Testing Variants</li>
                            <li><span class="check-icon"></span> Real-Time Analytics</li>
                            <li><span class="check-icon"></span> Transparent Monthly Reports</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>


@include('include.footer')
    <script src="https://unpkg.com/aos@next/dist/aos.js"></script>
    <script src="js/cardpages.js"></script>

   
   



  
</body>
</html>