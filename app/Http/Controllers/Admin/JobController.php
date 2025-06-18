<?php

namespace App\Http\Controllers\Admin;

use App\Models\Job;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class JobController extends Controller
{
    public function create()
    {
        return view('admin.jobs.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'company' => 'required|string|max:255',
            'description' => 'required|string',
            'salary' => 'required|numeric',
            'location' => 'required|string|max:255',
            'job_type' => 'required|string|in:FULL_TIME,PART_TIME,CONTRACT',
            'employer_logo' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
            'side_banner_image' => 'required|image|mimes:jpeg,png,jpg|max:2048',
        ]);

        // Upload employer logo
        $logoPath = null;
        if ($request->hasFile('employer_logo')) {
            $fileName = uniqid() . '.' . $request->file('employer_logo')->getClientOriginalExtension();
            $path = public_path('images');
            $request->file('employer_logo')->move($path, $fileName);
            $logoPath = 'images/' . $fileName;
        }

        // Upload side banner
        $sideBannerPath = null;
        if ($request->hasFile('side_banner_image')) {
            $bannerName = uniqid() . '_banner.' . $request->file('side_banner_image')->getClientOriginalExtension();
            $bannerPath = public_path('images');
            $request->file('side_banner_image')->move($bannerPath, $bannerName);
            $sideBannerPath = 'images/' . $bannerName;
        }

        Job::create([
            'title' => $request->input('title'),
            'company' => $request->input('company'),
            'description' => $request->input('description'),
            'salary' => $request->input('salary'),
            'location' => $request->input('location'),
            'job_type' => $request->input('job_type'),
            'employer_logo' => $logoPath,
            'side_banner_image' => $sideBannerPath,
        ]);

        return redirect()->route('admin.jobs.index')->with('success', 'Job added successfully!');
    }

    public function index()
    {
        $jobs = Job::all();
        return view('admin.jobs.index', compact('jobs'));
    }

    public function edit($id)
    {
        $job = Job::findOrFail($id);
        return view('admin.jobs.edit', compact('job'));
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'company' => 'required|string|max:255',
            'description' => 'required|string',
            'salary' => 'required|numeric',
            'location' => 'required|string|max:255',
            'job_type' => 'required|string|in:FULL_TIME,PART_TIME,CONTRACT',
            'employer_logo' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
            'side_banner_image' => 'nullable|image|mimes:jpeg,png,jpg,avif',
        ]);

        $job = Job::findOrFail($id);

        // Update employer logo
        if ($request->hasFile('employer_logo')) {
            if ($job->employer_logo && file_exists(public_path($job->employer_logo))) {
                unlink(public_path($job->employer_logo));
            }

            $fileName = uniqid() . '.' . $request->file('employer_logo')->getClientOriginalExtension();
            $path = public_path('images');
            $request->file('employer_logo')->move($path, $fileName);
            $logoPath = 'images/' . $fileName;
        } else {
            $logoPath = $job->employer_logo;
        }

        // Update side banner image
        if ($request->hasFile('side_banner_image')) {
            if ($job->side_banner_image && file_exists(public_path($job->side_banner_image))) {
                unlink(public_path($job->side_banner_image));
            }

            $bannerName = uniqid() . '_banner.' . $request->file('side_banner_image')->getClientOriginalExtension();
            $bannerPath = public_path('images');
            $request->file('side_banner_image')->move($bannerPath, $bannerName);
            $sideBannerPath = 'images/' . $bannerName;
        } else {
            $sideBannerPath = $job->side_banner_image;
        }

        $job->update([
            'title' => $request->input('title'),
            'company' => $request->input('company'),
            'description' => $request->input('description'),
            'salary' => $request->input('salary'),
            'location' => $request->input('location'),
            'job_type' => $request->input('job_type'),
            'employer_logo' => $logoPath,
            'side_banner_image' => $sideBannerPath,
        ]);

        return redirect()->route('admin.jobs.index')->with('success', 'Job updated successfully!');
    }

    public function destroy($id)
    {
        $job = Job::findOrFail($id);

        if ($job->employer_logo && file_exists(public_path($job->employer_logo))) {
            unlink(public_path($job->employer_logo));
        }

        if ($job->side_banner_image && file_exists(public_path($job->side_banner_image))) {
            unlink(public_path($job->side_banner_image));
        }

        $job->delete();

        return redirect()->route('admin.jobs.index')->with('success', 'Job deleted successfully!');
    }

    public function show()
    {
        $jobs = Job::all();
        return view('career', compact('jobs'));
    }

    public function detail($id)
    {
        $job = Job::findOrFail($id);
        return view('job_detail', compact('job'));
    }
}
