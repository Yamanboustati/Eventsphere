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
use Filament\Actions\DeleteBulkAction;
use Filament\Forms\Components\Textarea;
use Filament\Tables\Columns\IconColumn;
use Filament\Tables\Columns\TextColumn;
use Illuminate\Database\Eloquent\Model;
use Filament\Forms\Components\TextInput;
use Filament\Tables\Columns\ImageColumn;
use Filament\Forms\Components\FileUpload;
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

                TextColumn::make('id')
                    ->numeric()
                    ->sortable(),
                ImageColumn::make('banner_image')
                    ->disk('public')
                    ->square(),
                TextColumn::make('owner_id')
                    ->toggleable(isToggledHiddenByDefault: true)
                    ->numeric()
                    ->sortable(),
                TextColumn::make('owner.name'),
                TextColumn::make('category_id')
                    ->toggleable(isToggledHiddenByDefault: true)
                    ->numeric()
                    ->sortable(),
                TextColumn::make('category.name'),
                TextColumn::make('title')
                    ->searchable(),
                TextColumn::make('start_datetime')
                    ->dateTime()
                    ->sortable(),
                TextColumn::make('end_datetime')
                    ->dateTime()
                    ->sortable(),
                // TextColumn::make('location')
                //     ->string(),
                TextColumn::make('longitude')
                    ->numeric()
                    ->sortable(),
                TextColumn::make('latitude')
                    ->numeric()
                    ->sortable(),
                TextColumn::make('capacity')
                    ->numeric()
                    ->sortable(),
                IconColumn::make('is_charity')
                    ->boolean()
                    ->toggleable(isToggledHiddenByDefault: true),
                TextColumn::make('type'),
                IconColumn::make('status')
                    ->icon(fn(string $state): string => match ($state) {
                        'active' => 'heroicon-o-check-badge',
                        'deactive' => 'heroicon-o-exclamation-triangle',
                    })
                    ->color(fn(string $state): string => match ($state) {
                        'active' => 'success',
                        'deactive' => 'danger',
                    }),
                TextColumn::make('created_at')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
                TextColumn::make('updated_at')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
            ])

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
                ActionGroup::make([
                    ViewAction::make(),
                    EditAction::make(),
                    DeleteAction::make()
                ]),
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
                BulkActionGroup::make(
                    [
                        DeleteBulkAction::make(),
                    ]
                )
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
