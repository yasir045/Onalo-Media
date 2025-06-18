<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\Admin\CardController;
use App\Http\Controllers\UserBlogController;
use App\Http\Controllers\Admin\ContactController;
use App\Http\Controllers\MessageController;
use App\Http\Controllers\JobApplicationController;
use App\Http\Controllers\Admin\JobController;
use App\Http\Controllers\CommentController;
use App\Http\Controllers\TeamController;
use Illuminate\Support\Facades\Route;



Route::get('/', function () {
    return view('home');
});

Route::get('/about', function () {
    return view('about-us');
});

Route::get('/blog', function () {
    return view('blog');
});

Route::get('/career', function () {
    return view('career');
});

Route::get('/job/{id}', [JobController::class, 'detail'])->name('job.detail');


Route::get('/privacy-policy', function () {
    return view('privacy-policy');
});

Route::get('/cookies', function () {
    return view('cookies');
});


Route::get('/contact', function () {
    return view('contactus');
});

Route::get('/terms-&-conditions', function () {
    return view('terms-conditions');
});

Route::get('/printmedia', function () {
    return view('printmedia');
});

Route::get('/digitalmedia', function () {
    return view('digitalmedia');
});

Route::get('/services', function () {
    return view('servicedetailPage');
})->name('services');

Route::get('/services-SMM', function () {
    return view('smm');
})->name('smm');

Route::get('/services-SEO', function () {
    return view('seo');
})->name('seo');


Route::get('/services-PPCA', function () {
    return view('ppca');
})->name('ppca');

Route::get('/services-Content-Marketing', function () {
    return view('cm');
})->name('cm');

Route::get('/services-PAS', function () {
    return view('pas');
})->name('pas');

Route::get('/services-CPB', function () {
    return view('cpb');
})->name('cpb');

Route::get('/services-MNA', function () {
    return view('mna');
})->name('mna');

Route::get('/services-PMP', function () {
    return view('pmp');
})->name('pmp');

// Authentication Routes
Route::get('/register', [AuthController::class, 'showRegister'])->name('register');
Route::post('/register', [AuthController::class, 'register']);

Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
Route::post('/login', [AuthController::class, 'login']);

Route::get('/logout', [AuthController::class, 'logout'])->name('logout')->middleware('auth');




Route::get('/admin', [DashboardController::class, 'index'])
    ->name('admin.dashboard')
    ->middleware('auth');

    Route::get('/get-blog/{id}', function ($id) {
        $blog = \App\Models\Blog::find($id);
        return response()->json($blog);
    });
    
    
    Route::get('user', [DashboardController::class, 'user'])->name('admin.user');
    

    
        Route::get('admin/blogs', [DashboardController::class, 'blog'])->name('admin.blogs.blog');
        Route::get('admin/blogs/create', [DashboardController::class, 'create'])->name('admin.blogs.create');
        Route::get('/admin/blogs/{id}', [DashboardController::class, 'show'])->name('admin.blogs.show');
        Route::post('admin/blogs/create', [DashboardController::class, 'store'])->name('admin.blogs.store');
        Route::get('admin/blogs/edit/{blog}', [DashboardController::class, 'edit'])->name('admin.blogs.edit');
        Route::put('admin/blogs/{blog}/update', [DashboardController::class, 'update'])->name('admin.blogs.update');
        Route::delete('admin/blogs/{blog}', [DashboardController::class, 'destroy'])->name('admin.blogs.destroy');
        Route::delete('/comments/{id}', [DashboardController::class, 'delete'])->name('comments.delete');

    

    // Route to display all blogs
Route::get('/blog', [UserBlogController::class, 'index'])->name('user.blogs.index');
Route::get('/getBlogDetails/{id}', [UserBlogController::class, 'getBlogDetails']);

// Route to show a single blog post
Route::get('/blog/{id}', [UserBlogController::class, 'show'])->name('user.blogDetail');



// Routes for Home and About Us
Route::get('/admin/home', [CardController::class, 'indexHome'])->name('admin.home');
Route::get('/admin/about', [CardController::class, 'indexAbout'])->name('admin.about');

// Existing routes for Print and Digital Media
Route::get('/admin/printmedia', [CardController::class, 'indexPrintMedia'])->name('admin.printmedia');
Route::get('/admin/digitalmedia', [CardController::class, 'indexDigitalMedia'])->name('admin.digitalmedia');

