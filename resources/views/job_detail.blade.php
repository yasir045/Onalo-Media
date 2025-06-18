<!-- Bootstrap CSS -->
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

<style>
    body {
        margin: 0;
    }

    .sidebar-image {
        width: 30%;
        height: 100vh;
        margin: 0;
        padding: 0;
    }

    .sidebar-image img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        display: block;
    }

    .form-container {
    width: 100%; /* Full width */
    max-width: 600px; /* Limit the max width */
    padding: 40px;
    background-color: #fff;
    margin-top: 80px; /* Add top margin to ensure it’s not hidden behind the alert */
}


    h3, h4, label {
        color: black;
    }

    p {
        font-size: 13px;
        margin: 10px;
    }

    .description {
        background-color: rgb(66, 3, 3);
    }

    .btn {
        background-color: maroon;
        color: white;
    }

    .btn:hover {
        background-color: rgb(199, 54, 54);
        color: white;
    }

    .progress-bar {
        background-color: #f5f5f5;
        height: 10px;
        border-radius: 5px;
        margin-bottom: 20px;
    }

    #progress {
        background-color: maroon;
        height: 100%;
        border-radius: 5px;
    }

    /* Make the sidebar image hidden and form full width on smaller screens */
    @media (max-width: 992px) {
        .sidebar-image {
            display: none !important; /* Hide the sidebar image on smaller screens */
        }

        .form-container {
            width: 100% !important; /* Make the form container full width on smaller screens */
            padding: 20px !important; /* Adjust padding for better fit */
        }
    }

    @media (max-width: 576px) {
        .form-container {
            padding: 15px !important; /* Further adjust padding for very small screens */
        }
    }
</style>

<div class="d-flex" style="height: 100vh;">
    <!-- Sidebar Image -->
    <div class="sidebar-image" style="position: relative;">
        <!-- Social Icons at Top -->
        <div class="social-icons-container" style="display: flex;  padding: 10px; position: absolute; top: 0; right: 0; z-index: 10;">
    <div class="icon-container" style="cursor: pointer;" onclick="shareOnLinkedIn()">
        <img src="{{ asset('images/icon-17.png') }}" alt="LinkedIn" style="width: 34px;">
    </div>
    <div class="icon-container" style="cursor: pointer;" onclick="shareOnTwitter()">
        <img src="{{ asset('images/icon-20.png') }}" alt="Twitter" style="width: 34px;">
    </div>
    <div class="icon-container" style="cursor: pointer;" onclick="shareOnWhatsApp()">
        <img src="{{ asset('images/icon-19.png') }}" alt="WhatsApp" style="width: 34px;">
    </div>
    <div class="icon-container" style="cursor: pointer;" onclick="shareOnFacebook()">
        <img src="{{ asset('images/icon-18.png') }}" alt="Facebook" style="width: 34px;">
    </div>
</div>

        <!-- Main Image -->
       @if($job->side_banner_image)
   
         <img src="{{ asset($job->side_banner_image) }}" alt="Sidebar" style="width: 100%;">
        
    </div>
@endif

    <!-- Success Alert -->
  
    <!-- Form Content -->
    <div class="form-container shadow-lg bg-light p-4 rounded" style="max-width: 600px; margin: auto; box-shadow: 0 4px 15px rgba(0,0,0,0.2);">
        @if (session('success'))
        <div id="success-alert" class="alert alert-success fixed-top text-center" 
    style="z-index: 9999; top: 20px; left: 50%; transform: translateX(-50%); position: fixed;
    width: 80%; max-width: 500px; background-color: #884d4d; color: white; font-size: 16px; 
    padding: 15px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);">
    <button type="button" class="close" style="position: absolute; top: 5px; right: 10px; border: none; background: transparent; font-size: 20px;" onclick="document.getElementById('success-alert').style.display='none'">✖</button>
    {{ session('success') }}
</div>

    @endif
    
    
        <h4 class="fs-5 fw-semibold text-center mb-4">
            Title: {{ $job->title }}
        </h4>
        <form action="{{ route('apply.job') }}" method="POST" enctype="multipart/form-data">
            @csrf
    
            <h6 class="mb-3">Step <span id="step-number">1</span> of 3</h6>
            <div class="progress-bar bg-secondary rounded-pill mb-4" style="height: 8px;">
                <div id="progress" style="width: 33%; height: 100%;  border-radius: 10px;"></div>
            </div>
    
            <input type="hidden" name="job_id" value="{{ $job->id }}">
    
            <!-- Step 1 -->
            <!-- Step 1: Personal Details -->
<div class="form-step" id="step-1">
    <h6 class="mb-3">Step 1: Personal Details</h6>
    <div class="row">
        <div class="mb-3 col-md-6">
            <label for="full_name" class="form-label">Full Name</label>
            <input type="text" class="form-control" name="full_name" required placeholder="Enter your full name">
        </div>
        <div class="mb-3 col-md-6">
            <label for="email" class="form-label">Email Address</label>
            <input type="email" class="form-control" name="email" required placeholder="Enter your email">
        </div>
        <div class="mb-3 col-md-6">
            <label for="phone" class="form-label">Phone Number</label>
            <input type="tel" class="form-control" name="phone" required placeholder="Enter your phone number">
        </div>
        <div class="mb-3 col-md-6">
            <label for="experience" class="form-label">Experience (Years)</label>
            <input type="number" class="form-control" name="experience" required placeholder="e.g. 2">
        </div>
        <div class="mb-3 col-md-6">
            <label for="dob" class="form-label">Date of Birth</label>
            <input type="date" class="form-control" name="dob" required>
        </div>
        <div class="mb-3 col-md-6">
            <label for="gender" class="form-label">Gender</label>
            <select name="gender" class="form-control" required>
                <option value="">Select Gender</option>
                <option value="male">Male</option>
                <option value="female">Female</option>
                <option value="other">Other</option>
            </select>
        </div>
    </div>
