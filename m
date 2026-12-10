Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903165;
	b=NWayEjsezG6rwHeNgnW7ZKKw9Z38t6NO3aTiuYEOOp1YtNckVqxWNkupzUikJ6UaMTLS
	 Dc4Rq8cpJe7OncX9t/nESwspzLGpItochta33Km/Ytu/mozd8HlJMQniEPnjY+Gmy6T7d
	 2+DAG0cbRLGPUzJL6oUUAGcwVL6ZHLE9N8HtNEalSGOL9avm4xnmi0cglVgfxho5qJoHo
	 w5Rmt7Db6qJ/WDLHOR2kKnS9Dhy+TUS6Ac1puBOs3+R7Z2+LC5fFIXFoVaND6m5OF1CWL
	 HcJhWVsBmiv1df4a+0Jjk4pcSEpDAFOUo/f8NpGjJH/CB80IJ1iV6lXkqYfIgaiIeNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
	b=AqQ9YZhpfuf8x4RW+2FDxg7kP1nfLEOHyVIK6s8jT233e32c6NCmLXpi5ieneo4/PeVU
	 oFN4aHgta4oxND4FKdSoedc1roc6Y7QYCaHyKanLJC1GdH2JoJcU4jnvL4dm1jlXTIWKn
	 N9Kfte/aF2FT8jK8aGS74d9z4ovRKz+SGMJPVTotfDTyrTNL8pS0o3OpxwJAta7rT/ZjN
	 29ASb+INBNxaK/kz/N3c5Gax7LQ4FY6CWTSbkSQtU2SYbO0UpOcEvCf5/WRWKUwTJ0wGG
	 n0KC1glOZPhX9wvUKGR+917AKa9QG6eYluahBQsXVY820jnfD/9Xbu+sBrfJAkgpqug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OIJtzKMZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B6B606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B6B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OIJtzKMZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491971ac844so364049f8f.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796903163; x=1797507963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
        b=OIJtzKMZdmau7L8bhk0hppOuv1zOp/5fZP4EvggmY67MF6DqStf0rECSp9m9RnAYlx
         7hlmpHZ+wwrPTdTqTW/BTNam6A2n8bT4GUKeQl7yPqPmFfHLx+cDT/e8qsGuz7Rt9hwV
         bUKxxfLWLUGd0pXKZXYRRtKBsir/MmNlfoTOQ5hCA5dkzL6bVYc6b0kSABSJza1TlQ+1
         bTAg9Jxt9uctOJfGhrhuESBhvON5dhLhB6lRsqlrc0IknxPV1g/+BUHf/whO2vhmGHGB
         6chp7MgXGqOqbuvutR1d+hyD8AhPVVyGngNodq/UYPTuOnhn8BHNgsAwFJcRJQym3CQa
         ZIzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903163; x=1797507963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
        b=GHSoEtJDHix7WmI7T/QNPKh3FpmT5c60/N1+BHObzudwT8vtuIsuwtJli4n1HSwfZT
         fs0Qn9xdRRxbGxLFU+Dq4PiDZbtPaDPLfbV7aaQ8Z3N5YI3Y1i8qxcFdEGv2o1z6QkeC
         IUFFKGM/OpjmP0rdGWYr4oMI4LtAjhW7uBLlJGrPytpDfq/GycsQmDmRHeN2U/2Tl7MX
         aFyscsz2tp4obWX7+EZlp3PNr0N9mDLtOEnD8UVFe+pgOvD9qIwKEGYBeZe8GBShSXiZ
         xmpfrwwuuRT5MMSIy85VplzorEgW9Q7B7gNwwJNNLM2fbsSW3mDNL09KyLJeWe2rxPs7
         k5mg==
X-Forwarded-Encrypted: i=1; AL+hErHdxcXoeP7KsgJwrhOzj9D1/xMhwFuqfTBpKo8HMflGwNi1ALXEjx0cx3FW1c4DmZzyr1Plxy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiCjibqFsq8bPBp1HIa8d4vmSKjt3BcR8AZr8CHR7ibgxecVA7
	CHcHiCRyZJPhMTGINJHiSFdZWdmXkkpa1AVjYKLBLtuLiGmlcPGMhZV3bOPIKJEHDD7KG261CGG
	NMBEc
