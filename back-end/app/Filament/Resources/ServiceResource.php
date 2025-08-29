<?php

namespace App\Filament\Resources;

use Geocoder;
use Filament\Forms;
use Filament\Tables;
use App\Models\Service;
use Filament\Tables\Table;
use Filament\Actions\Action;
use Filament\Schemas\Schema;
use Filament\Actions\EditAction;
use Filament\Actions\ViewAction;
use Filament\Resources\Resource;
use Filament\Tables\Columns\Column;
use Filament\Actions\BulkActionGroup;
use Filament\Forms\Components\Toggle;
use Filament\Actions\DeleteBulkAction;
use Filament\Forms\Components\Textarea;
use Filament\Tables\Columns\IconColumn;
use Filament\Tables\Columns\TextColumn;
use Filament\Forms\Components\TextInput;
use Filament\Tables\Columns\ImageColumn;
use Filament\Tables\Columns\Layout\Split;
use Filament\Tables\Columns\Layout\Stack;
use Filament\Tables\Columns\ToggleColumn;
use Illuminate\Database\Eloquent\Builder;
use App\Filament\Resources\ServiceResource\Pages;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use App\Filament\Resources\ServiceResource\RelationManagers;
use App\Filament\Resources\ServiceResource\Pages\EditService;
use App\Filament\Resources\ServiceResource\Pages\ViewService;
use App\Filament\Resources\ServiceResource\Pages\ListServices;
use App\Filament\Resources\ServiceResource\Pages\CreateService;

class ServiceResource extends Resource
{
    protected static ?string $model = Service::class;
    protected static string | \BackedEnum | null $navigationIcon = 'heroicon-o-briefcase';
    protected static ?string $navigationLabel = 'Services';
    protected static ?string $modelLabel = 'Service';
    protected static string | \UnitEnum | null $navigationGroup = 'Operations Management';
    protected static ?int $navigationSort = 2;

    public static function form(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextInput::make('provider_id')
                    ->required()
                    ->numeric(),
                TextInput::make('category_id')
                    ->required()
                    ->numeric(),
                TextInput::make('name')
                    ->required()
                    ->maxLength(255),
                Textarea::make('description')
                    ->columnSpanFull(),
                TextInput::make('photo')
                    ->maxLength(255),
                TextInput::make('longitude')
                    ->numeric(),
                TextInput::make('latitude')
                    ->numeric(),
                Toggle::make('is_available')
                    ->required(),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Split::make([
                    ImageColumn::make('photo')
                        ->disk('public')
                        ->imageWidth(300)
                        ->imageHeight(100)
                        ->columnSpanFull()
                        ->extraImgAttributes([
                            'class' => 'rounded-md'
                        ])
                        ->grow(false),
                    Split::make([
                        Stack::make([
                            TextColumn::make('name')
                                ->icon('heroicon-o-pencil')
                                ->searchable(),
                            TextColumn::make('provider.name')
                                ->icon('heroicon-m-user'),
                            TextColumn::make('category.name')
                                ->icon('heroicon-m-tag')
                                ->badge(),
                        ])
                            // ->space(1)
                            ->grow(false),
                        Stack::make([
                            TextColumn::make('description')
                                ->icon('heroicon-m-clock')
                                ->wrap()
                                ->lineClamp(3),
                        ])->grow(false),
                        Stack::make([
                            TextColumn::make('longitude')
                                ->numeric()
                                ->icon('heroicon-m-map-pin'),
                            TextColumn::make('latitude')
                                ->numeric()
                                ->icon('heroicon-m-map-pin'),
                        ])->grow(false),
                        Stack::make([
                            TextColumn::make('type')
                                ->badge()
                                ->color(fn(string $state): string => match ($state) {
                                    'public' => 'secondary',
                                    'private' => 'info',
                                }),
                        ])->grow(false),
                        Stack::make([
                            TextColumn::make('capacity')
                                ->icon('heroicon-m-users')
                                ->iconColor('warning')
                                ->color('warning')
                                ->numeric()
                                ->badge()
                                ->sortable(),
                        ])->grow(false),

                        Stack::make([
                            IconColumn::make('is_available')
                                ->icon(fn($state) => $state
                                    ? 'heroicon-o-check-badge'
                                    : 'heroicon-o-exclamation-triangle')
                                ->color(fn($state) => $state
                                    ? 'success'
                                    : 'danger')
                        ])->grow(false),
                        // Stack::make([
                        // iconColumn::make('is_charity')
                        // ->function()
                        //         ->badge()
                        //         ->color('#386641'),
                        // ])->grow(false),

                    ]),
                ]),
                // TextColumn::make('id')
                //     ->numeric()
                //     ->sortable(),

                // TextColumn::make('provider_id')
                //     ->toggleable(isToggledHiddenByDefault: true)
                //     ->numeric()
                //     ->sortable(),




                // ->searchable(),
                // TextColumn::make('photo')
                //     ->searchable(),


                // TextColumn::make('created_at')
                //     ->dateTime()
                //     ->sortable()
                //     ->toggleable(isToggledHiddenByDefault: true),
                // TextColumn::make('updated_at')
                //     ->dateTime()
                //     ->sortable()
                //     ->toggleable(isToggledHiddenByDefault: true),
            ])
            ->filters([
                //
            ])
            ->recordActions([
                ViewAction::make(),
                EditAction::make(),

                // action button to ACTIVE EVENT
                Action::make('Active')
                    ->action(function (Service $record) {
                        $record->is_available = true;
                        $record->save();
                    })
                    ->hidden(fn(Service $record) => $record->is_available == true)
                    ->button()
                    ->color('success'),

                // action button to DEACTIVE EVENT
                Action::make('Deactive')
                    ->action(function (Service $record) {
                        $record->is_available = false;
                        $record->save();
                    })
                    ->hidden(fn(Service $record) => $record->is_available == false)
                    ->button()
                    ->color('danger'),
            ])
            ->toolbarActions([
                BulkActionGroup::make([
                    DeleteBulkAction::make(),
                ]),
            ]);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => ListServices::route('/'),
            'create' => CreateService::route('/create'),
            'view' => ViewService::route('/{record}'),
            'edit' => EditService::route('/{record}/edit'),
        ];
    }
}
