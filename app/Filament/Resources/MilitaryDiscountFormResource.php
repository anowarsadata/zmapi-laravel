<?php

namespace App\Filament\Resources;

use App\Filament\Resources\MilitaryDiscountFormResource\Pages;
use App\Models\MilitaryDiscountForm;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class MilitaryDiscountFormResource extends Resource
{
    protected static ?string $model = MilitaryDiscountForm::class;

    protected static ?string $navigationIcon = 'heroicon-o-identification';
    protected static ?string $navigationLabel = 'Military Veterans Form';

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Section::make('Applicant Information')
                    ->schema([
                        Forms\Components\TextInput::make('fname')
                            ->label('Full Name')
                            ->required()
                            ->maxLength(255),

                        Forms\Components\TextInput::make('email')
                            ->email()
                            ->required()
                            ->maxLength(255),

                        Forms\Components\TextInput::make('countrycode')
                            ->label('Country Code')
                            ->maxLength(10),

                        Forms\Components\TextInput::make('phone')
                            ->label('Phone Number')
                            ->tel()
                            ->required()
                            ->maxLength(20),

                        Forms\Components\FileUpload::make('statusproof')
                            ->label('Status Proof Document')
                            ->directory('military_proofs')
                            ->downloadable()
                            ->previewable()
                            ->required(),

                        Forms\Components\TextInput::make('plan')
                            ->label('Plan')
                            ->maxLength(255),

                        Forms\Components\TextInput::make('cat')
                            ->label('Category')
                            ->maxLength(255),

                        Forms\Components\Toggle::make('concent')
                            ->label('User Consent')
                            ->required(),

                        Forms\Components\Toggle::make('terms')
                            ->label('Accepted Terms')
                            ->required(),
                    ])
                    ->columns(2),

                Forms\Components\Section::make('Family Members')
                    ->description('Add family members included in this discount form.')
                    ->schema([
                        Forms\Components\Repeater::make('family')
                            ->label('Family')
                            ->schema([
                                Forms\Components\TextInput::make('famname')
                                    ->label('Name')
                                    ->maxLength(255),
                                Forms\Components\TextInput::make('famemail')
                                    ->label('Email')
                                    ->email()
                                    ->maxLength(255),
                                Forms\Components\TextInput::make('famphone')
                                    ->label('Phone')
                                    ->maxLength(20),
                                Forms\Components\TextInput::make('famrelation')
                                    ->label('Relation')
                                    ->maxLength(100),
                            ])
                            ->columns(2)
                            ->defaultItems(1)
                            ->addActionLabel('Add Family Member')
                            ->collapsed(false) // 👈 always visible
                            ->reorderable(false)
                            ->grid(2),
                    ])
                    ->collapsed(false), // 👈 section expanded by default
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')
                    ->label('ID')
                    ->sortable()
                    ->searchable()
                    ->toggleable(false),

                Tables\Columns\TextColumn::make('fname')
                    ->label('Name')
                    ->searchable(),

                Tables\Columns\TextColumn::make('email')
                    ->searchable(),

                Tables\Columns\TextColumn::make('phone')
                    ->searchable(),

                Tables\Columns\TextColumn::make('plan')
                    ->searchable(),

                Tables\Columns\TextColumn::make('cat')
                    ->label('Category')
                    ->searchable(),

                Tables\Columns\IconColumn::make('concent')
                    ->label('Consent')
                    ->boolean(),

                Tables\Columns\IconColumn::make('terms')
                    ->label('Terms')
                    ->boolean(),

                Tables\Columns\TextColumn::make('created_at')
                    ->label('Created')
                    ->dateTime()
                    ->sortable(),
            ])
            ->defaultSort('id', 'desc') // 👈 sort by ID descending
            ->actions([
                Tables\Actions\ViewAction::make(),
                Tables\Actions\EditAction::make(),
                Tables\Actions\DeleteAction::make(),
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
            'index' => Pages\ListMilitaryDiscountForms::route('/'),
            'create' => Pages\CreateMilitaryDiscountForm::route('/create'),
            'edit' => Pages\EditMilitaryDiscountForm::route('/{record}/edit'),
        ];
    }
}
