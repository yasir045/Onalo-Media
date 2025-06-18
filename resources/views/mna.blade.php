<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Magzine & Newspaper Ads</title>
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
    <img src="../images/onalo all banner-25.jpg" alt="">
</div>

    <section class="seo-services-section">
    <div class="container">
        <!-- Header Section -->
        <div class="section-header">
            <div class="tag-line" data-aos="fade-up">REACH THOUSANDS THROUGH PRINT MEDIA</div>
            <h2 class="section-title" data-aos="fade-up" data-aos-delay="100">
                Boost Visibility with<br>
                Magazine & Newspaper Advertising
            </h2>
            <p class="section-description" data-aos="fade-up" data-aos-delay="200">
                Print media remains a powerful tool to connect with specific audiences. Magazine and newspaper ads offer high visibility, lasting impact, and a trusted platform to promote your business effectively.
            </p>
        </div>

        <!-- Benefits Section -->
        <div class="benefits-section" data-aos="fade-up" data-aos-delay="300">
            <div class="benefits-container">
                <div class="benefit-item active" data-benefit="1">
                    <div class="benefit-icon">
                        <i class="fas fa-newspaper"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit1.png" alt="Wide Readership Reach">
                    </div>
                    <h4>Wide Readership<br>Reach</h4>
                </div>
                <div class="benefit-item" data-benefit="2">
                    <div class="benefit-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit2.png" alt="Longer Ad Shelf Life">
                    </div>
                    <h4>Longer Ad<br>Shelf Life</h4>
                </div>
                <div class="benefit-item" data-benefit="3">
                    <div class="benefit-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit3.png" alt="Targeted Demographics">
                    </div>
                    <h4>Targeted<br>Demographics</h4>
                </div>
                <div class="benefit-item" data-benefit="4">
                    <div class="benefit-icon">
                        <i class="fas fa-hand-holding-heart"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit4.png" alt="High Credibility">
                    </div>
                    <h4>High<br>Credibility</h4>
                </div>
                <div class="benefit-item" data-benefit="5">
                    <div class="benefit-icon">
                        <i class="fas fa-eye"></i>
                    </div>
                    <div class="benefit-image">
                        <img src="images/benefit5.png" alt="Strong Visual Impact">
                    </div>
                    <h4>Strong Visual<br>Impact</h4>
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
                    <h3>Wide Readership Reach</h3>
                    <p>Newspapers and magazines are trusted by millions. Placing your ad in popular publications ensures it reaches a broad and diverse audience.</p>
                    <ul>
                        <li>Citywide and nationwide circulation</li>
                        <li>Both print and e-paper visibility</li>
                        <li>Appeal to readers of all age groups</li>
                        <li>Increased brand exposure</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit1.png" alt="Wide Readership Reach">
                </div>
            </div>
            <div class="benefit-detail" data-detail="2">
                <div class="detail-content">
                    <h3>Longer Ad Shelf Life</h3>
                    <p>Unlike digital ads that disappear, magazine and newspaper ads have a longer shelf life — they’re often saved, shared, or re-read by households and offices.</p>
                    <ul>
                        <li>Magazines kept for weeks/months</li>
                        <li>Ads seen multiple times</li>
                        <li>Brand remains in view</li>
                        <li>Better chance of recall</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit2.png" alt="Longer Ad Shelf Life">
                </div>
            </div>
            <div class="benefit-detail" data-detail="3">
                <div class="detail-content">
                    <h3>Targeted Demographics</h3>
                    <p>Choose publications that match your audience — whether you want to target homeowners, professionals, students, or specific industries, there’s a magazine or section for it.</p>
                    <ul>
                        <li>Business, lifestyle, fashion, etc.</li>
                        <li>Local, regional, or national focus</li>
                        <li>Language and culture targeting</li>
                        <li>Custom placement options</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit3.png" alt="Targeted Demographics">
                </div>
            </div>
            <div class="benefit-detail" data-detail="4">
                <div class="detail-content">
                    <h3>High Credibility</h3>
                    <p>Ads in newspapers and magazines are seen as more trustworthy by readers. They associate your brand with established, reputable media.</p>
                    <ul>
                        <li>Printed in trusted publications</li>
                        <li>Seen as professional and reliable</li>
                        <li>Builds business authority</li>
                        <li>Helps in customer trust-building</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit4.png" alt="High Credibility">
                </div>
            </div>
            <div class="benefit-detail" data-detail="5">
                <div class="detail-content">
                    <h3>Strong Visual Impact</h3>
                    <p>Printed ads allow for creative layouts, large-size formats, and high-resolution imagery that grab attention instantly and leave a lasting impression.</p>
                    <ul>
                        <li>Full-page and half-page ad options</li>
                        <li>Color printing & rich visuals</li>
                        <li>Eye-catching designs</li>
                        <li>Better memorability</li>
                    </ul>
                </div>
                <div class="detail-image">
                    <img src="images/benefit5.png" alt="Strong Visual Impact">
                </div>
            </div>
        </div>

        <!-- Content Section -->
        <div class="content-section">
            <div class="content-image" data-aos="fade-right">
                <img src="images/seo1.png" alt="Magazine Ad Sample" class="dashboard-image">
            </div>
            <div class="content-text" data-aos="fade-left">
                <h3>Advertise in Newspapers & Magazines to Build Authority</h3>
                <p>Magazine and newspaper advertising is a smart way to engage a loyal and trusted audience. Whether you’re launching a product or strengthening brand recognition, print ads help you stand out in a crowded market.</p>
                <p>Let us help you design and place ads that perform well and reflect your brand's identity with style and credibility.</p>
                <a href="#" class="cta-button1">BOOK YOUR PRINT AD NOW</a>
            </div>
        </div>
    </div>
