<?php

namespace App\Http\Controllers;
use App\Models\Comment;
use App\Models\Blog;
use Illuminate\Http\Request;

class CommentController extends Controller
{
    public function store(Request $request, $blogId)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email',
            'message' => 'required|string',
        ]);

        Comment::create([
            'blog_id' => $blogId,
            'name' => $request->name,
            'email' => $request->email,
            'message' => $request->message,
        ]);

        return redirect()->back()->with('success', 'Comment added successfully!');
    }
    public function show($id) {
        $blog = Blog::with('comments')->findOrFail($id);
        
        return view('.blogs.show', compact('blog'));
    }

   

public function index()
{
    // Load all comments with their related blog
    $comments = Comment::with('blog')->latest()->get();
    
    return view('admin.comments', compact('comments'));
}

}
