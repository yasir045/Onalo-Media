<?php

namespace App\Http\Controllers;

use App\Models\Message;
use App\Models\JobApplication;
use App\Models\Blog;
use App\Models\Team;
use App\Models\Job;
use App\Models\Visit;
use App\Mail\AdminReplyMail;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;

class MessageController extends Controller
{
    public function create()
    {
        return view('contactUs'); 
    }

    public function store(Request $request)
    {
        
        $validated = $request->validate([
            'first_name' => 'required|string',
            'last_name' => 'required|string',
            'email' => 'required|email',
            'phone' => 'required|string',
            'country' => 'required|string',
            'message' => 'required|string',
        ]);

        
        Message::create($validated);

        
        return back()->with('success', 'Your message has been sent.');
    }

    public function index()
    {
        
        $messages = Message::all(); 
        return view('admin.messages', compact('messages')); // Show all messages in the admin panel
    }

    public function reply(Request $request, Message $message)
    {
        
        $validated = $request->validate([
            'reply' => 'required|string',
        ]);

        
        $message->update([
            'reply' => $validated['reply'],
        ]);

        
        try {
            Mail::to($message->email)->send(new AdminReplyMail($message, $validated['reply']));
            return back()->with('success', 'Reply sent successfully.');
        } catch (\Exception $e) {
            
            return back()->with('error', 'Failed to send the email. Please try again.');
        }
    }

    public function showDashboard()
    {
        
        $totalMessages = Message::count();
        $applicationsCount = JobApplication::count();
        $totalBlogs = Blog::count();
        $totalTeamMembers = Team::count();
        $totalJobs = Job::count();

        
        Visit::create([
            'page' => '/',  
        ]);
        $totalVisits = Visit::count();

        return view('admin.dashboard', compact('totalMessages', 'applicationsCount', 'totalBlogs', 'totalTeamMembers', 'totalJobs', 'totalVisits'));
    }

    public function destroy(Message $message)
    {
        
        $message->delete();
        return back()->with('success', 'Message deleted successfully.');
    }
}
