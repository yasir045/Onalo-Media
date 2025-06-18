<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cookies Policy</title>
    <link rel="icon" href="{{ asset('images/Logo3.PNG') }}" type="image/png">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <!-- Styles -->
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    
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
    <img src="../images/onalo all banner-11.jpg" alt="" style="width:100%;">
  </div>

<div class="py-5">
    <div class="text-center">
        <h1 class="display-4 text-center custom-seo-title">Cookies Policy<br><small class="custom-seo-title text-muted text-center">Your Privacy, Our Responsibility</small></h1>
        <p class="lead custom-seo-title">We use cookies to improve functionality and personalize content.</p>

        <div class="custom-container2">
            <div class="custom-left">
                <!-- Card 1: What Are Cookies -->
                <div class="custom-card" data-aos="fade-right" data-aos-duration="700">
                    <div class="custom-icon">
                        <img src="./images/settings.png" class="custom-img" alt="Cookies Icon">
                    </div>
                    <div class="custom-content">
                        <h1 class="custom-title">What Are Cookies?</h1>
                        <p>Cookies are small text files stored on your device to enhance the functionality of websites.</p>
                    </div>
                </div>

                <!-- Card 2: How We Use Cookies -->
                <div class="custom-card hovered" data-aos="fade-right" data-aos-duration="700" data-aos-delay="100">
                    <div class="custom-icon">
                        <img src="./images/world.svg" class="custom-img" alt="Usage Icon">
                    </div>
                    <div class="custom-content">
                        <h1 class="custom-title">How We Use Cookies</h1>
                        <p>We use cookies to personalize content, provide social media features, and analyze traffic.</p>
                    </div>
                </div>

                <!-- Card 3: Controlling Cookies -->
                <div class="custom-card" data-aos="fade-right" data-aos-duration="700" data-aos-delay="200">
                    <div class="custom-icon">
                        <img src="./images/envelope.png" class="custom-img" alt="Control Icon">
                    </div>
                    <div class="custom-content">
                        <h1 class="custom-title">Controlling Cookies</h1>
                        <p>You can manage cookie preferences and opt-out through your browser settings at any time.</p>
                    </div>
                </div>
            </div>

            <div class="custom-right">
                <img src="./images/work process of softex.png" class="custom-img-full" alt="">
            </div>
        </div>
    </div>
</div>

@include('include.footer')
</body>
</html>
