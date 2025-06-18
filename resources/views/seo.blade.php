<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Engine Optimization</title>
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
    <img src="../images/onalo all banner-19.jpg" alt="">
</div>

    <section class="seo-services-section">
        <div class="container">
            <!-- Header Section -->
            <div class="section-header">
                <div class="tag-line" data-aos="fade-up">GET STARTED & IMPROVE YOUR SEO</div>
                <h2 class="section-title" data-aos="fade-up" data-aos-delay="100">
                    Reasons Why SEO Services Can Help You<br>
                    Attract New Customers
                </h2>
                <p class="section-description" data-aos="fade-up" data-aos-delay="200">
                    Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, there live the blind texts. Separated they live in Bookmarks grove right at the coast of the Semantics, a large language ocean. A small river named Duden flows.
                </p>
            </div>
            
            <!-- Benefits Section -->
            <div class="benefits-section" data-aos="fade-up" data-aos-delay="300">
                <div class="benefits-container">
                    <!-- Benefit 1 -->
                    <div class="benefit-item active" data-benefit="1">
                        <div class="benefit-icon">
                            <i class="fas fa-bullseye"></i>
                        </div>
                        <div class="benefit-image">
                            <img src="images/benefit1.png" alt="Highly Targeted Market">
                        </div>
                        <h4>Highly Targeted<br>Market</h4>
                    </div>
                    
                    <!-- Benefit 2 -->
                    <div class="benefit-item" data-benefit="2">
                        <div class="benefit-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <div class="benefit-image">
                            <img src="images/benefit2.png" alt="Highest Conversion Levels">
                        </div>
                        <h4>Highest<br>Conversion Levels</h4>
                    </div>
                    
                    <!-- Benefit 3 -->
                    <div class="benefit-item" data-benefit="3">
                        <div class="benefit-icon">
                            <i class="fas fa-mobile-alt"></i>
                        </div>
                        <div class="benefit-image">
                            <img src="images/benefit3.png" alt="Growing Mobile Internet">
                        </div>
                        <h4>Growing Mobile<br>Internet</h4>
                    </div>
                    
                    <!-- Benefit 4 -->
                    <div class="benefit-item" data-benefit="4">
                        <div class="benefit-icon">
                            <i class="fas fa-dollar-sign"></i>
                        </div>
                        <div class="benefit-image">
                            <img src="images/benefit4.png" alt="Great Return On Investment">
                        </div>
                        <h4>Great Return On<br>Investment</h4>
                    </div>
                    
                    <!-- Benefit 5 -->
                    <div class="benefit-item" data-benefit="5">
                        <div class="benefit-icon">
                            <i class="fas fa-chart-pie"></i>
                        </div>
                        <div class="benefit-image">
                            <img src="images/benefit5.png" alt="Great Return On Investment">
                        </div>
                        <h4>Great Return On<br>Investment</h4>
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
                        <h3>Highly Targeted Market</h3>
                        <p>SEO helps you target customers in your specific geographic area who are actively searching for your products or services. This means you're reaching people who are more likely to convert into paying customers.</p>
                        <ul>
                            <li>Target customers within your service area</li>
                            <li>Appear in local map pack results</li>
                            <li>Optimize for "near me" searches</li>
                            <li>Capture customers with high purchase intent</li>
                        </ul>
                    </div>
                    <div class="detail-image">
                        <img src="images/benefit1.png" alt="Highly Targeted Market">
                    </div>
                </div>
                
                <!-- Benefit Detail 2 -->
                <div class="benefit-detail" data-detail="2">
                    <div class="detail-content">
                        <h3>Highest Conversion Levels</h3>
                        <p>Local searches lead to higher conversion rates because they often come from customers who are ready to make a purchase. Studies show that 76% of people who search for something nearby on their smartphone visit a related business within a day.</p>
                        <ul>
                            <li>Higher click-through rates on local listings</li>
                            <li>More in-store visits from online searches</li>
                            <li>Better qualified leads with purchase intent</li>
                            <li>Increased phone calls and direction requests</li>
                        </ul>
                    </div>
                    <div class="detail-image">
                        <img src="images/benefit2.png" alt="Highest Conversion Levels">
                    </div>
                </div>
                
                <!-- Benefit Detail 3 -->
                <div class="benefit-detail" data-detail="3">
                    <div class="detail-content">
                        <h3>Growing Mobile Internet</h3>
                        <p>With the increasing use of smartphones, more people are searching for local businesses on the go. Mobile searches with "near me" have grown by over 500% in recent years, making local SEO more important than ever.</p>
                        <ul>
                            <li>Optimize for mobile-first indexing</li>
                            <li>Capture voice search queries</li>
                            <li>Benefit from location-based searches</li>
                            <li>Reach customers when they're ready to buy</li>
                        </ul>
                    </div>
                    <div class="detail-image">
                        <img src="images/benefit3.png" alt="Growing Mobile Internet">
                    </div>
                </div>
                
                <!-- Benefit Detail 4 -->
                <div class="benefit-detail" data-detail="4">
                    <div class="detail-content">
                        <h3>Great Return On Investment</h3>
                        <p>Local SEO typically offers a higher ROI compared to traditional advertising methods. By targeting customers who are actively searching for your products or services, you're spending your marketing budget more efficiently.</p>
                        <ul>
                            <li>Lower cost per acquisition</li>
                            <li>Measurable results and analytics</li>
                            <li>Long-term benefits that compound over time</li>
                            <li>Targeted spending on interested customers</li>
                        </ul>
                    </div>
                    <div class="detail-image">
                        <img src="images/benefit4.png" alt="Great Return On Investment">
                    </div>
                </div>
                
                <!-- Benefit Detail 5 -->
                <div class="benefit-detail" data-detail="5">
                    <div class="detail-content">
                        <h3>Improved Brand Visibility</h3>
                        <p>Local SEO helps increase your brand's visibility in your community. When your business appears in local search results, Google Maps, and business directories, it builds trust and recognition among potential customers.</p>
                        <ul>
                            <li>Enhanced Google Business Profile</li>
                            <li>Consistent NAP (Name, Address, Phone) across the web</li>
                            <li>Improved local citations and backlinks</li>
                            <li>Better reputation management through reviews</li>
                        </ul>
                    </div>
                    <div class="detail-image">
                        <img src="images/benefit5.png" alt="Improved Brand Visibility">
                    </div>
                </div>
            </div>
            
            <!-- Content Section -->
            <div class="content-section">
                <div class="content-image" data-aos="fade-right">
                    <img src="images/seo1.png" alt="SEO Dashboard" class="dashboard-image">
                </div>
                
                <div class="content-text" data-aos="fade-left">
                    <h3>Grow Your Business Using Local SEO. Manage Your Local SEO The Easy Way</h3>
                    
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.</p>
                    
                    <p>Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.</p>
                    
                    <a href="{{ url('/contact') }}" class="cta-button1">CONTACT US TODAY</a>
                </div>
            </div>
        </div>
    </section>