</div>

<!-- Step 2: Job Details -->
<div class="form-step" id="step-2">
    <h6 class="mb-3">Step 2: Job Details</h6>
    <div class="row">
        <div class="mb-3 col-md-6">
            <label for="job_type" class="form-label">Job Type</label>
            <select name="job_type" class="form-control" required>
                <option value="">Select Job Type</option>
                <option value="full-time">Full-Time</option>
                <option value="part-time">Part-Time</option>
                <option value="remote">Remote</option>
                <option value="internship">Internship</option>
            </select>
        </div>
        <div class="mb-3 col-md-6">
            <label for="position" class="form-label">Position Applying For</label>
            <input type="text" class="form-control" name="position" required placeholder="e.g. Web Developer">
        </div>
        <div class="mb-3 col-md-6">
            <label for="availability" class="form-label">Availability to Start</label>
            <input type="date" class="form-control" name="availability" required>
        </div>
        <div class="mb-3 col-md-6">
            <label for="expected_salary" class="form-label">Expected Salary</label>
            <input type="number" class="form-control" name="expected_salary" placeholder="e.g. 50000">
        </div>
        <div class="mb-3 col-md-6">
            <label for="country" class="form-label">Country</label>
            <input type="text" class="form-control" name="country" required>
        </div>
        <div class="mb-3 col-md-6">
            <label for="city" class="form-label">City</label>
            <input type="text" class="form-control" name="city" required>
        </div>
    </div>
</div>

<!-- Step 3: Upload & Submit -->
<div class="form-step" id="step-3">
    <h6 class="mb-3">Step 3: Upload & Submit</h6>
    <div class="row">
        <div class="mb-3 col-md-6">
            <label for="cv" class="form-label">Attach CV</label>
            <input type="file" class="form-control" name="cv" accept=".pdf,.doc,.docx" required>
        </div>
        <div class="mb-3 col-md-6">
            <label for="linkedin" class="form-label">LinkedIn Profile (Optional)</label>
            <input type="url" class="form-control" name="linkedin" placeholder="https://linkedin.com/in/username">
        </div>
        <div class="mb-3 col-md-6">
            <label for="portfolio" class="form-label">Portfolio or Website (Optional)</label>
            <input type="url" class="form-control" name="portfolio" placeholder="https://yourportfolio.com">
        </div>
        <div class="mb-3 col-md-6">
            <label for="cover_letter" class="form-label">Cover Letter / Message</label>
            <textarea name="cover_letter" class="form-control" rows="4" placeholder="Why are you a good fit for this job?"></textarea>
        </div>
    </div>
</div>

    
            <!-- Navigation Buttons -->
            <div class="form-navigation mt-4 d-flex justify-content-between">
                <button type="button" id="prev-btn" class="btn " style="display: none;">Previous</button>
                <button type="button" id="next-btn" class="btn ">Next</button>
                <button type="submit" id="submit-btn" class="btn " style="display: none;">Submit</button>
            </div>
        </form>
    </div>
</div>

<!-- Bootstrap JS, Popper.js, and jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

<script>
    let currentStep = 1;
    const totalSteps = 3;

    function updateFormStep() {
        const progress = (currentStep / totalSteps) * 100;
        document.getElementById('progress').style.width = progress + '%';
        document.getElementById('step-number').textContent = currentStep;

        for (let i = 1; i <= totalSteps; i++) {
            document.getElementById('step-' + i).style.display = (i === currentStep) ? 'block' : 'none';
        }

        document.getElementById('prev-btn').style.display = (currentStep === 1) ? 'none' : 'inline-block';
        document.getElementById('next-btn').style.display = (currentStep === totalSteps) ? 'none' : 'inline-block';
        document.getElementById('submit-btn').style.display = (currentStep === totalSteps) ? 'inline-block' : 'none';
    }

    document.getElementById('next-btn').addEventListener('click', function () {
        if (currentStep < totalSteps) {
            currentStep++;
            updateFormStep();
        }
    });

    document.getElementById('prev-btn').addEventListener('click', function () {
        if (currentStep > 1) {
            currentStep--;
            updateFormStep();
        }
    });

    updateFormStep();
</script>
<script>
    const url = encodeURIComponent(window.location.href);
    const text = encodeURIComponent("Check this out!");

    function shareOnLinkedIn() {
        window.open(`https://www.linkedin.com/shareArticle?mini=true&url=${url}`, '_blank');
    }

    function shareOnTwitter() {
        window.open(`https://twitter.com/intent/tweet?url=${url}&text=${text}`, '_blank');
    }

    function shareOnWhatsApp() {
        window.open(`https://wa.me/?text=${text}%20${url}`, '_blank');
    }

    function shareOnFacebook() {
        window.open(`https://www.facebook.com/sharer/sharer.php?u=${url}`, '_blank');
    }
</script>