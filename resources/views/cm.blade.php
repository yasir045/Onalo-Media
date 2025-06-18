<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Content Marketing</title>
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
    <img src="../images/onalo all banner-21.jpg" alt="">
</div>

    <section class="seo-services-section">
    <div class="container">
        <!-- Header Section -->
        <div class="section-header">
            <div class="tag-line" data-aos="fade-up">ENGAGE & EDUCATE YOUR AUDIENCE</div>
            <h2 class="section-title" data-aos="fade-up" data-aos-delay="100">
                Why Content Marketing is Key<br>
                to Long-Term Business Growth
            </h2>
            <p class="section-description" data-aos="fade-up" data-aos-delay="200">
                Content marketing helps your brand build trust, increase visibility, and nurture customer relationships. It delivers value through storytelling, solving problems, and inspiring action — all while boosting SEO and conversions.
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
                        <img src="images/benefit1.png" alt="Targeted Content">
                    </div>
                    <h4>Targeted<br>Content Strategy</h4>
                </div>
                <div class="benefit-item" data-benefit="2">
                    <div class="benefit-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit2.png" alt="Trust and Authority">
                    </div>
                    <h4>Build Trust &<br>Authority</h4>
                </div>
                <div class="benefit-item" data-benefit="3">
                    <div class="benefit-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit3.png" alt="Mobile Friendly Content">
                    </div>
                    <h4>Mobile Friendly<br>Engagement</h4>
                </div>
                <div class="benefit-item" data-benefit="4">
                    <div class="benefit-icon">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit4.png" alt="Cost Effective">
                    </div>
                    <h4>Cost-Effective<br>Marketing</h4>
                </div>
                <div class="benefit-item" data-benefit="5">
                    <div class="benefit-icon">
                        <i class="fas fa-chart-pie"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit5.png" alt="Analytics and Insights">
                    </div>
                    <h4>Analytics &<br>Insights</h4>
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
                    <h3>Targeted Content Strategy</h3>
                    <p>Create and distribute valuable content designed to attract and retain a clearly defined audience. Content marketing aligns with your buyer’s journey and business goals.</p>
                    <ul>
                        <li>Customer-focused storytelling</li>
                        <li>Audience segmentation</li>
                        <li>Multi-channel delivery (blogs, emails, videos)</li>
                        <li>Improves long-term brand recall</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit1.png" alt="Targeted Content Strategy">
                </div>
            </div>
            <div class="benefit-detail" data-detail="2">
                <div class="detail-content">
                    <h3>Build Trust & Authority</h3>
                    <p>Publishing useful, relevant content builds credibility with your audience. It positions your brand as an industry leader and a reliable source of information.</p>
                    <ul>
                        <li>Establish brand authority</li>
                        <li>Gain trust through expertise</li>
                        <li>Increase repeat visitors</li>
                        <li>Enhance online reputation</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit2.png" alt="Build Trust & Authority">
                </div>
            </div>
            <div class="benefit-detail" data-detail="3">
                <div class="detail-content">
                    <h3>Mobile Friendly Engagement</h3>
                    <p>Today’s consumers engage with content across devices. Your content marketing strategy should be responsive and easy to consume on mobile and tablets.</p>
                    <ul>
                        <li>Responsive blog and video formats</li>
                        <li>Easy-to-read content layout</li>
                        <li>Optimized loading speed</li>
                        <li>Seamless cross-device experience</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit3.png" alt="Mobile Friendly Engagement">
                </div>
            </div>
            <div class="benefit-detail" data-detail="4">
                <div class="detail-content">
                    <h3>Cost-Effective Marketing</h3>
                    <p>Compared to traditional ads, content marketing offers a more affordable and lasting way to generate leads and nurture them over time.</p>
                    <ul>
                        <li>Evergreen content keeps delivering</li>
                        <li>Lower cost per lead</li>
                        <li>Maximize lifetime customer value</li>
                        <li>Greater ROI over the long term</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit4.png" alt="Cost Effective Marketing">
                </div>
            </div>
            <div class="benefit-detail" data-detail="5">
                <div class="detail-content">
                    <h3>Analytics & Insights</h3>
                    <p>Track how your content performs, what your audience responds to, and refine your strategy with powerful analytics and feedback.</p>
                    <ul>
                        <li>Monitor content engagement</li>
                        <li>Measure reach and conversions</li>
                        <li>Refine strategy using data</li>
                        <li>Understand audience behavior</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit5.png" alt="Analytics and Insights">
                </div>
            </div>
        </div>

        <!-- Content Section -->
        <div class="content-section">
            <div class="content-image" data-aos="fade-right">
                <img src="images/seo1.png" alt="Content Marketing Dashboard" class="dashboard-image">
            </div>
            <div class="content-text" data-aos="fade-left">
                <h3>Fuel Your Brand with Quality Content. Deliver Value, Not Just Promotion</h3>
                <p>With content marketing, you're not just selling — you're helping. Build lasting relationships and drive steady traffic and leads by offering content that informs, solves, and inspires.</p>
                <p>Whether it’s blog posts, videos, case studies, or social media — great content keeps your audience coming back for more.</p>
                <a href="#" class="cta-button1">START CONTENT STRATEGY</a>
            </div>
        </div>
    </div>
</section>


