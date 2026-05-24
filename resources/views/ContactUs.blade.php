<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us</title>
<link rel="icon" href="{{ asset('images/Logo3.PNG') }}" type="image/png">
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    <link rel="stylesheet" href="{{ asset('css/ContactUs.css') }}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
</head>


<body>
   @include('include.header')
   @if(session('success'))
    <div class="alert" id="alertBox" style="background-color: #9213139d; color: #fff; position: fixed; top: 20px; left: 50%; transform: translateX(-50%); z-index: 9999; width: 60%; padding: 15px 20px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2); font-size: 16px;">
        <span class="close-btn" onclick="closeAlert()" style="position: absolute; top: 10px; right: 20px; cursor: pointer; font-size: 22px; font-weight: bold;">&times;</span>
        {{ session('success') }}
    </div>
@endif

@if(session('error'))
    <div class="alert" id="alertBox" style="background-color: #9213139d; color: #fff; position: fixed; top: 20px; left: 50%; transform: translateX(-50%); z-index: 9999; width: 60%; padding: 15px 20px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2); font-size: 16px;">
        <span class="close-btn" onclick="closeAlert()" style="position: absolute; top: 10px; right: 20px; cursor: pointer; font-size: 22px; font-weight: bold;">&times;</span>
        {{ session('error') }}
    </div>
@endif

<script>
    // Auto-hide after 3 seconds with fade-out
    setTimeout(function () {
        let alertBox = document.getElementById('alertBox');
        if (alertBox) {
            alertBox.style.transition = "opacity 0.5s ease";
            alertBox.style.opacity = 0;
            setTimeout(() => alertBox.remove(), 500); // remove after fade
        }
    }, 3000);

    // Close button functionality
    function closeAlert() {
        let alertBox = document.getElementById('alertBox');
        if (alertBox) {
            alertBox.remove();
        }
    }
</script>

            <!-- Banner -->
            <div class="Contact-banner">
                <img src="../images/contact.jpg" alt="">
            </div>
            <!-- Contact section -->
            <div class="contact-ways-container">
                <h1 class="text-center">What do you want to contact us about?</h1>
                
            </div>
            <!-- Contact Section -->
            <div class="custom-contact-container">
                <!-- Left Section (Details) -->
                <section class="contact-section" data-aos="fade-right" data-aos-duration="1000">
                    <h2 class="contact-heading text-center">Contact Us</h2>
                    <h4 class="contact-title">Get in Touch with Us</h4>

                    <h2 class="contact-subtitle">Your Connection Matters</h2>

                    <p class="contact-description">
                        Our team is here to provide quick and effective support. Reach out via phone, email, live chat, or visit us during business hours.
                    </p>
                
                    @php
                        $contact = App\Models\ContactDetail::first();
                    @endphp
                
                    <div class="contact-details">
                        <div class="contact-card full">
                            <div class="icon">
                                <img src="{{ asset('images/phone.png') }}" alt="Phone">
                            </div>
                            <div class="info">
                                <p class="label">Phone Number</p>
                                <p class="value">{{ $contact->phone ?? 'N/A' }}</p>
                            </div>
                        </div>
                        <div class="contact-card full">
                            <div class="icon">
                                <img src="{{ asset('images/message.svg') }}" alt="Message">
                            </div>
                            <div class="info">
                                <p class="label">Email Address</p>
                                <p class="value">{{ $contact->email ?? 'N/A' }}</p>
                            </div>
                        </div>
                        <div class="contact-card full">
                            <div class="icon">
                                <img src="{{ asset('images/location.svg') }}" alt="Location">
                            </div>
                            <div class="info">
                                <p class="label">Location</p>
                                <p class="value">{{ $contact->location ?? 'N/A' }}</p>
                            </div>
                        </div>
                    </div>
                </section>
                
                <!-- Right Section (Form) -->
                <!-- contact.blade.php -->


