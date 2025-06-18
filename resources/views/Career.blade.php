<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Career</title>
<link rel="icon" href="{{ asset('images/Logo3.PNG') }}" type="image/png">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <!-- Styles -->
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Scripts -->
    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>

        
        <style>
            .btn {
                background-color: maroon;
                border: none;
                width: 200px
            }
            
            .btn:hover {
                background-color: #660c03;
            }
    
            .shadow-lg {
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            }
    
            .badge {
                display: inline-flex;
                align-items: center;
                padding: 0.5rem 1rem;
            }
    
            .badge img {
                width: 16px;
                height: 16px;
            }
        </style>
        
</head>

<body>
    
   @include('include.header')
            <!-- Hero Section -->
            @if (session('success'))
            <div id="success-alert" class="alert alert-success fixed-top text-center" style="z-index: 9999; top: 20px; left: 50%; transform: translateX(-50%); position: relative;">
                <button type="button" class="close" style="position: absolute; top: 5px; right: 10px; border: none; background: transparent; font-size: 20px;" onclick="document.getElementById('success-alert').style.display='none'">✖</button>
                {{ session('success') }}
            </div>
        @endif
        
        
        <div class="service-banner">
            <img src="../images/onalo all banner-05.jpg" alt="" style="width:100%;">
          </div>
                    {{-- <p class="highlighted-text" data-aos="fade-right" data-aos-duration="1000">Start Your Journey with us – Apply Now for Open Positions</p>
                    <div class="input-container" data-aos="fade-right" data-aos-duration="1000" data-aos-delay="100">
                        <input type="text" placeholder="Your Web URL" class="url-input" />
                        <button class="analyze-button">
                            <p class="analyze-text">Analyze Website</p>
                            <p class="analyze-text-mobile">Analyze</p>
                            <svg xmlns="http://www.w3.org/2000/svg" class="arrow-icon" viewBox="0 0 20 20"
                                fill="currentColor">
                                <path fill-rule="evenodd"
                                    d="M10.293 15.707a1 1 0 010-1.414L13.586 11H4a1 1 0 110-2h9.586l-3.293-3.293a1 1 0 111.414-1.414l5 5a1 1 0 010 1.414l-5 5a1 1 0 01-1.414 0z"
                                    clip-rule="evenodd" />
                            </svg>
                        </button>
                    </div> --}}
                </div>
                <!-- Navigation Buttons -->
                
            </div>
            <h1 class="text-center mt-5">Featured Jobs</h1>
          

           


            <div class="m-5">
                <div class="row justify-content-center">
                    <div class="col-12">
                        @foreach ($jobs as $job)
                        <div class="card d-flex flex-sm-column flex-lg-row align-items-sm-center align-items-lg-center shadow-lg mb-4 rounded-3 p-3" style="background-color: white; max-width: 100%; width: 100%;">
                            
                            <!-- Employer Logo -->
                            <div class="employer-logo d-flex flex-column align-items-center justify-content-center me-lg-4 mb-sm-3 mb-lg-0"  data-bs-toggle="modal" data-bs-target="#applyModal{{ $job->id }}">
                                <img alt="Employer Logo" loading="lazy" width="50" height="50" decoding="async" src="{{ $job->employer_logo ?? 'default-logo.png' }}"/>
                            </div>
            
                            <!-- Job Information -->
                            <div class="job-info w-100">
                                <ul class="job-taglist list-unstyled mb-2 text-center text-lg-start">
                                    <li><a class="fs-14 text-dark" href="/company/{{ $job->company }}">{{ $job->company }}</a></li>
                                </ul>
                                <div class="d-flex flex-wrap align-items-center justify-content-center justify-content-lg-start mb-2">
                                    <h3 class="fs-5 fw-semibold text-dark mb-0 me-5 text-center text-lg-start">
                                        <a href="/job/{{ $job->id }}" class="text-decoration-none">{{ $job->title }}</a>
                                    </h3>
                                    
            
                                    <!-- Badges for Featured, Full-time, etc. -->
                                    <div class="d-flex flex-wrap justify-content-center justify-content-lg-start mt-sm-2">
                                        {{-- <span class="badge text-white pill me-2 mb-2" style="background-color: #8a2be2;">
                                            <i class="bi bi-star me-1"></i> Featured
                                        </span> --}}
                                        <span class="badge text-white rounded-pill me-2 mb-2" style="background-color: #37c480;">
                                            <i class="bi bi-clock me-1"></i> {{ strtoupper($job->job_type) }}
                                        </span>
                                        <span class="badge text-white rounded-pill me-2 mb-2" style="background-color: #d852c2;">
                                            <i class="bi bi-person-lines-fill me-1"></i> New Position
                                        </span>
                                        <span class="badge text-white rounded-pill mb-2" style="background-color: #d67659;">
                                            <i class="bi bi-person-check me-1"></i> 1 applicant
                                        </span>
                                        <span class="badge text-white rounded-pill mb-2" style="background-color: #32d8b4; margin-left: 10px;">
                                            <i class="bi bi-person-check me-1"></i>
                                            <a data-bs-toggle="modal"
                                               href="#descModal{{ $job->id }}"
                                               role="button"
                                               class="text-white text-decoration-none">
                                                View Job Details
                                            </a>
                                        </span>
                                        
                                        
                                        <!-- Job Detail Toggle Button -->


