
    @include('admin.header')

  
    <div class="m-5">
        <h2>{{ $blog->title }}</h2>
        <p><strong>Author:</strong> {{ $blog->author }}</p>
        <p><strong>Published:</strong> {{ $blog->published_at }}</p>
        <img src="{{ asset($blog->image) }}" class="img-fluid rounded my-3" width="300">
        <p>{{ $blog->description }}</p>
    
        <!-- Comment Section -->
        <div class="mt-5">
            <h4>All Comments</h4>
    
            <!-- Display Comments -->
          
            @foreach($blog->comments as $comment)
            <div class="border p-3 rounded my-2">
                <strong>{{ $comment->name }}</strong>
                <small class="text-muted"> | {{ $comment->created_at->format('F d, Y') }}</small>
                <p class="mt-2">{{ $comment->message }}</p>
        
                <form action="{{ route('comments.delete', $comment->id) }}" method="POST" onsubmit="return confirm('Are you sure you want to delete this comment?');">
                    @csrf
                    @method('DELETE')
                    <button type="submit" class="btn btn-sm btn-danger text-light">Delete</button>
                </form>
            </div>
        @endforeach
        
            
        </div>
    </div>
    




    @include('admin.footer')


