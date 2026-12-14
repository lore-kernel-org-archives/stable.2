Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258597;
	b=gFug1LTi4z+3ywLwXLd70Ot6y5wSCHcN/+7qVUyYBBCPVfF7jNTxZvO5BVhj8k8scu4u
	 bbyn3gkM3/7JbN1LiMCmzX/xmfIZ8GmxiPlVgKGCGMpAxm7aN3COXsygNSC+MsXGgr8AT
	 GdV8N7tAAdlR++pHZ/+i2WhMCst7j4zeyQ2EsrSAkuX4pnU4/fRfN48if7XNxbitc+0TF
	 uvh9DtYgeE0/MApkMEL/cDrWZMIxVxMyQGIcK4XPdtAvLI7J5xerEshtuR4TedCpc2B1L
	 0rXzA9N+lo9d6Pv5GCXiT7ATH7gnLJlrB6d9C3zJynnrept9hl0v6ZJFpPZI4hv4mSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=944V144gSJ67+C2RdCE5/iLiyj/U/Bk8nnUSNRiWGso=;
	b=X28N7t2T0xVBAvxSlwmsVnR0IMqA7FkTfqtKILX1W6pu1bKNxcPj9M56ms/dDbA25Hxb
	 fyQu0qLwjnYNyyP/xhI1xeiq/aCl38aue/IAmqPioyTsaty7IxsrBy3vtv2r37yWsPwPR
	 rAqGN0OMllPiScNPOmLtT2h7IfC0XoCG1XuDvMNbW+wyqUAHHJo9A0lrwxGv8YA06yd+H
	 UxG8Xj/t/K79MyQnbfSulB4xl8+AzD4oM/b7bd2X+JbvjFjNRDHDoKMoaMr4YZqV7XUNd
	 AGOJ2CyuWw47zuXb75FpP4iJoggX4VOtWKU5SVWQwhab7bsLKH2ZDTxjxorK+U9+GwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=OO+LL2x2;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AF8606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AF8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=OO+LL2x2
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 74CC23F608
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797258594;
	bh=944V144gSJ67+C2RdCE5/iLiyj/U/Bk8nnUSNRiWGso=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=OO+LL2x2WO9jMrW9KlexPBE5jE2bb483Q+VsZ0wvNVv8hlK2IitNMhIbuyl+GAqMX
	 DKQWKB/v6Pjcz3ywfcjUyYhEr56Jm5n2H1NKJrXng7NrcpgI6wf7Mds/AN7LYtYQVR
	 KrFzpV7NtL5RiqCx/2/UQQfuL9kwQOefZqqE3jlWPoDz/gn6NKlYPVNDk8z+1yhilg
	 6xNuCU5WVHN7ZfCfAB8aNwdKgdvExNYlUz27jSNk8wNIO4hUdp48H6tbuAAE4D1qXK
	 DIODnthuRaCrBcLfZUA0jsZHQsKiBcoGAROTarSDpZu9DmsRcqeotYVCygSdnS5GQE
	 YZ7XUt7bIFfiy3TWe5UmVA35yD4faMV4Crpu2QIltNhOvmOuKLXIO4e+vt0Mij3BaG
	 /vGUx6i9N+z2bKucYGCgwToKfiMDDVYJ38Kk8uRb1/cR8uGbrRwGSQDYhdDkSzQVyU
	 LzYBF92Q9//HfmDkWKkHuueGjUY2qdczhy7khbXGfZbVOLIeise72gQc7ivwXPLcjD
	 nieTcDJHYdRcsMkslNWz8j7L5pNOhRL9mZrnASlgJBlSMmw5axyw+9WmD/10zinEzV
	 LNTAEouwX6nNBhImHmR1haLWyelZNkvTfLn9xhDptzlYgXqQEWBVFQv45sMyyECuax
	 tLmlkUukcGib8P7FOuiwobD8=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1988843a91.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:29:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258592; x=1797863392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=944V144gSJ67+C2RdCE5/iLiyj/U/Bk8nnUSNRiWGso=;
        b=Z/NMS6+S+oqObT6w7okJmvmrSJG289I6gl3glOwILaN4zGT8BDSR7ThL3n6u3CNEx6
         SZSq2GpqwyH7zZhlH9CbnvP0ldUa4cdhV2Xox8bMFa39yhFXWvUCmkcQTTXiZm+wxame
         CRbBtJBdVAGsd8c7xKdmaHX4UAHxyPgCrhUGz95EJpR82MfnA556gsclCLqVA4e1uY8l
         AER+jgWw+fqXrwmCYiCvgsx82nNoBObgmC+Dasd6vlLRYb/HZWnjtam8fy1Sl6oE8PNj
         TZ7lJcQqFzApekYFo6A7/3ypRANjMDG5gMLJGgF0oHZfKbCc+m+zrIhyvrOL9bxTXQVf
         AjDg==