</section>


<section class="services-section">
    <div class="container">
        <div class="services-header">
            <div class="services-label">PRINT MEDIA SPECIALS</div>
            <h2 class="services-title">Magazine & Newspaper Ads</h2>
            <p class="services-description">
                Reach millions through powerful magazine and newspaper ads designed to grab attention and drive response.
            </p>
        </div>

        <div class="services-grid">
            <!-- Card 1: Full Page & Half Page Ads -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Full Page & Half Page Ads</h3>
                    <p class="service-card-description">
                        Professionally designed ad layouts tailored for prime space in popular newspapers and magazines.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/fph.jpg') }}" alt="Full Page Ad Design" class="service-image">
                </div>
            </div>

            <!-- Card 2: Classified Ads Design -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/cad.png') }}" alt="Classified Ads" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Classified Ads Design</h3>
                    <p class="service-card-description">
                        Clear, concise, and creative classified ads designed for maximum impact and readability in limited space.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
            </div>

            <!-- Card 3: Advertorials & Sponsored Stories -->
            <div class="service-card">
                <div class="service-content">
                    <h3 class="service-card-title">Advertorials & Sponsored Stories</h3>
                    <p class="service-card-description">
                        Engage readers with editorial-style ads that blend storytelling and promotion seamlessly.
                    </p>
                    <a href="{{ url('/services') }}" class="learn-more-link">
                        <span class="learn-more-dot"></span>
                        LEARN MORE
                    </a>
                </div>
                <div class="service-image-container">
                    <img src="{{ asset('images/ass.webp') }}" alt="Sponsored Stories" class="service-image">
                </div>
            </div>

            <!-- Card 4: Creative Layout & Typography -->
            <div class="service-card">
                <div class="service-image-container">
                    <img src="{{ asset('images/clt.jpg') }}" alt="Layout Typography Design" class="service-image">
                </div>
                <div class="service-content">
                    <h3 class="service-card-title">Creative Layout & Typography</h3>
                    <p class="service-card-description">
                        Stand out in print with compelling layouts, modern typography, and expertly balanced ad design.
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
                    Our magazine and newspaper advertising services combine eye-catching visuals, strategic placement, and persuasive copy to maximize impact and reach.
                </p>
            </div>
        </div>

        <div class="divider"></div>

        <div class="content-section1">
            <div class="navigation-menu">
                <ul class="process-steps">
                    <li class="step-item" data-step="1"><a href="#strategy" class="step-link" id="strategy-link">Ad Planning</a></li>
                    <li class="step-item" data-step="2"><a href="#messaging" class="step-link" id="messaging-link">Creative Design</a></li>
                    <li class="step-item" data-step="3"><a href="#account" class="step-link" id="account-link">Content & Copywriting</a></li>
                    <li class="step-item" data-step="4"><a href="#audience" class="step-link" id="audience-link">Media Buying</a></li>
                    <li class="step-item" data-step="5"><a href="#testing" class="step-link" id="testing-link">Publishing & Results</a></li>
                </ul>
            </div>

            <div class="step-content-container">
                <!-- Step 1 -->
                <div class="step-content" id="strategy">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-19.png') }}" alt="Ad Planning">
                    </div>
                    <div class="step-details">
                        <div class="step-number">01/</div>
                        <h2 class="step-title">Ad Planning</h2>
                        <div class="step-subtitle">Strategizing for Visibility</div>
                        <p class="step-description">
                            We identify the right publications, audience segments, and ad frequency that align with your campaign goals and budget.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Target Publication Research</li>
                            <li><span class="check-icon"></span> Audience Profiling</li>
                            <li><span class="check-icon"></span> Scheduling & Budget Mapping</li>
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
                        <div class="step-subtitle">Designs That Grab Attention</div>
                        <p class="step-description">
                            Our designers craft high-impact ad visuals with professional layout, typography, and branding to stand out in print formats.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Eye-Catching Graphics</li>
                            <li><span class="check-icon"></span> Brand-Aligned Colors & Fonts</li>
                            <li><span class="check-icon"></span> Print-Ready Formats</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 3 -->
                <div class="step-content" id="account">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-21.png') }}" alt="Copywriting">
                    </div>
                    <div class="step-details">
                        <div class="step-number">03/</div>
                        <h2 class="step-title">Content & Copywriting</h2>
                        <div class="step-subtitle">Words That Persuade</div>
                        <p class="step-description">
                            We write engaging headlines and concise ad copy that spark interest and clearly communicate your message to readers.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Catchy Headlines</li>
                            <li><span class="check-icon"></span> Clear Call-to-Actions</li>
                            <li><span class="check-icon"></span> Value-Driven Messaging</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 4 -->
                <div class="step-content" id="audience">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-23.png') }}" alt="Media Buying">
                    </div>
                    <div class="step-details">
                        <div class="step-number">04/</div>
                        <h2 class="step-title">Media Buying</h2>
                        <div class="step-subtitle">Smart Placement</div>
                        <p class="step-description">
                            We handle negotiations and placement in top newspapers and magazines to ensure your ad is seen by the right audience at the right time.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Cost-Effective Deals</li>
                            <li><span class="check-icon"></span> Strategic Ad Positioning</li>
                            <li><span class="check-icon"></span> Wide Regional/National Reach</li>
                        </ul>
                    </div>
                </div>

                <!-- Step 5 -->
                <div class="step-content" id="testing">
                    <div class="step-illustration">
                        <img src="{{ asset('images/Assets-24.png') }}" alt="Publishing & Results">
                    </div>
                    <div class="step-details">
                        <div class="step-number">05/</div>
                        <h2 class="step-title">Publishing & Results</h2>
                        <div class="step-subtitle">Delivery with Impact</div>
                        <p class="step-description">
                            Once your ad goes live, we monitor its placement and gather response metrics to evaluate reach, effectiveness, and ROI.
                        </p>
                        <ul class="step-features">
                            <li><span class="check-icon"></span> Scheduled Publication</li>
                            <li><span class="check-icon"></span> Response Tracking</li>
                            <li><span class="check-icon"></span> Post-Campaign Reporting</li>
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