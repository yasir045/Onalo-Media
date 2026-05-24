<style>
  body > .skiptranslate:nth-child(1),
  body > .skiptranslate iframe.goog-te-banner-frame {
    display: none !important;
    height: 0 !important;
    width: 0 !important;
    visibility: hidden !important;
  }

  body {
    top: 0px !important;
  }

  .goog-logo-link,
  .goog-te-gadget {
    display: none !important;
  }
</style>


    <div class="full-width">
        <div class="flex-column gap-16">
            <!-- Navbar -->
            <nav id="navbar" class="initial-navbar">
                <div class="navbar-container">
                    <!-- Logo -->
                    <div class="logo-container">
                        <div class="Logo-bg">
                            <img src="{{ asset('images/logo2.png') }}" alt="" style="width:100%; height:40px;">
                        </div>
                       
                    </div>
                    <!-- Navbar Links -->
                    <div class="navbar-links">
                        <a href="{{ url('/') }}" class="nav-link">Home</a>
                        <a href="{{ url('/about') }}" class="nav-link">About Us</a>
                        <div class="nav-dropdown">
                            <a href="{{ url('/services') }}" class="nav-link">Service</a>
                            <div class="dropdown-menu">
                                <a href="{{ url('/digitalmedia') }}" class="dropdown-item">Digital Marketing</a>
                                <a href="{{ url('/printmedia') }}" class="dropdown-item">Print Marketing</a>
                            </div>
                        </div>
                        <a href="{{ url('/blog') }}" class="nav-link lg-only">Blog</a>
                        <a href="{{ url('/career') }}" class="nav-link lg-only">Career</a>
                        <div class="nav-item dropdown">
    <a class="nav-link dropdown-toggle" href="#" id="languageDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
        🌐 Language
    </a>
    <ul class="dropdown-menu" aria-labelledby="languageDropdown" style="z-index:9999;">
        <li><a class="dropdown-item lang-select" href="#" data-lang="en"><img src="https://flagcdn.com/w20/us.png">&nbsp; English</a></li>
        <li><a class="dropdown-item lang-select" href="#" data-lang="fr"><img src="https://flagcdn.com/w20/fr.png"> &nbsp;French</a></li>
        <li><a class="dropdown-item lang-select" href="#" data-lang="es"><img src="https://flagcdn.com/w20/es.png">&nbsp; Spanish</a></li>
        <li><a class="dropdown-item lang-select" href="#" data-lang="ur"><img src="https://flagcdn.com/w20/pk.png">&nbsp; Urdu</a></li>
        <li><a class="dropdown-item lang-select" href="#" data-lang="ar"><img src="https://flagcdn.com/w20/sa.png">&nbsp; Arabic</a></li>
    </ul>
</div>
                    </div>
                    <!-- Call to Action Button -->
                    <div class="navbar-cta">
                        <a href="{{ url('/contact') }}" class="nav-link"><button class="cta-button">
                            Get In Touch</a>
                            <svg xmlns="http://www.w3.org/2000/svg" class="cta-icon" fill="none" viewBox="0 0 24 24"
                                stroke="currentColor" stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M13 7l5 5m0 0l-5 5m5-5H6" />
                            </svg>
                        </button>
                        
                        <div class="hamburger-container" id="hamburger">
                            <img src="{{ asset('images/hamburger.png') }}" alt="Hamburger Menu">
                        </div>
                    </div>
                </div>
            </nav>
            <!-- Sidebar (Outside Navbar) -->
            <div class="sidebar" id="sidebar">
                <!-- Header -->
                <div class="sidebar-header">
                    <div class="Logo-bg">
                        <img src="{{ asset('images/logo2.png') }}" alt="" style="width:100%; height:50px;">
                    </div>
                    <span class="sidebar-close" id="closeSidebar">&times;</span>
                </div>
                <!-- Navigation Links -->
                <div class="sidebar-links">
                    <a href="{{ url('/') }}" class="sidebar-link">
                        Home
                        <span>+</span>
                    </a>
                    <a href="{{ url('/about') }}" class="sidebar-link">
                        About Us
                        <span>+</span>
                    </a>
                    <div class="services-links">
                        <div href="{{ url('/services') }}" class="sidebar-link" id="serviceLink">
                            Service
                            <span id="toggleIcon">+</span>
                        </div>
                        <div class="dropdown-menu-services" id="serviceDropdown">
                            <a href="{{ url('/digitalmedia') }}" class="sidebar-link">Digital Media</a>
                            <a href="{{ url('/printmedia') }}" class="sidebar-link">Print Media</a>
                        </div>
                    </div>
                    
                    <a href="{{ url('/blog') }}" class="sidebar-link">
                        Blog
                        <span>+</span>
                    </a>

                    <a href="{{ url('/career') }}" class="sidebar-link">
                        Career
                        <span>+</span>
                    </a>
                    <div class="nav-item dropdown">
    <a class="nav-link dropdown-toggle" href="#" id="languageDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
        🌐 Language
    </a>
    <ul class="dropdown-menu" aria-labelledby="languageDropdown" style="z-index:9999;">
        <li><a class="dropdown-item lang-select" href="#" data-lang="en"><img src="https://flagcdn.com/w20/us.png">&nbsp; English</a></li>
        <li><a class="dropdown-item lang-select" href="#" data-lang="fr"><img src="https://flagcdn.com/w20/fr.png"> &nbsp;French</a></li>
        <li><a class="dropdown-item lang-select" href="#" data-lang="es"><img src="https://flagcdn.com/w20/es.png">&nbsp; Spanish</a></li>
        <li><a class="dropdown-item lang-select" href="#" data-lang="ur"><img src="https://flagcdn.com/w20/pk.png">&nbsp; Urdu</a></li>
        <li><a class="dropdown-item lang-select" href="#" data-lang="ar"><img src="https://flagcdn.com/w20/sa.png">&nbsp; Arabic</a></li>
    </ul>