<section class="services-section">
    <div class="container">
        <div class="services-header">
            <div class="services-label">WHAT WE DO BEST</div>
            <h2 class="services-title">Search Engine Optimization (SEO)</h2>
            <p class="services-description">
                We improve your online visibility with proven SEO techniques that help your website rank higher, drive traffic, and grow your business.
            </p>
        </div>

        <div class="services-grid">
            <!-- Service Card 1: On-Page SEO -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">On-Page SEO</h3>
                    <p class="service-card-description">
                        We optimize your website content, meta tags, headings, and internal links to ensure better search engine rankings.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/onpage.jpg') }}" alt="On-Page SEO" class="service-image">
                </div>
            </div>

            <!-- Service Card 2: Off-Page SEO -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/offpage.jpg') }}" alt="Off-Page SEO" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Off-Page SEO</h3>
                    <p class="service-card-description">
                        Build your domain authority through backlinking, guest posting, and social signals to increase your site's trust.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
            </div>

            <!-- Service Card 3: Technical SEO -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Technical SEO</h3>
                    <p class="service-card-description">
                        We fix crawling, indexing, speed, mobile-friendliness, and structured data issues to ensure your site performs well.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/seo.avif') }}" alt="Technical SEO" class="service-image">
                </div>
            </div>

            <!-- Service Card 4: Local SEO -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/local.jpg') }}" alt="Local SEO" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Local SEO</h3>
                    <p class="service-card-description">
                        Get your business discovered locally by optimizing Google My Business, local citations, and location-based keywords.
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
                    Our SEO process is focused on improving your website's visibility in search engines through technical enhancements, content strategies, and authoritative backlinks.
                </p>
            </div>
        </div>

        <div class="divider"></div>

        <div class="content-section1">
            <div class="navigation-menu">
                <ul class="process-steps">
                    <li class="step-item" data-step="1"><a href="#strategy" class="step-link" id="strategy-link">SEO Audit</a></li>
                    <li class="step-item" data-step="2"><a href="#messaging" class="step-link" id="messaging-link">Keyword Research</a></li>
                    <li class="step-item" data-step="3"><a href="#account" class="step-link" id="account-link">On-Page SEO</a></li>
                    <li class="step-item" data-step="4"><a href="#audience" class="step-link" id="audience-link">Off-Page SEO</a></li>
                    <li class="step-item" data-step="5"><a href="#testing" class="step-link" id="testing-link">Monitoring & Reporting</a></li>
                </ul>
            </div>

            <div class="step-content-container">
                <!-- Step 1 -->
                <div class="step-content" id="strategy">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-19.png') }}" alt="SEO Audit">
                    </div>
                    <div class="step-details">
                        <div class="step-number">01/</div>
                        <h2 class="step-title">SEO Audit</h2>
                        <div class="step-subtitle">Uncovering Site Issues</div>
                        <p class="step-description">
                            We begin with a full website audit to identify technical issues, crawl errors, and on-page gaps that may be affecting your search rankings.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Technical SEO Evaluation</li>
                            <li><span class="check-icon"></span> Speed & Mobile Optimization</li>
                            <li><span class="check-icon"></span> Indexing & Crawl Analysis</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 2 -->
                <div class="step-content" id="messaging">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-20.png') }}" alt="Keyword Research">
                    </div>
                    <div class="step-details">
                        <div class="step-number">02/</div>
                        <h2 class="step-title">Keyword Research</h2>
                        <div class="step-subtitle">Finding What People Search</div>
                        <p class="step-description">
                            We perform in-depth keyword analysis to identify high-traffic, low-competition terms relevant to your business and audience.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Competitor Keyword Analysis</li>
                            <li><span class="check-icon"></span> Long-Tail Keyword Targeting</li>
                            <li><span class="check-icon"></span> Search Intent Matching</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 3 -->
                <div class="step-content" id="account">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-21.png') }}" alt="On-Page SEO">
                    </div>
                    <div class="step-details">
                        <div class="step-number">03/</div>
                        <h2 class="step-title">On-Page SEO</h2>
                        <div class="step-subtitle">Optimizing Your Website</div>
                        <p class="step-description">
                            We optimize all on-page elements including meta tags, headings, image alt texts, internal links, and structured data to improve rankings.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Meta Tags & Content Optimization</li>
                            <li><span class="check-icon"></span> Internal Linking Strategy</li>
                            <li><span class="check-icon"></span> Schema Markup</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 4 -->
                <div class="step-content" id="audience">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-23.png') }}" alt="Off-Page SEO">
                    </div>
                    <div class="step-details">
                        <div class="step-number">04/</div>
                        <h2 class="step-title">Off-Page SEO</h2>
                        <div class="step-subtitle">Building Domain Authority</div>
                        <p class="step-description">
                            We build high-quality backlinks and manage citations, guest posts, and social signals to improve your domain authority and trust.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> White-Hat Link Building</li>
                            <li><span class="check-icon"></span> Citation Management</li>
                            <li><span class="check-icon"></span> Brand Mentions & PR</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 5 -->
                <div class="step-content" id="testing">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-24.png') }}" alt="Monitoring">
                    </div>
                    <div class="step-details">
                        <div class="step-number">05/</div>
                        <h2 class="step-title">Monitoring & Reporting</h2>
                        <div class="step-subtitle">Tracking Performance</div>
                        <p class="step-description">
                            We monitor keyword rankings, traffic, backlinks, and conversions, and send detailed monthly reports to keep you informed of your SEO growth.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Real-Time Rank Tracking</li>
                            <li><span class="check-icon"></span> Google Analytics Insights</li>
                            <li><span class="check-icon"></span> Monthly SEO Reports</li>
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