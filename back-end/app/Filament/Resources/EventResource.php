<?php

namespace App\Filament\Resources;

use Filament\Forms;
use Filament\Tables;
use App\Models\Event;
use Filament\Tables\Table;
use Filament\Actions\Action;
use Filament\Schemas\Schema;
use Filament\Actions\EditAction;
use Filament\Actions\ViewAction;
use Filament\Resources\Resource;
use Filament\Actions\ActionGroup;
use Filament\Actions\DeleteAction;
use Filament\Tables\Filters\Filter;
use Filament\Actions\BulkActionGroup;
use Filament\Forms\Components\Toggle;
use Filament\Support\Enums\Alignment;
use Filament\Actions\DeleteBulkAction;
use Filament\Forms\Components\Textarea;
use Filament\Tables\Columns\IconColumn;
use Filament\Tables\Columns\TextColumn;
use Illuminate\Database\Eloquent\Model;
use Filament\Forms\Components\TextInput;
use Filament\Tables\Columns\ImageColumn;
use Filament\Tables\Columns\Layout\Grid;
use Filament\Forms\Components\FileUpload;
use Filament\Tables\Columns\Layout\Panel;
use Filament\Tables\Columns\Layout\Split;
use Filament\Tables\Columns\Layout\Stack;
use Illuminate\Database\Eloquent\Builder;
use Filament\Tables\Enums\ActionsPosition;
use Filament\Forms\Components\DateTimePicker;
use App\Filament\Resources\EventResource\Pages;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use App\Filament\Resources\EventResource\Pages\EditEvent;
use App\Filament\Resources\EventResource\Pages\ViewEvent;
use App\Filament\Resources\EventResource\Pages\ListEvents;
use App\Filament\Resources\EventResource\RelationManagers;
use App\Filament\Resources\EventResource\Pages\CreateEvent;

class EventResource extends Resource
{
    protected static ?string $model = Event::class;

    protected static string | \BackedEnum | null $navigationIcon = 'heroicon-o-calendar-days';
    protected static ?string $navigationLabel = 'Events';
    protected static ?string $modelLabel = 'Event';
    protected static string | \UnitEnum | null $navigationGroup = 'Operations Management';
    protected static ?int $navigationSort = 1;
    protected static ?string $recordTitleAttribute = 'title';


    public static function form(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextInput::make('owner_id')
                    ->required()
                    ->numeric(),
                TextInput::make('category_id')
                    ->required()
                    ->numeric(),
                TextInput::make('title')
                    ->required()
                    ->maxLength(255),
                Textarea::make('description')
                    ->columnSpanFull(),
                DateTimePicker::make('start_datetime')
                    ->required(),
                DateTimePicker::make('end_datetime')
                    ->required(),
                TextInput::make('longitude')
                    ->numeric(),
                TextInput::make('latitude')
                    ->numeric(),
                FileUpload::make('banner_image')
                    ->image(),
                TextInput::make('capacity')
                    ->numeric(),
                Toggle::make('is_charity')
                    ->required(),
                TextInput::make('type')
                    ->required(),
                TextInput::make('status')
                    ->required()
                    ->maxLength(255)
                    ->default('active'),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Split::make([
                    ImageColumn::make('banner_image')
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
                            TextColumn::make('title')
                                ->icon('heroicon-o-pencil')
                                ->searchable(),
                            TextColumn::make('owner.name')
                                ->icon('heroicon-m-user'),
                            TextColumn::make('category.name')
                                ->icon('heroicon-m-tag')
                                ->badge(),
                        ])
                            ->space(1)
                            ->grow(false),
                        Stack::make([
                            TextColumn::make('start_datetime')
                                ->date()
                                ->label('date')
                                ->icon('heroicon-m-calendar-days')
                                ->sortable(),
                            TextColumn::make('start_datetime')
                                ->time()
                                ->icon('heroicon-m-clock')
                                ->sortable(),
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
                            IconColumn::make('status')
                                ->icon(fn(string $state): string => match ($state) {
                                    'active' => 'heroicon-o-check-badge',
                                    'deactive' => 'heroicon-o-exclamation-triangle',
                                })
                                ->color(fn(string $state): string => match ($state) {
                                    'active' => 'success',
                                    'deactive' => 'danger',
                                }),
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
                // TextColumn::make('owner_id')
                //     ->toggleable(isToggledHiddenByDefault: true)
                //     ->numeric()
                //     ->sortable(),

                // TextColumn::make('category_id')
                //     ->toggleable(isToggledHiddenByDefault: true)
                //     ->numeric()
                //     ->sortable(),

                // TextColumn::make('end_datetime')
                //     ->dateTime()
                //     ->sortable(),
                // TextColumn::make('location')
                //     ->string(),

                // TextColumn::make('created_at')
                //     ->dateTime()
                //     ->sortable()
                //     ->toggleable(isToggledHiddenByDefault: true),
                // TextColumn::make('updated_at')
                //     ->dateTime()
                //     ->sortable()
                //     ->toggleable(isToggledHiddenByDefault: true),

            ])
            // ->contentGrid([
            //     'md' => 1,
            //     'xl' => 2
            // ])
            ->defaultSort('id', 'desc')


            ->filters([
                Filter::make('is_active')
                    ->label('Active')
                    ->toggle()
                    ->query(fn(Builder $query): Builder => $query->where('status', 'active')),
                Filter::make('is_deactive')
                    ->label('Deactive')
                    ->toggle()
                    ->query(fn(Builder $query): Builder => $query->where('status', 'deactive')),
                Filter::make('is_public')
                    ->label('Public')
                    ->toggle()
                    ->query(fn(Builder $query): Builder => $query->where('type', 'public')),
                Filter::make('is_private')
                    ->label('Private')
                    ->toggle()
                    ->query(fn(Builder $query): Builder => $query->where('type', 'private'))
            ])
            ->recordActions([
                ViewAction::make(),
                EditAction::make(),
                DeleteAction::make(),
                // action button to ACTIVE EVENT
                Action::make('Active')
                    ->action(function (Event $record) {
                        $record->status = 'active';
                        $record->save();
                    })
                    ->hidden(fn(Event $record) => $record->status == 'active')
                    ->button()
                    ->color('success'),

                // action button to DEACTIVE EVENT
                Action::make('Deactive')
                    ->action(function (Event $record) {
                        $record->status = 'deactive';
                        $record->save();
                    })
                    ->hidden(fn(Event $record) => $record->status == 'deactive')
                    ->button()
                    ->color('danger'),

            ])
            ->toolbarActions([
                // BulkActionGroup::make(
                //     [
                //         DeleteBulkAction::make(),
                //     ]
                // )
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
            'index' => ListEvents::route('/'),
            'create' => CreateEvent::route('/create'),
            'view' => ViewEvent::route('/{record}'),
            'edit' => EditEvent::route('/{record}/edit'),
        ];
    }
}