X-Forwarded-Encrypted: i=1; AL+hErH74j1ARjuPTJ0LErQdG28vRWptc6eowsDJ49ijmD883DHagrlZ0oVvdcNRpCRKE7NJDG3gYtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJf6a0dGqWjiPqqfIx+uSc9mVta0GtsMyT+wILxQ8mNnYzedQI
	dCA9uDU3OalbggvF+2lF2LS3A5OaohSTyck9Il9knVEZP7YNMyEOjqZpdevgeChUl0WdadzuBEZ
	TT4RrML9+Cq1/IKwsKzz6MrC0Y8wNqoBY5uskvIw5dKVLDfUDnvp7bystTQXMVInIY9M5l+6QBw
	==
X-Gm-Gg: AZFdTZdH3Q935yZ+ZghL4/8BGwEU7wMAqRZnV8SfmW04Qqo4EF7Cedl0lfzpqi375o/
	2ZYQBEB87MbBEgQFvqBE0oeaUs0es4dRCHOmwrdM8LBIXDpx+Atp5hf5RGRTLswpKNXZtmu/Mat
	GMKRzJQdTHu3t8tmeAgokJpmgH0SDAY8YanRJNYZy7jrp3sInbH68R+nZbiXlKB195fApTMmelC
	7wI8YPf3CGG3B6gklpCavDri++tl5FePgkm0biyFssJ0gHw2fL8lv/MnDf1yYzVkpb2/AoMXimN
	2KUHKhqnoCgVHy9QbJILMZrDOg4Leg79/UJpF5Ku2a2XI4DIh0xJL890xKeSfA3wJ0pasDsQMiO
	HLpjs6Ar4THwXTIxBUjUut52B7nLRaL/VAe0kk/jKh91EAG2Nr1In7O/4iQt17qr8+sRIlxsVqA
	iSGDGKUw84J5z3khpTZw==
X-Received: by 2002:a17:90b:2d82:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b8ea036576mr4666188a91.57.1797258592298;
        Mon, 14 Dec 2026 06:29:52 -0800 (PST)
X-Received: by 2002:a17:90b:2d82:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b8ea036576mr4666154a91.57.1797258591787;
        Mon, 14 Dec 2026 06:29:51 -0800 (PST)
Received: from acelan-Precision-5480 ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm8956902a91.2.2026.12.14.06.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:51 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:37 +0800
From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Benson Leung <bleung@chromium.org>, Hsin-Te Yuan <yuanhsinte@chromium.org>, 
	Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] usb: typec: ucsi: recover from silent PPM completion
 in sync_control
Message-ID: <ax_5QXiBlgtmBkWG@acelan-Precision-5480>
References: <20261209035017.382050-1-acelan@gmail.com>
 <ax_1QtHzb20YtdPE@black.igk.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax_1QtHzb20YtdPE@black.igk.intel.com>

On Mon, Dec 14, 2026 at 02:55:14PM +0100, Heikki Krogerus wrote:
> On Wed, Dec 09, 2026 at 11:50:17AM +0800, Chia-Lin Kao (AceLan) wrote:
> > From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
> >
> > Some firmware completes UCSI commands and sets COMMAND_COMPLETE (or
> > ACK_COMPLETE for ACK_CC_CI) in CCI but never fires the ACPI notify that
> > would wake ucsi_sync_control_common().  The driver then times out after
> > 5 seconds and returns -ETIMEDOUT, even though the EC finished the command
> > successfully.
>
> I think you need to fix the sashiko finding in any case, so can you
> mention here on which system you see this happening.
I'll check what sashiko found later, thanks.

