<?php

namespace App\Filament\Resources;

use App\Filament\Resources\BqOrderResource\Pages;
use App\Models\BqOrder;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Filament\Tables\Columns\TextColumn;
use Filament\Support\Colors\Color;

class BqOrderResource extends Resource
{
    protected static ?string $model = BqOrder::class;
    protected static ?string $navigationIcon = 'heroicon-o-shopping-bag';
    protected static ?string $navigationGroup = 'BeQuick';
    protected static ?string $navigationLabel = 'Orders';

    public static function canCreate(): bool
    {
        return false; // Disable "Create New"
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                // Order ID
                TextColumn::make('id')
                    ->label('Order ID')
                    ->sortable()
                    ->searchable(),

                // Customer Full Name
                TextColumn::make('billing_address')
                    ->label('Customer Name')
                    ->getStateUsing(fn ($record) =>
                        ($record->billing_address['firstName'] ?? '') . ' ' .
                        ($record->billing_address['lastName'] ?? '')
                    )
                    ->sortable()
                    ->searchable(),

                // Shipping Option (NEW)
                TextColumn::make('shipping_option.label')
                    ->label('Shipping Method')
                    ->badge()
                    ->color(Color::Green)
                    ->sortable()
                    ->getStateUsing(function ($record) {
                        return $record->shipping_option['label'] ?? 'N/A';
                    }),

                // Total Amount
                TextColumn::make('totals.total')
                    ->label('Total ($)')
                    ->badge()
                    ->color(Color::Blue)
                    ->getStateUsing(function ($record) {
                        $totals = $record->totals;
                        if (is_string($totals)) {
                            $totals = json_decode($totals, true);
                        }
                        return '$' . number_format($totals['total'] ?? 0, 2);
                    })
                    ->sortable(),

                // Coupon
                TextColumn::make('coupon')
                    ->label('Coupon')
                    ->sortable()
                    ->placeholder('-'),

                // BeQuick order ID
                TextColumn::make('bequick_order_id')
                    ->label('BeQuick Order ID')
                    ->sortable()
                    ->placeholder('-'),

                // BeQuick Amount
                TextColumn::make('bequick_order_amount')
                    ->label('BeQuick Amount ($)')
                    ->formatStateUsing(fn ($state) =>
                        $state ? number_format($state, 2) : '-'
                    )
                    ->sortable(),

                // Payment Type
                TextColumn::make('payment_type_id')
                    ->label('Payment Type')
                    ->sortable(),

                // Date
                TextColumn::make('created_at')
                    ->label('Date')
                    ->dateTime('M d, Y h:i A')
                    ->sortable(),
            ])
            ->defaultSort('created_at', 'desc');
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListBqOrders::route('/'),
            'view' => Pages\ViewBqOrder::route('/{record}'),
        ];
    }
}
