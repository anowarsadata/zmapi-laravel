<?php

namespace App\Filament\Resources;

use App\Filament\Resources\StudentDiscountFormResource\Pages;
use App\Models\StudentDiscountForm;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class StudentDiscountFormResource extends Resource
{
    protected static ?string $model = StudentDiscountForm::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\TextInput::make('fname')
                    ->required()
                    ->maxLength(255),
                Forms\Components\TextInput::make('email')
                    ->email()
                    ->required()
                    ->maxLength(255),
                Forms\Components\TextInput::make('countrycode')
                    ->maxLength(255)
                    ->default(null),
                Forms\Components\TextInput::make('phone')
                    ->tel()
                    ->required()
                    ->maxLength(255),
                Forms\Components\FileUpload::make('statusproof')
                    ->directory('student_proofs') // optional folder name
                    ->downloadable()
                    ->label('Status Proof'),
                Forms\Components\TextInput::make('school')
                    ->required()
                    ->maxLength(255),
                Forms\Components\DatePicker::make('yos')
                    ->required(),
                Forms\Components\TextInput::make('keepnumber')
                    ->required()
                    ->maxLength(255),
                Forms\Components\TextInput::make('plan')
                    ->required()
                    ->maxLength(255),
                Forms\Components\TextInput::make('cat')
                    ->required()
                    ->maxLength(255),
                Forms\Components\Toggle::make('concent')
                    ->required(),
                Forms\Components\Toggle::make('terms')
                    ->required(),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')
                    ->label('ID')
                    ->sortable()
                    ->searchable(),

                Tables\Columns\TextColumn::make('fname')
                    ->searchable(),

                Tables\Columns\TextColumn::make('email')
                    ->searchable(),

                Tables\Columns\TextColumn::make('countrycode')
                    ->searchable(),

                Tables\Columns\TextColumn::make('phone')
                    ->searchable(),

                Tables\Columns\TextColumn::make('statusproof')
                    ->label('Status Proof')
                    ->url(fn($record) => $record->statusproof ? asset('storage/' . $record->statusproof) : null, shouldOpenInNewTab: true)
                    ->formatStateUsing(fn($state) => $state ? 'Download File' : 'N/A')
                    ->color('primary')
                    ->icon('heroicon-o-arrow-down-tray'),

                Tables\Columns\TextColumn::make('school')
                    ->searchable(),

                Tables\Columns\TextColumn::make('yos')
                    ->date()
                    ->sortable(),

                Tables\Columns\TextColumn::make('keepnumber')
                    ->searchable(),

                Tables\Columns\TextColumn::make('plan')
                    ->searchable(),

                Tables\Columns\TextColumn::make('cat')
                    ->searchable(),

                Tables\Columns\IconColumn::make('concent')
                    ->boolean(),

                Tables\Columns\IconColumn::make('terms')
                    ->boolean(),

                Tables\Columns\TextColumn::make('created_at')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),

                Tables\Columns\TextColumn::make('updated_at')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
            ])
            ->defaultSort('id', 'desc') // 👈 Sort data in descending order
            ->filters([])
            ->actions([
                Tables\Actions\EditAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                ]),
            ]);
    }

    public static function getRelations(): array
    {
        return [];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListStudentDiscountForms::route('/'),
            'create' => Pages\CreateStudentDiscountForm::route('/create'),
            'edit' => Pages\EditStudentDiscountForm::route('/{record}/edit'),
        ];
    }
}
