<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $blog->title }}</title>
    <link rel="icon" href="{{ asset('images/Logo3.PNG') }}" type="image/png">
    
    <!-- Styles -->
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    <link rel="stylesheet" href="{{ asset('css/Blog.css') }}">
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

    <div class="blog-banner">
        <img src="{{ asset('/images/onalo all banner-03.jpg') }}" alt="Blog Banner">
    </div>

    <div class="m-5">
        <h2>{{ $blog->title }}</h2>
        <p><strong>Author:</strong> {{ $blog->author }}</p>
        <p><strong>Published:</strong> {{ $blog->published_at }}</p>
        <img src="{{ asset($blog->image) }}" class="img-fluid rounded my-3" width="300">
        <p>{{ $blog->description }}</p>
    
        <!-- Comment Section -->
        <div class="mt-5">
            <h4>Comments</h4>
    
            <!-- Display Comments -->
            @if ($blog->comments && count($blog->comments) > 0)
    @foreach($blog->comments as $comment)
        <div class="border p-3 rounded my-2">
            <strong>{{ $comment->name }}</strong>
            <small class="text-muted"> | {{ $comment->created_at->format('F d, Y') }}</small>
            <p class="mt-2">{{ $comment->message }}</p>
        </div>
    @endforeach
@else
    <p>No comments yet. Be the first to comment!</p>
@endif

    
            <!-- Add Comment Form -->
            <div class="mt-5">
                <h5>Leave a Comment</h5>
                <form action="{{ route('comments.store', $blog->id) }}" method="POST">
                    @csrf
                    <div class="mb-3">
                        <input type="text" name="name" class="form-control" placeholder="Your Name" required>
                    </div>
                    <div class="mb-3">
                        <input type="email" name="email" class="form-control" placeholder="Your Email" required>
                    </div>
                    <div class="mb-3">
                        <textarea name="message" class="form-control" rows="3" placeholder="Your Comment" required></textarea>
                    </div>
                    <button type="submit" class="btn text-light" style="background-color: maroon">Submit Comment</button>
                </form>
            </div>
        </div>
    </div>
    




    @include('include.footer')

</body>
</html>