<section class="services-section">
    <div class="container">
        <div class="services-header">
            <div class="services-label">WHAT WE DO BEST</div>
            <h2 class="services-title">Content Marketing Services</h2>
            <p class="services-description">
                We create valuable, relevant, and consistent content that attracts and engages your audience while supporting your business goals.
            </p>
        </div>

        <div class="services-grid">
            <!-- Service Card 1: Content Strategy -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Content Strategy & Planning</h3>
                    <p class="service-card-description">
                        We develop content strategies aligned with your audience, brand voice, and long-term growth objectives.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/csp.jpg') }}" alt="Content Strategy" class="service-image">
                </div>
            </div>

            <!-- Service Card 2: Blog & Article Writing -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/baw.jpeg') }}" alt="Blog Writing" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Blog & Article Writing</h3>
                    <p class="service-card-description">
                        High-quality, SEO-optimized blog posts and articles that educate, inform, and convert your readers into customers.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
            </div>

            <!-- Service Card 3: Visual Content Creation -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Visual Content Creation</h3>
                    <p class="service-card-description">
                        We design engaging visuals, infographics, and short videos that make your message stand out on all platforms.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/vcc.jpg') }}" alt="Visual Content" class="service-image">
                </div>
            </div>

            <!-- Service Card 4: Content Promotion -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/cdp.jpg') }}" alt="Content Promotion" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Content Distribution & Promotion</h3>
                    <p class="service-card-description">
                        We share your content across the right channels—social media, email, and blogs—for maximum visibility and impact.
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
                    Our content marketing strategy builds trust, educates your audience, and drives engagement through value-packed content across multiple platforms.
                </p>
            </div>
        </div>

        <div class="divider"></div>

        <div class="content-section1">
            <div class="navigation-menu">
                <ul class="process-steps">
                    <li class="step-item" data-step="1"><a href="#strategy" class="step-link" id="strategy-link">Content Strategy</a></li>
                    <li class="step-item" data-step="2"><a href="#messaging" class="step-link" id="messaging-link">Content Creation</a></li>
                    <li class="step-item" data-step="3"><a href="#account" class="step-link" id="account-link">SEO Optimization</a></li>
                    <li class="step-item" data-step="4"><a href="#audience" class="step-link" id="audience-link">Multi-Channel Distribution</a></li>
                    <li class="step-item" data-step="5"><a href="#testing" class="step-link" id="testing-link">Performance Tracking</a></li>
                </ul>
            </div>

            <div class="step-content-container">
                <!-- Step 1 -->
                <div class="step-content" id="strategy">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-19.png') }}" alt="Content Strategy">
                    </div>
                    <div class="step-details">
                        <div class="step-number">01/</div>
                        <h2 class="step-title">Content Strategy</h2>
                        <div class="step-subtitle">Planning with Purpose</div>
                        <p class="step-description">
                            We define content goals, target personas, and funnel stages to create a tailored strategy that supports your brand and business objectives.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Audience Research</li>
                            <li><span class="check-icon"></span> Keyword & Topic Mapping</li>
                            <li><span class="check-icon"></span> Funnel-Aligned Strategy</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 2 -->
                <div class="step-content" id="messaging">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-20.png') }}" alt="Content Creation">
                    </div>
                    <div class="step-details">
                        <div class="step-number">02/</div>
                        <h2 class="step-title">Content Creation</h2>
                        <div class="step-subtitle">Delivering Value</div>
                        <p class="step-description">
                            Our writers and designers craft original blogs, infographics, videos, and social content that inform, engage, and convert your audience.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> SEO-Friendly Articles</li>
                            <li><span class="check-icon"></span> Visual & Multimedia Content</li>
                            <li><span class="check-icon"></span> Storytelling for Impact</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 3 -->
                <div class="step-content" id="account">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-21.png') }}" alt="SEO Optimization">
                    </div>
                    <div class="step-details">
                        <div class="step-number">03/</div>
                        <h2 class="step-title">SEO Optimization</h2>
                        <div class="step-subtitle">Rank Higher Organically</div>
                        <p class="step-description">
                            We ensure each content piece is optimized for search engines, including meta tags, keywords, internal links, and readability.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> On-Page SEO</li>
                            <li><span class="check-icon"></span> Keyword Integration</li>
                            <li><span class="check-icon"></span> Content Structure Enhancements</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 4 -->
                <div class="step-content" id="audience">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-23.png') }}" alt="Multi-Channel Distribution">
                    </div>
                    <div class="step-details">
                        <div class="step-number">04/</div>
                        <h2 class="step-title">Multi-Channel Distribution</h2>
                        <div class="step-subtitle">Reach Wider, Smarter</div>
                        <p class="step-description">
                            We distribute your content via blogs, social platforms, email newsletters, and third-party publications for maximum reach.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Blog & Website Publishing</li>
                            <li><span class="check-icon"></span> Social Media Scheduling</li>
                            <li><span class="check-icon"></span> Outreach & Backlink Strategies</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 5 -->
                <div class="step-content" id="testing">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-24.png') }}" alt="Performance Tracking">
                    </div>
                    <div class="step-details">
                        <div class="step-number">05/</div>
                        <h2 class="step-title">Performance Tracking</h2>
                        <div class="step-subtitle">Measure. Refine. Grow.</div>
                        <p class="step-description">
                            We monitor content performance using analytics tools and adjust strategies to boost traffic, engagement, and conversions.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Engagement Metrics</li>
                            <li><span class="check-icon"></span> Conversion Tracking</li>
                            <li><span class="check-icon"></span> Monthly Content Reports</li>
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