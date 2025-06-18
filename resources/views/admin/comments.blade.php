@include('admin.header')

<div class="container mt-5">
    <h2>All Blog Comments</h2>

    @foreach($comments as $comment)
        <div class="border p-3 rounded my-3">
            <div class="d-flex justify-content-between">
                <div>
                    <strong>{{ $comment->name }}</strong> 
                    <small class="text-muted">on Blog ID #{{ $comment->blog_id }}</small>
                </div>
                <form action="{{ route('comments.delete', $comment->id) }}" method="POST" onsubmit="return confirm('Delete this comment?')">
                    @csrf
                    @method('DELETE')
                    <button class="btn btn-sm btn-danger text-light">Delete</button>
                </form>
            </div>

            <p class="mt-2">{{ $comment->message }}</p>

            @if($comment->blog && $comment->blog->image)
                <img src="{{ asset($comment->blog->image) }}" alt="Blog Image" class="img-thumbnail mt-2" width="150">
            @endif
        </div>
    @endforeach
</div>

@include('admin.footer')