<section class="contact-form-section mb-5" id="contact-form-section" data-aos="fade-left" data-aos-duration="1000">
    <div class="contact-form-container">
        <h2 class="form-heading text-center" id="formTitle">Get In Touch</h2>
        <p class="form-description" id="formDescription">
            We’re here to help! If you have any questions or would like to discuss how our SEO and
            digital marketing services can benefit your business,
        </p>
        <form action="{{ url('/contact') }}" method="POST" class="contact-form">
            @csrf
            <div class="form-row">
                <input type="text" name="first_name" class="form-input" placeholder="First Name" required>
                <input type="text" name="last_name" class="form-input" placeholder="Last Name" required>
            </div>
            <div class="form-row">
                <input type="email" name="email" class="form-input" placeholder="Email Address" required>
                <input type="tel" name="phone" class="form-input" placeholder="Phone Number" required>
            </div>
            <div class="form-row">
                <select name="country" class="form-select" required>
                    <option value="" disabled selected>Select Country</option>
                    <option value="Afghanistan">Afghanistan</option>
                    <option value="Albania">Albania</option>
                    <option value="Algeria">Algeria</option>
                    <option value="Andorra">Andorra</option>
                    <option value="Angola">Angola</option>
                    <option value="Antigua and Barbuda">Antigua and Barbuda</option>
                    <option value="Argentina">Argentina</option>
                    <option value="Armenia">Armenia</option>
                    <option value="Australia">Australia</option>
                    <option value="Austria">Austria</option>
                    <option value="Azerbaijan">Azerbaijan</option>
                    <option value="Bahamas">Bahamas</option>
                    <option value="Bahrain">Bahrain</option>
                    <option value="Bangladesh">Bangladesh</option>
                    <option value="Barbados">Barbados</option>
                    <option value="Belarus">Belarus</option>
                    <option value="Belgium">Belgium</option>
                    <option value="Belize">Belize</option>
                    <option value="Benin">Benin</option>
                    <option value="Bhutan">Bhutan</option>
                    <option value="Bolivia">Bolivia</option>
                    <option value="Bosnia and Herzegovina">Bosnia and Herzegovina</option>
                    <option value="Botswana">Botswana</option>
                    <option value="Brazil">Brazil</option>
                    <option value="Brunei">Brunei</option>
                    <option value="Bulgaria">Bulgaria</option>
                    <option value="Burkina Faso">Burkina Faso</option>
                    <option value="Burundi">Burundi</option>
                    <option value="Cabo Verde">Cabo Verde</option>
                    <option value="Cambodia">Cambodia</option>
                    <option value="Cameroon">Cameroon</option>
                    <option value="Canada">Canada</option>
                    <option value="Central African Republic">Central African Republic</option>
                    <option value="Chad">Chad</option>
                    <option value="Chile">Chile</option>
                    <option value="China">China</option>
                    <option value="Colombia">Colombia</option>
                    <option value="Comoros">Comoros</option>
                    <option value="Congo">Congo</option>
                    <option value="Costa Rica">Costa Rica</option>
                    <option value="Croatia">Croatia</option>
                    <option value="Cuba">Cuba</option>
                    <option value="Cyprus">Cyprus</option>
                    <option value="Czech Republic">Czech Republic</option>
                    <option value="Denmark">Denmark</option>
                    <option value="Djibouti">Djibouti</option>
                    <option value="Dominica">Dominica</option>
                    <option value="Dominican Republic">Dominican Republic</option>
                    <option value="Ecuador">Ecuador</option>
                    <option value="Egypt">Egypt</option>
                    <option value="El Salvador">El Salvador</option>
                    <option value="Equatorial Guinea">Equatorial Guinea</option>
                    <option value="Eritrea">Eritrea</option>
                    <option value="Estonia">Estonia</option>
                    <option value="Eswatini">Eswatini</option>
                    <option value="Ethiopia">Ethiopia</option>
                    <option value="Fiji">Fiji</option>
                    <option value="Finland">Finland</option>
                    <option value="France">France</option>
                    <option value="Gabon">Gabon</option>
                    <option value="Gambia">Gambia</option>
                    <option value="Georgia">Georgia</option>
                    <option value="Germany">Germany</option>
                    <option value="Ghana">Ghana</option>
                    <option value="Greece">Greece</option>
                    <option value="Grenada">Grenada</option>
                    <option value="Guatemala">Guatemala</option>
                    <option value="Guinea">Guinea</option>
                    <option value="Guinea-Bissau">Guinea-Bissau</option>
                    <option value="Guyana">Guyana</option>
                    <option value="Haiti">Haiti</option>
                    <option value="Honduras">Honduras</option>
                    <option value="Hungary">Hungary</option>
                    <option value="Iceland">Iceland</option>
                    <option value="India">India</option>
                    <option value="Indonesia">Indonesia</option>
                    <option value="Iran">Iran</option>
                    <option value="Iraq">Iraq</option>
                    <option value="Ireland">Ireland</option>
                    <option value="Israel">Israel</option>
                    <option value="Italy">Italy</option>
                    <option value="Jamaica">Jamaica</option>
                    <option value="Japan">Japan</option>
                    <option value="Jordan">Jordan</option>
                    <option value="Kazakhstan">Kazakhstan</option>
                    <option value="Kenya">Kenya</option>
                    <option value="Kiribati">Kiribati</option>
                    <option value="Korea, North">Korea, North</option>
                    <option value="Korea, South">Korea, South</option>
                    <option value="Kuwait">Kuwait</option>
                    <option value="Kyrgyzstan">Kyrgyzstan</option>
                    <option value="Laos">Laos</option>
                    <option value="Latvia">Latvia</option>
                    <option value="Lebanon">Lebanon</option>
                    <option value="Lesotho">Lesotho</option>
                    <option value="Liberia">Liberia</option>
                    <option value="Libya">Libya</option>
                    <option value="Liechtenstein">Liechtenstein</option>
                    <option value="Lithuania">Lithuania</option>
                    <option value="Luxembourg">Luxembourg</option>
                    <option value="Madagascar">Madagascar</option>
                    <option value="Malawi">Malawi</option>
                    <option value="Malaysia">Malaysia</option>
                    <option value="Maldives">Maldives</option>
                    <option value="Mali">Mali</option>
                    <option value="Malta">Malta</option>
                    <option value="Marshall Islands">Marshall Islands</option>
                    <option value="Mauritania">Mauritania</option>
                    <option value="Mauritius">Mauritius</option>
                    <option value="Mexico">Mexico</option>
                    <option value="Micronesia">Micronesia</option>
                    <option value="Moldova">Moldova</option>
                    <option value="Monaco">Monaco</option>
                    <option value="Mongolia">Mongolia</option>
                    <option value="Montenegro">Montenegro</option>
                    <option value="Morocco">Morocco</option>
                    <option value="Mozambique">Mozambique</option>
                    <option value="Myanmar">Myanmar</option>
                    <option value="Namibia">Namibia</option>
                    <option value="Nauru">Nauru</option>
                    <option value="Nepal">Nepal</option>
                    <option value="Netherlands">Netherlands</option>
                    <option value="New Zealand">New Zealand</option>
                    <option value="Nicaragua">Nicaragua</option>
                    <option value="Niger">Niger</option>
                    <option value="Nigeria">Nigeria</option>
                    <option value="North Macedonia">North Macedonia</option>
                    <option value="Norway">Norway</option>
                    <option value="Oman">Oman</option>
                    <option value="Pakistan">Pakistan</option>
                    <option value="Palau">Palau</option>
                    <option value="Panama">Panama</option>
                    <option value="Papua New Guinea">Papua New Guinea</option>
                    <option value="Paraguay">Paraguay</option>
                    <option value="Peru">Peru</option>
                    <option value="Philippines">Philippines</option>
                    <option value="Poland">Poland</option>
                    <option value="Portugal">Portugal</option>
                    <option value="Puerto Rico">Puerto Rico</option>
                    <option value="Qatar">Qatar</option>
                    <option value="Romania">Romania</option>
                    <option value="Russia">Russia</option>
                    <option value="Rwanda">Rwanda</option>
                    <option value="Saint Kitts and Nevis">Saint Kitts and Nevis</option>
                    <option value="Saint Lucia">Saint Lucia</option>
                    <option value="Saint Vincent and the Grenadines">Saint Vincent and the Grenadines</option>
                    <option value="Samoa">Samoa</option>
                    <option value="San Marino">San Marino</option>
                    <option value="Sao Tome and Principe">Sao Tome and Principe</option>
                    <option value="Saudi Arabia">Saudi Arabia</option>
                    <option value="Senegal">Senegal</option>
                    <option value="Serbia">Serbia</option>
                    <option value="Seychelles">Seychelles</option>
                    <option value="Sierra Leone">Sierra Leone</option>
                    <option value="Singapore">Singapore</option>
                    <option value="Slovakia">Slovakia</option>
                    <option value="Slovenia">Slovenia</option>
                    <option value="Solomon Islands">Solomon Islands</option>
                    <option value="Somalia">Somalia</option>
                    <option value="South Africa">South Africa</option>
                    <option value="South Korea">South Korea</option>
                    <option value="South Sudan">South Sudan</option>
                    <option value="Spain">Spain</option>
                    <option value="Sri Lanka">Sri Lanka</option>
                    <option value="Sudan">Sudan</option>
                    <option value="Suriname">Suriname</option>
                    <option value="Sweden">Sweden</option>
                    <option value="Switzerland">Switzerland</option>
                    <option value="Syria">Syria</option>
                    <option value="Taiwan">Taiwan</option>
                    <option value="Tajikistan">Tajikistan</option>
                    <option value="Tanzania">Tanzania</option>
                    <option value="Thailand">Thailand</option>
                    <option value="Togo">Togo</option>
                    <option value="Tonga">Tonga</option>
                    <option value="Trinidad and Tobago">Trinidad and Tobago</option>
                    <option value="Tunisia">Tunisia</option>
                    <option value="Turkey">Turkey</option>
                    <option value="Turkmenistan">Turkmenistan</option>
                    <option value="Tuvalu">Tuvalu</option>
                    <option value="Uganda">Uganda</option>
                    <option value="Ukraine">Ukraine</option>
                    <option value="United Arab Emirates">United Arab Emirates</option>
                    <option value="United Kingdom">United Kingdom</option>
                    <option value="United States">United States</option>
                    <option value="Uruguay">Uruguay</option>
                    <option value="Uzbekistan">Uzbekistan</option>
                    <option value="Vanuatu">Vanuatu</option>
                    <option value="Vatican City">Vatican City</option>
                    <option value="Venezuela">Venezuela</option>
                    <option value="Vietnam">Vietnam</option>
                    <option value="Yemen">Yemen</option>
                    <option value="Zambia">Zambia</option>
                    <option value="Zimbabwe">Zimbabwe</option>
                                        
                </select>
                
            </div>
            <textarea name="message" class="form-textarea" placeholder="Your Message" required></textarea>
            <button type="submit" class="form-button">
               Consultation <span>→</span>
            </button>
        </form>
    </div>
