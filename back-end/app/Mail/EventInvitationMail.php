<?php

namespace App\Mail;

use Illuminate\Mail\Mailables\Attachment;
use App\Models\Invitation;
use App\Services\InvitationService;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class EventInvitationMail extends Mailable
{
    use Queueable, SerializesModels;

    
   public Invitation $invitation;
    public ?string $address;
    public ?string $formattedTime;
      public function __construct(Invitation $invitation)
    {
        $this->invitation = $invitation;

        $invitationService = app(InvitationService::class);

        if ($invitation->event && $invitation->event->latitude && $invitation->event->longitude) {
            $this->address = $invitationService->getAddressFromCoordinates(
                $invitation->event->latitude,
                $invitation->event->longitude
            );
        } else {
            $this->address = null;
        }

        $this->formattedTime = optional($invitation->event->start_datetime)->format('F j, Y h:i A') ?? null;
    }

    public function build(){
        return $this->subject('you are invited to an event')
                      ->view('emails.invitations.invite') 
                    ->with([
                        'invitation'=>$this->invitation,
                        'url' => url("/invitation/respond/{$this->invitation->token}"),
                        'address'=>$this->address,
                        'formattedtime'=>$this->formattedTime
                    ]);
    }

    /**
     * Get the message envelope.
     */
    public function envelope(): Envelope
    {
        return new Envelope(
            subject: 'Event Invitation Mail',
        );
    }

    /**
     * Get the message content definition.
     */
    public function content(): Content
    {
        return new Content(
            markdown: 'emails.invitations.invite',
        );
    }

    /**
     * Get the attachments for the message.
     *
     * @return array<int, Attachment>
     */
    public function attachments(): array
    {
        return [];
    }
}