// Routes for Create, Edit, Update, and Delete Cards
Route::get('/admin/create-card', [CardController::class, 'create'])->name('admin.cards.create');
Route::post('/admin/cards/store', [CardController::class, 'store'])->name('admin.cards.store');
Route::get('/admin/cards/{id}/edit', [CardController::class, 'edit'])->name('admin.cards.edit');
Route::put('/admin/cards/{id}', [CardController::class, 'update'])->name('admin.cards.update');
Route::delete('/admin/cards/{id}', [CardController::class, 'destroy'])->name('admin.cards.destroy');




Route::get('/printmedia', [UserBlogController::class, 'indexPrintMedia'])->name('user.printmedia');
Route::get('/digitalmedia', [UserBlogController::class, 'indexDigitalMedia'])->name('user.digitalmedia');


Route::middleware(['auth'])->group(function () {
    Route::get('/admin/contact/edit', [ContactController::class, 'edit'])->name('admin.contact.edit');
    Route::post('/admin/contact/update', [ContactController::class, 'update'])->name('admin.contact.update');
    Route::get('/admin/contact', [ContactController::class, 'index'])->name('admin.contact.index');
    Route::get('/admin/contact/create', [ContactController::class, 'create'])->name('admin.contact.create');
    Route::post('/admin/contact/store', [ContactController::class, 'store'])->name('admin.contact.store');

});



Route::get('/contact', [MessageController::class, 'create']); // For showing the form
Route::post('/contact', [MessageController::class, 'store']); // For form submission
Route::post('/', [MessageController::class, 'store'])->name('home.contact');
Route::get('/admin/messages', [MessageController::class, 'index'])->name('admin.messages')->middleware('auth');
Route::post('/admin/messages/{message}/reply', [MessageController::class, 'reply'])->middleware('auth');
Route::get('/admin', [MessageController::class, 'showDashboard'])->name('admin.dashboard');
Route::delete('/admin/messages/{message}', [MessageController::class, 'destroy'])->name('admin.messages.destroy');



Route::get('/', [TeamController::class, 'home'])->name('/home');
Route::get('/about', [TeamController::class, 'about'])->name('about');
Route::get('/printmedia', [TeamController::class, 'printmedia'])->name('printmedia');
Route::get('/digitalmedia', [TeamController::class, 'digitalmedia'])->name('digitalmedia');
Route::get('admin/team', [TeamController::class, 'index'])->name('teams.index'); 
Route::get('admin/team/create', [TeamController::class, 'create'])->name('teams.create'); 
Route::post('admin/team', [TeamController::class, 'store'])->name('teams.store'); 
Route::get('admin/team/{team}/edit', [TeamController::class, 'edit'])->name('teams.edit'); 
Route::put('admin/team/{team}', [TeamController::class, 'update'])->name('teams.update'); 
Route::delete('admin/teams/{team}', [TeamController::class, 'destroy'])->name('teams.destroy');


Route::prefix('admin')->name('admin.')->middleware('auth')->group(function () {
    Route::get('jobs', [JobController::class, 'index'])->name('jobs.index');
    Route::get('jobs/create', [JobController::class, 'create'])->name('jobs.create');
    Route::post('jobs', [JobController::class, 'store'])->name('jobs.store');
    Route::get('jobs/{job}', [JobController::class, 'show'])->name('jobs.show');
    Route::get('jobs/{job}/edit', [JobController::class, 'edit'])->name('jobs.edit');
    Route::put('jobs/{job}', [JobController::class, 'update'])->name('jobs.update');
    Route::delete('jobs/{job}', [JobController::class, 'destroy'])->name('jobs.destroy');
});

Route::get('/career', [JobController::class, 'show'])->name('jobs.show');
Route::post('/career', [JobApplicationController::class, 'store'])->name('apply.job');
Route::get('/admin/applications', [JobApplicationController::class, 'index'])->name('jobs.applications')->middleware('auth');
Route::delete('applications/{id}', [JobApplicationController::class, 'destroy'])->name('applications.destroy');


Route::post('/blog/{id}/comment', [CommentController::class, 'store'])->name('comments.store');
Route::get('/blogs/{id}', [CommentController::class, 'show'])->name('blogs.show');
Route::get('/admin/comments', [CommentController::class, 'index'])->name('admin.comments');
