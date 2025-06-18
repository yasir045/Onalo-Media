<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Terms & Conditions</title>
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
   

   <div class="service-banner">
    <img src="../images/onalo all banner-12.jpg" alt="" style="width:100%;">
  </div>


            <div class="py-5">
                <div class="text-center">
                    <h1 class="display-4 text-center custom-seo-title">Terms and Conditions<br><small class="custom-seo-title text-muted text-center">Your Agreement, Our Commitment</small></h1>
                    <p class="lead custom-seo-title">By using our website, you agree to the following terms and conditions.</p>
            
                    <div class="custom-container2">
                        <div class="custom-left">
                            <!-- Card 1: Acceptance of Terms -->
                            <div class="custom-card" data-aos="fade-right" data-aos-duration="700">
                                <div class="custom-icon">
                                    <img src="./images/settings.png" class="custom-img" alt="Acceptance Icon">
                                </div>
                                <div class="custom-content">
                                    <h1 class="custom-title">Acceptance of Terms</h1>
                                    <p>By accessing and using our website, you agree to abide by these terms and conditions.</p>
                                </div>
                            </div>
            
                            <!-- Card 2: Usage Restrictions -->
                            <div class="custom-card hovered" data-aos="fade-right" data-aos-duration="700" data-aos-delay="100">
                                <div class="custom-icon">
                                    <img src="./images/world.svg" class="custom-img" alt="Usage Icon">
                                </div>
                                <div class="custom-content">
                                    <h1 class="custom-title">Usage Restrictions</h1>
                                    <p>You agree not to use the website for any unlawful or prohibited purposes, and you must comply with all applicable laws.</p>
                                </div>
                            </div>
            
                            <!-- Card 3: Liability Disclaimer -->
                            <div class="custom-card" data-aos="fade-right" data-aos-duration="700" data-aos-delay="200">
                                <div class="custom-icon">
                                    <img src="./images/envelope.png" class="custom-img" alt="Liability Icon">
                                </div>
                                <div class="custom-content">
                                    <h1 class="custom-title">Limitation of Liability</h1>
                                    <p>We are not liable for any damages arising from the use of this website, including errors or omissions in content.</p>
                                </div>
                            </div>
                        </div>
                        <div class="custom-right">
                            <img src="./images/work process of softex.png" class="custom-img-full" alt="">
                        </div>
                    </div>
                </div>
            
                <div class="custom-container2">
                    <div class="custom-left">
                        <!-- Card 4: Changes to Terms -->
                        <div class="custom-card hovered" data-aos="fade-right" data-aos-duration="700" data-aos-delay="300">
                            <div class="custom-icon">
                                <img src="./images/world.svg" class="custom-img" alt="Changes Icon">
                            </div>
                            <div class="custom-content">
                                <h1 class="custom-title">Changes to Terms</h1>
                                <p>We reserve the right to modify these terms and conditions at any time. You are responsible for reviewing the latest version regularly.</p>
                            </div>
                        </div>
            
                        <!-- Card 5: Governing Law -->
                        <div class="custom-card" data-aos="fade-right" data-aos-duration="700" data-aos-delay="400">
                            <div class="custom-icon">
                                <img src="./images/share.png" class="custom-img" alt="Law Icon">
                            </div>
                            <div class="custom-content">
                                <h1 class="custom-title">Governing Law</h1>
                                <p>These terms and conditions are governed by and construed in accordance with the laws of your jurisdiction.</p>
                            </div>
                        </div>
            
                        <!-- Card 6: Contact Us -->
                        <div class="custom-card hovered" data-aos="fade-right" data-aos-duration="700" data-aos-delay="500">
                            <div class="custom-icon">
                                <img src="./images/envelope.png" class="custom-img" alt="Contact Icon">
                            </div>
                            <div class="custom-content">
                                <h1 class="custom-title">Contact Us</h1>
                                <p>If you have any questions about these terms, please contact us through our website.</p>
                            </div>
                        </div>
                    </div>
                    <div class="custom-right">
                        <img src="./images/skill softex.png" class="custom-img-full" alt="">
                    </div>
                </div>
            </div>
            
           

@include('include.footer')
