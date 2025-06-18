<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Print Advertising Solution</title>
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
    <img src="../images/onalo all banner-24.jpg" alt="">
</div>

    <section class="seo-services-section">
    <div class="container">
        <!-- Header Section -->
        <div class="section-header">
            <div class="tag-line" data-aos="fade-up">CAPTURE ATTENTION IN THE PHYSICAL WORLD</div>
            <h2 class="section-title" data-aos="fade-up" data-aos-delay="100">
                Why Print Advertising Still<br>
                Matters for Brand Visibility
            </h2>
            <p class="section-description" data-aos="fade-up" data-aos-delay="200">
                Print advertising delivers a tangible, trusted, and long-lasting impact. In an increasingly digital world, well-designed print ads help businesses stand out, target local audiences, and reinforce brand recognition across physical platforms.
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
                        <img src="images/benefit1.png" alt="Target Local Audience">
                    </div>
                    <h4>Target Local<br>Audience</h4>
                </div>
                <div class="benefit-item" data-benefit="2">
                    <div class="benefit-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit2.png" alt="High Trust Factor">
                    </div>
                    <h4>High Trust<br>Factor</h4>
                </div>
                <div class="benefit-item" data-benefit="3">
                    <div class="benefit-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit3.png" alt="Complements Digital Ads">
                    </div>
                    <h4>Complements<br>Digital Ads</h4>
                </div>
                <div class="benefit-item" data-benefit="4">
                    <div class="benefit-icon">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit4.png" alt="Cost-Effective Reach">
                    </div>
                    <h4>Cost-Effective<br>Reach</h4>
                </div>
                <div class="benefit-item" data-benefit="5">
                    <div class="benefit-icon">
                        <i class="fas fa-chart-pie"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit5.png" alt="Trackable Campaigns">
                    </div>
                    <h4>Trackable<br>Campaigns</h4>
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
                    <h3>Target Local Audience</h3>
                    <p>Print ads in newspapers, magazines, flyers, and billboards allow your brand to directly reach a regional or city-based audience with high precision.</p>
                    <ul>
                        <li>Local newspaper and magazine ads</li>
                        <li>Posters in high-traffic areas</li>
                        <li>Customized flyer distribution</li>
                        <li>Boost visibility in community spaces</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit1.png" alt="Target Local Audience">
                </div>
            </div>
            <div class="benefit-detail" data-detail="2">
                <div class="detail-content">
                    <h3>High Trust Factor</h3>
                    <p>People are more likely to trust messages seen in print than online pop-ups. Print offers permanence and credibility, especially for older and professional audiences.</p>
                    <ul>
                        <li>Builds credibility and trust</li>
                        <li>Greater emotional connection</li>
                        <li>Professional design matters</li>
                        <li>Longevity on coffee tables & offices</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit2.png" alt="High Trust Factor">
                </div>
            </div>
            <div class="benefit-detail" data-detail="3">
                <div class="detail-content">
                    <h3>Complements Digital Ads</h3>
                    <p>Print and digital work best together. QR codes, landing pages, or discount codes in print drive traffic to your online channels and strengthen omnichannel strategies.</p>
                    <ul>
                        <li>Bridge offline and online marketing</li>
                        <li>Use print to promote social media</li>
                        <li>Boost digital campaign recall</li>
                        <li>Encourage real-world engagement</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit3.png" alt="Complements Digital Ads">
                </div>
            </div>
            <div class="benefit-detail" data-detail="4">
                <div class="detail-content">
                    <h3>Cost-Effective Reach</h3>
                    <p>Print campaigns offer scalable solutions — from bulk flyers to local papers — with a lower cost per impression than some digital ad types in certain markets.</p>
                    <ul>
                        <li>Bulk printing saves budget</li>
                        <li>Economical ad placement options</li>
                        <li>Effective for small businesses</li>
                        <li>Direct mail campaigns</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit4.png" alt="Cost Effective Reach">
                </div>
            </div>
            <div class="benefit-detail" data-detail="5">
                <div class="detail-content">
                    <h3>Trackable Campaigns</h3>
                    <p>With modern tools like QR codes, promo codes, and custom landing pages, even traditional print ads can generate measurable results and insights.</p>
                    <ul>
                        <li>Track engagement with QR codes</li>
                        <li>Use UTM links for digital follow-up</li>
                        <li>Analyze reach via customer feedback</li>
                        <li>Combine with CRM tools</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit5.png" alt="Trackable Campaigns">
                </div>
            </div>
        </div>

        <!-- Content Section -->
        <div class="content-section">
            <div class="content-image" data-aos="fade-right">
                <img src="images/seo1.png" alt="Print Advertising Visual" class="dashboard-image">
            </div>
            <div class="content-text" data-aos="fade-left">
                <h3>Boost Brand Recognition with Custom Print Campaigns</h3>
                <p>Print advertising gives your brand a physical presence that stays in the hands, homes, and minds of your audience. It's real, it’s credible, and it works alongside your digital strategy.</p>
                <p>From brochures and business cards to banners and newspaper ads — we help design, print, and deliver campaigns that connect and convert.</p>
                <a href="#" class="cta-button1">REQUEST A PRINT CAMPAIGN</a>
            </div>
        </div>
    </div>
</section>



<section class="services-section">
    <div class="container">
        <div class="services-header">
            <div class="services-label">WHAT WE OFFER</div>
            <h2 class="services-title">Print Advertising Solutions</h2>
            <p class="services-description">
                Deliver powerful offline brand experiences through expertly designed and professionally printed materials that make an impact.
            </p>
        </div>

        <div class="services-grid">
            <!-- Service Card 1: Magazine & Newspaper Ads -->
            <!-- Service Card 1: Retail Display & POS Prints -->