</div>
                    </div>
                    <!-- Call to Action Button -->
                    <div class="navbar-cta">
                        <a href="{{ url('/contact') }}" class="nav-link"><button class="cta-button">
                            Get In Touch</a>
                            <svg xmlns="http://www.w3.org/2000/svg" class="cta-icon" fill="none" viewBox="0 0 24 24"
                                stroke="currentColor" stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M13 7l5 5m0 0l-5 5m5-5H6" />
                            </svg>
                        </button>
                </div>
                <!-- Call to Action -->
                <div class="sidebar-cta">
                    <a href="{{ url('/contact') }}" class="sidebar-link">
                        <button>Get in Touch</button>                       
                    </a>
                </div>
                <!-- Contact Details -->
                <div class="sidebar-contact">
                    <h3>Contact Us</h3>
                    <div class="sidebar-contact-icons">
                        <img class="contact-icon-sidebar" src="{{ asset('images/phone.png') }}" alt="">
                        <p>+1 316-712-4886</p>
                    </div>
                    <div class="sidebar-contact-icons">
                        <img class="contact-icon-sidebar" src="{{ asset('images/location.svg') }}" alt="">
                        <p>3050, Manhattan, Kansas 66506, USA</p>
                    </div>
                    <div class="sidebar-contact-icons">
                        <img class="contact-icon-sidebar" src="{{ asset('images/message.svg') }}" alt="">
                        <p>info@onalomedia.com</p>
                    </div>
                    <div class="sidebar-contact-icons">
                        <img class="contact-icon-sidebar" src="{{ asset('images/www.svg') }}" alt="">
                        <p>onalomedia.com</p>
                    </div>
                </div>
                <!-- Social Media Links -->
                <div class="sidebar-social">
                    <h3>Our Location</h3>
                    <div class="social-icons">
    <a href="https://www.facebook.com" class="social-icon" target="_blank"><i class="fab fa-facebook-f"></i></a>
    <a href="https://www.twitter.com" class="social-icon" target="_blank"><i class="fab fa-twitter"></i></a>
    <a href="https://www.whatsapp.com" class="social-icon" target="_blank"><i class="fab fa-whatsapp"></i></a>
    <a href="https://www.linkedin.com" class="social-icon" target="_blank"><i class="fab fa-linkedin-in"></i></a>
</div>

                </div>
            </div>
        </div>
    </div>
<script>
  function triggerTranslate(lang) {
    const combo = document.querySelector(".goog-te-combo");
    if (combo) {
      combo.value = lang;
      combo.dispatchEvent(new Event("change"));
    } else {
      alert("Google Translate not ready yet.");
    }
  }

  // Dropdown link click
  document.addEventListener("DOMContentLoaded", function () {
    const links = document.querySelectorAll(".lang-select");
    links.forEach(function (link) {
      link.addEventListener("click", function (e) {
        e.preventDefault();
        const lang = link.getAttribute("data-lang");
        triggerTranslate(lang);
      });
    });
  });
</script>
<div id="google_translate_element" style="display:none;"></div>
<script type="text/javascript">
  function googleTranslateElementInit() {
    new google.translate.TranslateElement({
      pageLanguage: 'en',
      includedLanguages: 'en,fr,es,ur,ar'
    }, 'google_translate_element');
  }
</script>
<script src="https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>
