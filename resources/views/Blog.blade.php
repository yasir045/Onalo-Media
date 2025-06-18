<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blogs</title>

    <link rel="icon" href="{{ asset('images/Logo3.PNG') }}" type="image/png">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    <link rel="stylesheet" href="{{ asset('css/Blog.css') }}">
    <link rel="stylesheet" href="https://unpkg.com/aos@next/dist/aos.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <style>
       
        .featured-blog-section img {
            max-height: 350px;
            object-fit: cover;
        }

        .blog-meta i {
            margin-right: 4px;
            color: #900;
        }


        .row-wrapper {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: space-between;
            margin: 40px auto;
            padding: 0 15px;
        }

        .blog-card {
            flex: 0 1 calc(33.333% - 20px);
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 15px;
            background-color: #fff;
            border-radius: 10px;
        }

        .blog-image {
            width: 100%;
            height: auto;
            border-radius: 8px;
        }

        @media (max-width: 992px) {
            .blog-card {
                flex: 0 1 calc(50% - 20px);
            }
        }

        @media (max-width: 600px) {
            .blog-card {
                flex: 0 1 100%;
            }
        }
    </style>
</head>

<body>

    @include('include.header')

    <!-- Hero Section -->
  

    <!-- Banner -->
    <div class="blog-banner">
        <img src="../images/onalo all banner-03.jpg" alt="Blog Banner">
    </div>

    <!-- Featured Blog -->
    @if($blogs->count())
        @php $featured = $blogs->first(); @endphp
        <section class="featured-blog-section container my-5" id="latest-blogs">
            <div class="row align-items-center" data-aos="fade-up">
                <div class="col-md-6">
                    <img src="{{ asset($featured->image) }}" alt="Featured Blog" class="img-fluid rounded shadow">
                </div>
                <div class="col-md-6 mt-4 mt-md-0">
                    <span class="badge bg-danger mb-2">Latest</span>
                    <h2 class="fw-bold">{{ $featured->title }}</h2>
                    <p class="text-muted small mb-2">By {{ $featured->author }} | {{ \Carbon\Carbon::parse($featured->published_at)->format('F d, Y') }}</p>
                    <p>{{ Str::limit($featured->description, 200) }}</p>
                    <a href="{{ route('blogs.show', $featured->id) }}" class="btn btn-outline-danger mt-2">Read More</a>
                </div>
            </div>
        </section>
    @endif

    <!-- Category Filters -->
   <div class="container my-5">
    <div class="text-center mb-4" data-aos="fade-up">
        <h3 class="fw-bold">Did You Know?</h3>
        <p class="text-muted">Some quick stats from our blogging journey.</p>
    </div>
    <div class="row text-center" data-aos="fade-up" data-aos-delay="200">
        <div class="col-md-4">
            <h1 class="text-danger">+{{ $blogs->count() }}</h1>
            <p>Blogs Published</p>
        </div>
        <div class="col-md-4">
            <h1 class="text-danger">10k+</h1>
            <p>Total Views</p>
        </div>
        <div class="col-md-4">
            <h1 class="text-danger">5</h1>
            <p>Writers Contributing</p>
        </div>
    </div>
</div>

    <!-- Blog Cards -->
    <div class="container">
        <div class="custom-blog-container text-center mb-4">
                    <span class="custom-blog-badge" data-aos="fade-left" data-aos-duration="1000" style="width:120px;">OUR BLOG</span>
                    <h2 class="custom-blog-heading">Our Latest Articles & Blog</h2>
                </div>
            
                <div class="d-flex flex-wrap gap-3 justify-content-center">
                    @foreach($blogs as $blog)
                    <div class="card shadow-sm border-0" style="width: 350px;">
                        <img src="{{ asset($blog->image) }}" alt="Blog Image" class="card-img-top">
                        <div class="card-body text-center">
                            <div class="text-muted mb-2">
                                <span class="fw-bold">{{ $blog->author }}</span> | 
                                <span>{{ \Carbon\Carbon::parse($blog->published_at)->format('F d, Y') }}</span>
                            </div>
                            <h5 class="card-title">{{ $blog->title }}</h5>
                            <a href="{{ route('blogs.show', $blog->id) }}" class="btn text-light" style="background-color: maroon">Read More</a>
                        </div>
                    </div>
                    @endforeach
                </div>
    </div>

     <section class="text-center py-5" style="background: linear-gradient(135deg, #fafafa, #f0f0f0);">
    <div class="container" data-aos="fade-up">
        <div class="mb-4">
            <h2 class="fw-bold" style="color: maroon;">Inspire. Write. Repeat.</h2>
            <hr class="mx-auto my-3" style="width: 80px; height: 3px; background-color: maroon; border: none;">
        </div>

        <blockquote class="blockquote mx-auto" style="max-width: 700px;">
            <p class="mb-3 fs-4 fst-italic">"Content is the atomic particle of all digital marketing."</p>
           
        </blockquote>

        <p class="text-muted mt-4" style="max-width: 600px; margin: 0 auto;">
            We believe that great content shapes trust, drives engagement, and transforms ideas into action.
            Every blog we write is a step towards inspiring our readers and empowering their journey.
        </p>
    </div>
</section>
    <!-- Recent Posts -->
    <div class="component-section recent-posts m-5" data-aos="fade-left" data-aos-duration="1000" data-aos-delay="200">
        <h3>Recent Posts</h3>
        @foreach($blogs as $recent)
            <a href="{{ route('blogs.show', $recent->id) }}" class="text-decoration-none text-danger">
                <div class="post d-flex mb-3">
                    <img src="{{ asset($recent->image) }}" alt="{{ $recent->title }}"
                        style="width: 70px; height: 70px; object-fit: cover; border-radius: 5px; margin-right: 10px;">
                    <div>
                        <span style="font-size: 0.85rem; color: #777;">
                            {{ \Carbon\Carbon::parse($recent->published_at)->format('F d, Y') }}
                        </span>
                        <p style="margin: 0; font-weight: 500;">
                            {{ Str::limit($recent->title, 50) }}
                        </p>
                    </div>
                </div>
            </a>
        @endforeach
    </div>

    <!-- Quote Footer -->



    <!-- Footer -->
    @include('include.footer')

    <!-- AOS Animation -->
    <script src="https://unpkg.com/aos@next/dist/aos.js"></script>
    <script>
        AOS.init();
    </script>

</body>

</html>