<div class="service-card">
    <div class="service-content">
        <h3 class="service-card-title">Retail Display & POS Prints</h3>
        <p class="service-card-description">
            Engage customers at the point of sale with custom-designed counter cards, wobblers, shelf talkers, and retail display prints.
        </p>
        <a href="{{ url('/services') }}" class="learn-more-link">
            <span class="learn-more-dot"></span>
            LEARN MORE
        </a>
    </div>
    <div class="service-image-container">
        <img src="{{ asset('images/cdl.jpg') }}" alt="Retail Display POS Prints" class="service-image">
    </div>
</div>


            <!-- Service Card 2: Billboard Advertising -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/img_18.jpg') }}" alt="Billboard Advertising" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Billboard & Outdoor Advertising</h3>
                    <p class="service-card-description">
                        Capture attention with bold and creative billboard, banner, and outdoor designs placed in high-traffic locations.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
            </div>

            <!-- Service Card 3: Flyer & Brochure Design -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Flyer & Brochure Design</h3>
                    <p class="service-card-description">
                        We design high-quality flyers and brochures that clearly communicate your message and boost brand presence.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/img_19.jpg') }}" alt="Flyer Brochure Design" class="service-image">
                </div>
            </div>

            <!-- Service Card 4: Packaging Printing -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/img_20.jpg') }}" alt="Packaging and Label Printing" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Packaging & Label Printing</h3>
                    <p class="service-card-description">
                        Stand out on shelves with beautifully designed and high-quality packaging, labels, and product wraps.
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
                    Our printing advertising solutions turn your brand message into bold, high-impact visuals — designed to attract attention and drive action.
                </p>
            </div>
        </div>

        <div class="divider"></div>

        <div class="content-section1">
            <div class="navigation-menu">
                <ul class="process-steps">
                    <li class="step-item" data-step="1"><a href="#strategy" class="step-link" id="strategy-link">Brief & Goals</a></li>
                    <li class="step-item" data-step="2"><a href="#messaging" class="step-link" id="messaging-link">Creative Design</a></li>
                    <li class="step-item" data-step="3"><a href="#account" class="step-link" id="account-link">Format Planning</a></li>
                    <li class="step-item" data-step="4"><a href="#audience" class="step-link" id="audience-link">Precision Printing</a></li>
                    <li class="step-item" data-step="5"><a href="#testing" class="step-link" id="testing-link">Distribution Support</a></li>
                </ul>
            </div>

            <div class="step-content-container">
                <!-- Step 1 -->
                <div class="step-content" id="strategy">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-19.png') }}" alt="Brief & Goals">
                    </div>
                    <div class="step-details">
                        <div class="step-number">01/</div>
                        <h2 class="step-title">Brief & Goals</h2>
                        <div class="step-subtitle">Understanding Your Campaign</div>
                        <p class="step-description">
                            We begin by learning about your advertising objectives, target audience, and preferred print media to ensure the right message reaches the right people.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Campaign Objective Setup</li>
                            <li><span class="check-icon"></span> Target Demographic Research</li>
                            <li><span class="check-icon"></span> Channel Selection Guidance</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 2 -->
                <div class="step-content" id="messaging">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-20.png') }}" alt="Creative Design">
                    </div>
                    <div class="step-details">
                        <div class="step-number">02/</div>
                        <h2 class="step-title">Creative Design</h2>
                        <div class="step-subtitle">Eye-Catching Visuals</div>
                        <p class="step-description">
                            Our design team creates attention-grabbing flyers, banners, and posters that clearly communicate your message and inspire customer action.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Custom Graphics & Layouts</li>
                            <li><span class="check-icon"></span> Clear, Bold Messaging</li>
                            <li><span class="check-icon"></span> Visual Hierarchy Optimization</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 3 -->
                <div class="step-content" id="account">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-21.png') }}" alt="Format Planning">
                    </div>
                    <div class="step-details">
                        <div class="step-number">03/</div>
                        <h2 class="step-title">Format Planning</h2>
                        <div class="step-subtitle">Right Medium, Right Size</div>
                        <p class="step-description">
                            We help you select the right print formats — whether it's large-format banners, A5 flyers, or roll-up stands — all aligned with your goals and location.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Size & Placement Recommendations</li>
                            <li><span class="check-icon"></span> Material & Durability Options</li>
                            <li><span class="check-icon"></span> Outdoor/Indoor Strategy</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 4 -->
                <div class="step-content" id="audience">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-23.png') }}" alt="Precision Printing">
                    </div>
                    <div class="step-details">
                        <div class="step-number">04/</div>
                        <h2 class="step-title">Precision Printing</h2>
                        <div class="step-subtitle">Top Quality Output</div>
                        <p class="step-description">
                            We produce vibrant, high-resolution prints using top-tier machines that ensure long-lasting impact, perfect for promotions or branding.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> High-Resolution Output</li>
                            <li><span class="check-icon"></span> Accurate Color Matching</li>
                            <li><span class="check-icon"></span> UV & Weather-Resistant Inks</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 5 -->
                <div class="step-content" id="testing">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-24.png') }}" alt="Distribution Support">
                    </div>
                    <div class="step-details">
                        <div class="step-number">05/</div>
                        <h2 class="step-title">Distribution Support</h2>
                        <div class="step-subtitle">Get It Out There</div>
                        <p class="step-description">
                            We help with local distribution, placements, or event deployment — ensuring your printed ads are seen in the right places at the right time.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Flyer/Brochure Drops</li>
                            <li><span class="check-icon"></span> POS & Billboard Coordination</li>
                            <li><span class="check-icon"></span> Event & Outdoor Setup</li>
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