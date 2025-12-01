<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\MilitaryDiscountForm;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Storage;

class MilitaryDiscountFormController extends Controller
{
    public function store(Request $request)
    {
        $data = $request->validate([
            'fname' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'countrycode' => 'nullable|string|max:10',
            'phone' => 'required|string|max:20',
            'statusproof' => 'nullable|file|mimes:jpg,jpeg,png,pdf|max:2048',
            'plan' => 'nullable|string|max:255',
            'cat' => 'nullable|string|max:255',
            'concent' => 'required|boolean',
            'terms' => 'required|boolean',
            'family' => 'nullable|array',
            'family.*.famname' => 'required|string|max:255',
            'family.*.famemail' => 'required|email|max:255',
            'family.*.famphone' => 'required|string|max:20',
            'family.*.famrelation' => 'required|string|max:255',
        ]);

        // Handle file upload
        if ($request->hasFile('statusproof')) {
            $path = $request->file('statusproof')->store('military_proofs', 'public');
            $data['statusproof'] = $path;
        }

        // Save form
        $form = MilitaryDiscountForm::create($data);

        // Send emails
        $adminEmail = config('mail.admin_address', 'support@zoikomobile.com');
        
        // Applicant email
        Mail::raw("Dear {$form->fname},\n\nThank you for submitting your Military & Veterans Discount form.\nWe will review your details and get back to you soon.\n\n- Zoiko Mobile Team", function ($message) use ($form) {
            $message->to($form->email)
                ->subject('Your Military Discount Form Submission');
        });

        // Admin email
        Mail::raw("New Military & Veterans Discount Application:\n\nName: {$form->fname}\nEmail: {$form->email}\nPhone: {$form->phone}\n\nCheck Filament panel for full details.", function ($message) use ($adminEmail) {
            $message->to($adminEmail)
                ->subject('New Military Discount Form Submission');
        });

        return response()->json([
            'success' => true,
            'message' => 'Form submitted successfully.',
            'data' => $form,
        ], 201);
    }
}