</section>


            </div>
            <!-- Contact details -->
            {{-- <section class="contact-cards-section">
                <div class="contact-card-box" data-aos="fade-up" data-aos-duration="700">
                    <div class="icon">
                        <img src="../images/send.svg" alt="">
                    </div>
                    <div class="details">
                        <p class="address">San Francisco 1446 Vorwuw Parkway</p>
                        <p class="label">Phone Number</p>
                        <p class="phone">123-456-7890</p>
                        <a href="#" class="map-link">View On Map</a>
                    </div>
                </div>
                <div class="contact-card-box" data-aos="fade-up" data-aos-duration="800" data-aos-delay="200">
                    <div class="icon">
                        <img src="../images/send.svg" alt="">
                    </div>
                    <div class="details">
                        <p class="address">San Francisco 1446 Vorwuw Parkway</p>
                        <p class="label">Phone Number</p>
                        <p class="phone">123-456-7890</p>
                        <a href="#" class="map-link">View On Map</a>
                    </div>
                </div>
                <div class="contact-card-box" data-aos="fade-up" data-aos-duration="1000" data-aos-delay="500">
                    <div class="icon">
                        <img src="../images/send.svg" alt="">
                    </div>
                    <div class="details">
                        <p class="address">San Francisco 1446 Vorwuw Parkway</p>
                        <p class="label">Phone Number</p>
                        <p class="phone">123-456-7890</p>
                        <a href="#" class="map-link">View On Map</a>
                    </div>
                </div>
            </section> --}}
            <!-- Map -->
           <div style="width: 100%"><iframe width="100%" height="600" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" src="https://maps.google.com/maps?width=100%25&amp;height=600&amp;hl=en&amp;q=3050,%20Manhattan,%20Kansas%2066506,%20USA+(Onalo%20media)&amp;t=&amp;z=14&amp;ie=UTF8&amp;iwloc=B&amp;output=embed"><a href="https://www.mapsdirections.info/calcular-la-población-en-un-mapa">Mapa de población</a></iframe></div>
           {{-- footer --}}
           @include('include.footer')

</html>