<!-- Job Detail Collapse Section -->
<!-- Job Description Modal -->
<div class="modal fade" id="descModal{{ $job->id }}" tabindex="-1" aria-labelledby="descModalLabel{{ $job->id }}" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="descModalLabel{{ $job->id }}">Job Description - {{ $job->title }}</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>{{ $job->description ?? 'No description available.' }}</p>
            </div>
            <div class="job-action d-flex align-items-center justify-content-center mb-5">
                <a href="/job/{{ $job->id }}">
    <button class="btn text-white py-2 px-4 rounded-5 w-lg-auto">
        Apply Now
    </button>
</a>

            </div>
        </div>
    </div>
</div>

                                    </div>
                                </div>
            
                                <!-- Job Meta Info -->
                                <div class="job-desc-meta list-unstyled d-flex flex-wrap justify-content-center">
                                    <span class="fs-14 text-dark me-4"><i class="bi bi-geo-alt"></i> {{ $job->location }}</span>
                                    <span class="fs-14 text-dark me-4"><i class="bi bi-calendar"></i> {{ $job->created_at->format('Y-m-d') }}</span>
                                    {{-- <span class="fs-14 text-dark"><i class="bi bi-currency-dollar"></i> {{ number_format($job->salary) }} / Month</span> --}}
                                </div>
                                
                            </div>
                            
            
                            <!-- Job Action (Apply Now Button) -->
                            <div class="job-action d-flex align-items-center justify-content-center justify-content-lg-end mt-sm-3 mt-lg-0">
                                 <a href="/job/{{ $job->id }}">
    <button class="btn text-white py-2 px-4 rounded-5 w-lg-auto">
        Apply Now
    </button>
</a>

                            </div>
                            
                        </div>
                        @endforeach
                    </div>
                </div>
            </div>
            

            
            <!-- Modal for Apply Now -->
            @foreach ($jobs as $job)
<!-- Apply Now Modal -->
<div class="modal fade" id="applyModal{{ $job->id }}" tabindex="-1" aria-labelledby="applyModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="applyModalLabel">Apply for {{ $job->title }}</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form action="{{ route('apply.job') }}" method="POST" enctype="multipart/form-data">
                    @csrf
                    <input type="hidden" name="job_id" value="{{ $job->id }}">

                    <div class="mb-3">
                        <label for="fullName" class="form-label">Full Name</label>
                        <input type="text" class="form-control" name="full_name" required placeholder="Enter your full name">
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">Email Address</label>
                        <input type="email" class="form-control" name="email" required placeholder="Enter your email">
                    </div>

                    <div class="mb-3">
                        <label for="phone" class="form-label">Phone Number</label>
                        <input type="tel" class="form-control" name="phone" required placeholder="Enter your phone number">
                    </div>

                    <div class="mb-3">
                        <label for="cv" class="form-label">Attach CV</label>
                        <input type="file" class="form-control" name="cv" required>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        <button class="btn text-white py-2 px-4 rounded-3" data-bs-toggle="modal" data-bs-target="#applyModal{{ $job->id }}">
                        Apply Now
                    </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
@endforeach

            
            <!-- Add Bootstrap's JS and CSS for modal functionality -->
            <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>
            
              

@include('include.footer')