I mainly works on Dell's platform and this issue has been observed on
many different Dell platforms. And we also inform Intel about this,
but it seems there is no progress from the firmware side.

We have EC team to check what happens, and from their log, EC already
sent out the completion event, but OS didn't receive it.
I'm not sure if OS may have the chance to miss one, but re-check it
manually after timeout, we found the complete flag has been set.

I can't recall if HP is affected, we have merged this patch in our
kernel, so I didn't see this issue for a long time. But you can
search "linux PPM init failed timeout" and found some reports on
different platforms.
>
> Thanks,
>
> > Fix this by polling CCI once via poll_cci() on timeout.  If the relevant
> > completion bit is already set, the EC finished silently; fall through to
> > out_clear_bit so the normal read_cci()/read_message_in() path retrieves
> > the data and ucsi_run_command() issues ACK_CC_CI as usual.  Only return
> > -ETIMEDOUT when the EC has genuinely not completed the command.
> >
> > Guard the poll_cci() call with a NULL check: if a backend does not
> > provide the op, skip the poll and keep reporting -ETIMEDOUT rather than
> > dereferencing a NULL function pointer.
> >
> > Fixes: 584e8df58942 ("usb: typec: ucsi: extract common code for command handling")
> > Cc: <stable@vger.kernel.org> # 6.14+
> > Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> >
> > ---
> > v3 -> v4:
> > - rebased onto usb-next (applies cleanly, no functional changes)
> > v2 -> v3:
> > - rebase and resolve conflicts against v7.2
> > - Invert the post-timeout completion check so the empty "silent
> >   completion" branch falls straight through to out_clear_bit instead
> >   of being an empty if {} with the real logic in the else, as pointed
> >   out in Greg's review.
> > v1 -> v2:
> > - Add Cc: <stable@vger.kernel.org> # 6.14+ as flagged by Greg's patch bot:
> >   the Fixes: tag targets a commit already in released kernels, so the fix
> >   must be nominated for stable.  Scoped to 6.14+ because poll_cci only
> >   exists from that release (absent in 6.11-6.13).
> > - Guard the poll_cci() call with a NULL check to avoid dereferencing a
> >   NULL function pointer when a backend does not provide the op.
> > ---
> >  drivers/usb/typec/ucsi/ucsi.c | 24 ++++++++++++++++++++++--
> >  1 file changed, 22 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> > index 78c3d8105522..cf5d3d2fd17a 100644
> > --- a/drivers/usb/typec/ucsi/ucsi.c
> > +++ b/drivers/usb/typec/ucsi/ucsi.c
> > @@ -92,8 +92,28 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
> >  		goto out_clear_bit;
> >
> >  	if (!wait_for_completion_timeout(&ucsi->complete,
> > -					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
> > -		ret = -ETIMEDOUT;
> > +					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
> > +		u32 polled_cci = 0;
> > +
> > +		/*
> > +		 * Notification from EC did not arrive.  Poll once to check
> > +		 * whether the PPM actually finished without firing a notify.
> > +		 * If poll_cci() is missing or fails, polled_cci stays 0 and we
> > +		 * correctly report -ETIMEDOUT below.
> > +		 */
> > +		if (ucsi->ops->poll_cci)
> > +			ucsi->ops->poll_cci(ucsi, &polled_cci);
> > +
> > +		/*
> > +		 * If the relevant completion bit is not set, the EC has not
> > +		 * completed the command; report the timeout.  Otherwise fall
> > +		 * through to out_clear_bit, which reads CCI+data normally,
> > +		 * and ucsi_run_command() will issue ACK_CC_CI as usual.
> > +		 */
> > +		if (!((ack && (polled_cci & UCSI_CCI_ACK_COMPLETE)) ||
> > +		      (!ack && (polled_cci & UCSI_CCI_COMMAND_COMPLETE))))
> > +			ret = -ETIMEDOUT;
> > +	}
> >
> >  out_clear_bit:
> >  	if (ack)
> > --
> > 2.53.0
> >
>
> --
> heikki
