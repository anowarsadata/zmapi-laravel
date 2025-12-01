<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\BqOrder;
use Illuminate\Http\Request;

class BqOrderController extends Controller
{
    public function store(Request $request)
    {
        $validated = $request->validate([
            'billingAddress' => 'required|array',
            'shippingAddress' => 'required|array',
            'shippingOption' => 'required|array', // NEW
            'cardAddress' => 'required|array',
            'cart' => 'required|array|min:1',
            'totals' => 'required|array',
            'agreedToTerms' => 'required|boolean',
            'payment_type_id' => 'required|integer',
            'subscriber_id' => 'required|integer',

            'coupon' => 'nullable|string',

            'payment_method_id' => 'nullable|integer',
            'address_id' => 'nullable|integer',
            'address_attributes' => 'nullable|array',
            'service_address_id' => 'nullable|integer',
            'line_id' => 'nullable|integer',
            'shipping_address_id' => 'nullable|integer',

            'bequick_order_id' => 'nullable|integer',
            'bequick_order_amount' => 'nullable|numeric',

            'cardDetails' => 'nullable|array',
        ]);

        // Prepare data for BqOrder model
        $data = [
            'billing_address' => $validated['billingAddress'],
            'shipping_address' => $validated['shippingAddress'],
            'shipping_option' => $validated['shippingOption'], // ✅ NEW FIELD

            'card_address' => $validated['cardAddress'],
            'cart' => $validated['cart'],
            'totals' => $validated['totals'],

            'agreed_to_terms' => $validated['agreedToTerms'],
            'payment_type_id' => $validated['payment_type_id'],
            'subscriber_id' => $validated['subscriber_id'],

            'coupon' => $validated['coupon'] ?? null,
            'payment_method_id' => $validated['payment_method_id'] ?? null,
            'address_id' => $validated['address_id'] ?? null,
            'address_attributes' => $validated['address_attributes'] ?? null,
            'service_address_id' => $validated['service_address_id'] ?? null,
            'line_id' => $validated['line_id'] ?? null,
            'shipping_address_id' => $validated['shipping_address_id'] ?? null,

            'bequick_order_id' => $validated['bequick_order_id'] ?? null,
            'bequick_order_amount' => $validated['bequick_order_amount'] ?? null,

            'card_details' => $validated['cardDetails'] ?? null,

            'raw_data' => json_encode($request->all()), // Save raw request for debugging
        ];

        $order = BqOrder::create($data);

        return response()->json([
            'success' => true,
            'message' => 'Order created successfully.',
            'order_id' => $order->id,
        ], 201);
    }

    public function index()
    {
        return response()->json(BqOrder::latest()->get());
    }

    public function show(BqOrder $bqorder)
    {
        return response()->json($bqorder);
    }
}
