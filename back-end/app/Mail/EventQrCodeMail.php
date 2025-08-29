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

class EventQrCodeMail extends Mailable
{
    use Queueable, SerializesModels;

   public Invitation $invitation;

    public function __construct(Invitation $invitation)
    {
        $this->invitation = $invitation;
    }

    public function build()
    { 

        $imagePath = storage_path('app/public/qrcodes/' . $this->invitation->qr_code);
$cid = uniqid('qr_', true);
$address = null;

if ($this->invitation->event && $this->invitation->event->latitude && $this->invitation->event->longitude) {
    $service = app(InvitationService::class);
    $address = $service->getAddressFromCoordinates(
        $this->invitation->event->latitude,
        $this->invitation->event->longitude
    );
}

return $this->subject('Your Event QR Code')
    ->markdown('emails.invitations.qrcode')
    ->with([
        'invitation' => $this->invitation,
        'qrCodeCid' => $cid,
        'address' => $address
    ])
    ->withSymfonyMessage(function ($message) use ($imagePath, $cid) {
        $message->embedFromPath($imagePath, $cid);
    });
    }

    /**
     * Get the message envelope.
     */
    public function envelope(): Envelope
    {
        return new Envelope(
            subject: 'Event Qr Code Mail',
        );
    }

    /**
     * Get the message content definition.
     */
    public function content(): Content
    {
        return new Content(
            markdown: 'emails.invitations.qrcode',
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
