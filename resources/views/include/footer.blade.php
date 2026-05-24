<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    
        <!-- Purple footer-banner section -->
       <div class="footer-banner">
    <div class="footer-banner-content">
        <div class="footer-banner-text">
            <h2 class="text-center">
                Are you ready to grow?<br>
                let's talk about it.
            </h2>
            <div class="text-center mt-3">
                <button class="specialist-btn" onclick="window.location.href='{{ url('/contact') }}'">
                   Let's Get Started
                </button>
            </div>
        </div>
        <div class="footer-banner-image text-center">
            <img src="{{ asset('images/handphone8.png') }}" alt="Subscribe Image">
        </div>
    </div>
</div>

        
        <!-- Footer section -->
        <footer>
            <div class="footer-content">
                <!-- Company info -->
                <div class="company-info">
                    <div class="logo">
                        <h2><img src="{{ asset('images/logo2.png') }}" alt="" style="height:50px;"></h2>
                    </div>
                    <p class="company-desc">Empowering Creativity, Elevating Brands – Your Vision, Our Innovation.</p>
                    <div class="social-icons">
    <a href="https://www.facebook.com" class="social-icon" target="_blank"><i class="fab fa-facebook-f"></i></a>
    <a href="https://www.twitter.com" class="social-icon" target="_blank"><i class="fab fa-twitter"></i></a>
    <a href="https://www.whatsapp.com" class="social-icon" target="_blank"><i class="fab fa-whatsapp"></i></a>
    <a href="https://www.linkedin.com" class="social-icon" target="_blank"><i class="fab fa-linkedin-in"></i></a>
</div>

                </div>
        
                <!-- Quick Links -->
                <div class="quick-links">
                    <h3>Quick Links</h3>
                    <ul>
                        <li><a href="{{ url('/') }}"><i class="fas fa-angle-right"></i> Home</a></li>
                        <li><a href="{{ url('/about') }}"><i class="fas fa-angle-right"></i> About</a></li>
                        <li><a href="{{ url('/services') }}"><i class="fas fa-angle-right"></i> Our Services</a></li>
                        <li><a href="{{ url('/blog') }}"><i class="fas fa-angle-right"></i> Our Blogs</a></li>
                        <li><a href="{{ url('/career') }}"><i class="fas fa-angle-right"></i> Careers</a></li>
                        <li><a href="{{ url('/contact') }}"><i class="fas fa-angle-right"></i> Contact Us</a></li>
                    </ul>
                </div>
        
                <!-- Contact Us -->
                <div class="contact-us">
                    <h3>Contact Us</h3>
                    <div class="contact-info">
                        <p><i class="far fa-envelope"></i> <a href="mailto:info@onalomedia.com" style="text-decoration: none; color: inherit;">info@onalomedia.com</a></p>
                        <p style="cursor: pointer;" onclick="window.location.href='tel:+13167124886'">
  <i class="fas fa-phone-alt"></i> +1 316-712-4886
</p>

                        
                        <p><i class="fas fa-location-dot"></i>3050, Manhattan, Kansas 66506, USA</p>
                    </div>
                    <form action="#" method="POST">
                        @csrf
                        <div class="newsletter">
                            <input type="email" name="email" placeholder="Your Email Address" required>
                            <button type="submit" class="submit-btn"><i class="fas fa-arrow-right"></i></button>
                        </div>
                        <div class="privacy-check">
                            <input type="checkbox" id="privacy" required>
                            <label for="privacy">I agree to the <a href="{{ url('/privacy-policy') }}">Privacy Policy</a>.</label>
                        </div>
                    </form>
                </div>
            </div>
        
            <!-- Bottom bar -->
            <div class="bottom-bar">
                <p>© All Copyright 2025 by Onalo Media</p>
                <div><center> <button id="back-to-up" class="back-to-up"><i class="fas fa-arrow-up"></i></button></center></div>
                <div class="bottom-links">
                    <a href="{{ url('/terms-&-conditions') }}">Terms & Conditions</a>
                    <a href="{{ url('/cookies') }}">Cookies</a>
                </div>
            </div>
        
            <!-- Back to top button -->
            <button id="back-to-top" class="back-to-top"><i class="fas fa-arrow-up"></i></button>
        </footer>
        
      
       
        

    <script>
        // Back to top button functionality
document.addEventListener('DOMContentLoaded', function() {
    const backToTopButton = document.getElementById('back-to-top');
    
    // Show/hide button based on scroll position
    window.addEventListener('scroll', function() {
        if (window.pageYOffset > 300) {
            backToTopButton.style.display = 'flex';
        } else {
            backToTopButton.style.display = 'none';
        }
    });
    
    
    // Scroll to top when clicked
    backToTopButton.addEventListener('click', function() {
        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        });
    });
    
    // Initially hide the button
    backToTopButton.style.display = 'none';
});

document.addEventListener('DOMContentLoaded', function() {
    const backToTopButton = document.getElementById('back-to-up');
    
    // Show/hide button based on scroll position
    window.addEventListener('scroll', function() {
        if (window.pageYOffset > 300) {
            backToTopButton.style.display = 'flex';
        } 
    });
    
    
    // Scroll to top when clicked
    backToTopButton.addEventListener('click', function() {
        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        });
    });
    
  
});



    </script>
    <script src="https://unpkg.com/aos@next/dist/aos.js"></script>
    <script>
        AOS.init({
            disable: false,
            startEvent: 'DOMContentLoaded',
            initClassName: 'aos-init',
            animatedClassName: 'aos-animate',
            useClassNames: false,
            disableMutationObserver: false,
            debounceDelay: 50,
            throttleDelay: 99,
            disable: function() {
                return window.innerWidth < 768; // Disable AOS on devices smaller than 768px
            },
        });
    </script>
    
    <script src="{{ asset('js/Home.js') }}"></script>
    <script src="{{ asset('js/sharedDynamicContent.js') }}"></script>
    <script src="{{ asset('js/navbar.js') }}"></script>
    
    