X-Gm-Gg: AZFdTZfcriy+xLdv5R0L2xwGrbiz3CDuOQOoYgy4voj8603D2cSUOvsYHoKZZFNUxZZ
	r+Aq1WsSVkY6gqJcBpu3ou1TGzFsaISKx3w6U7ZJmbG/VeKSr0xsK2iE3Fgt/4948ZjvlRDJIiX
	0saAnHtg4cHBZQ4Df2v8Smu0VdyXML5bDwXf1aeRqWkY8f6txrUUVjaemw1r5WwtDmbkLESLU5f
	1Q5mI4yQwpNwb1Vs9xQsqhnujR1uuUTyxhuz7OT2ZNJwoWYX52iZCrfcmHxhqdbr1Hp1S2SM9u5
	Ee2179lfzXVXrg9i/ueGA2tFv/fi2PMB0eTzgTnC9WOMoZ7C7aFdUedleoKQk1Q8izvmTPCS7LG
	awSWgrHvC0t6ktMNV26ckvhGkcPGo4Emp5vLYvJwrCv3j5f7RhS5huPTEBREl/DnCwTYTPNuY2E
	eM7I47t+dsQRVw6vCaMpoPupXyrLilHmFymZEmauwRp6V2bgYgHge+hAVXdVc/1XAhlFwnSuaxT
	95AXaeNaWN5Zgv9FUjeObjOgor2XMAQUzm7d1NOmfofagyHzNl6zvyKEzyjXnOd29fDiaTGM5FL
	AKqPImyVouLkNG93G4tDVrbiNOFQVUV9iWmRyQQ09AT3Z/G+4cei0axg7v1SxjnvMPINWg==
X-Received: by 2002:a5d:584d:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4e047fecdb6mr10396515f8f.21.1796903163146;
        Thu, 10 Dec 2026 03:46:03 -0800 (PST)
Received: from ?IPV6:2001:a61:139f:7d01:401d:742:6d71:beab? ([2001:a61:139f:7d01:401d:742:6d71:beab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm12663204f8f.59.2026.12.10.03.46.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:46:02 -0800 (PST)
Message-ID: <38f411a8-ec1c-498b-95fe-4c257308c009@suse.com>
Date: Thu, 10 Dec 2026 12:46:01 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261209220405.68881-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261209220405.68881-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09.12.26 23:04, Chinmay Singhania wrote:

Hi,

thank you for looking at this.
  
> Move tty_port_tty_wakeup() onto a dedicated struct work_struct
> (acm->wakeup_work), matching usb_serial_port_work() in usb-serial.
> Keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork, and
> cancel acm->wakeup_work alongside acm->dwork in acm_disconnect() and
> acm_suspend().  Because schedule_work() already re-queues running work
> atomically, the EVENT_TTY_WAKEUP flag is no longer needed.

There is an issue with that. Let me comment inline.

> Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
> ---
>   drivers/usb/class/cdc-acm.c | 16 +++++++++++-----
>   drivers/usb/class/cdc-acm.h | 10 +++++-----
>   2 files changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
> index 6281b18..94c2106 100644
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -608,8 +608,14 @@ static void acm_write_bulk(struct urb *urb)
>   	spin_lock_irqsave(&acm->write_lock, flags);
>   	acm_write_done(acm, wb);
>   	spin_unlock_irqrestore(&acm->write_lock, flags);
> -	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
> -	schedule_delayed_work(&acm->dwork, 0);
> +	schedule_work(&acm->wakeup_work);

This is the only record that tty_port_tty_wakeup()
needs to be called.

[..]

> @@ -1650,6 +1654,7 @@ static void acm_disconnect(struct usb_interface *intf)
>   	tty_port_tty_vhangup(&acm->port);
>   
>   	cancel_delayed_work_sync(&acm->dwork);
> +	cancel_work_sync(&acm->wakeup_work);
>   
>   	tty_unregister_device(acm_tty_driver, acm->minor);
>   
> @@ -1692,6 +1697,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
>   
>   	acm_poison_urbs(acm);
>   	cancel_delayed_work_sync(&acm->dwork);
> +	cancel_work_sync(&acm->wakeup_work);

Here you cancel the work before it may have been executed,
while the device is in operation.

You cannot reschedule it in resume() because you don't know
whether it needs to be rescheduled. Thus an event can be lost.
I see two ways of fixing it.

1) the conservative approach: keep the flag and check it
for a reschedule in resume()

2) let the work run on a suspended device

What do you think? As is I am afraid the patch is not usable.
We need to close this race condition.

	Regards
		Oliver

