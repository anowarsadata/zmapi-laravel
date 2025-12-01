<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\StudentDiscountForm;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Storage;

class StudentDiscountFormController extends Controller
{
    public function store(Request $request)
    {
        $data = $request->validate([
            'fname' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'countrycode' => 'nullable|string|max:10',
            'phone' => 'required|string|max:20',
            'statusproof' => 'nullable|file|mimes:jpg,jpeg,png,pdf|max:2048',
            'school' => 'required|string|max:255',
            'yos' => 'required|date',
            'keepnumber' => 'required|string|max:50',
            'plan' => 'required|string|max:50',
            'cat' => 'required|string|max:50',
            'concent' => 'required|boolean',
            'terms' => 'required|boolean',
        ]);

        // Store uploaded file
        if ($request->hasFile('statusproof')) {
            $data['statusproof'] = $request->file('statusproof')->store('student_ids', 'public');
        }

        // Save form to DB
        $form = StudentDiscountForm::create($data);

        // Send email to admin
        Mail::send('emails.student_discount_admin', ['data' => $data], function ($message) use ($data) {
            $message->to('support@zoikomobile.com') // admin email
                    ->subject('🎓 New Student Discount Application from ' . $data['fname']);
        });

        // Send confirmation email to user
        Mail::send('emails.student_discount_user', ['data' => $data], function ($message) use ($data) {
            $message->to($data['email'])
                    ->subject('🎓 Thank You for Your Student Discount Application');
        });

        return response()->json([
            'message' => 'Form submitted successfully. Emails sent to admin and user.',
            'data' => $form
        ], 201);
    }
}
