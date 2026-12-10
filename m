Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891871;
	b=gvJPenX8bkkiVK4g4E8xgYNBvA8JhYjyE4KyyIoshNQYQlyqAMtyE4tBS/MeivCNhzVe
	 aOeb85G2jVRGMEkoT2SmhGLMD7wH71dYe8AxaFMb4ImtNwSq2AsgStnmUESwcl/aCHuRS
	 KFE+aK0Cl8CgQNFCVPPYddUqemac7GdjPlP0lZQ4TMz88zNrRzzp5uCEZiMa/51C7EKc0
	 GIWxpjXQd8LBmbbOYuZeGuxC5mZLySTR13X2BF9n5Z/H5Sy0tmf8A5yNnDJ3FNZWdVJWv
	 CrJIedB7obnONS7MfNFbCEiS4rbz38YCNv+VpZ4HQHeEkp1KUAwWol8s/YqwTjDOqbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891871;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=iasuwaHZZLsXmt2zpScl+o95lLmT+ww2nbTD+w5TgWA=;
	b=uczbAqLu4eXEYxhOSxJIN7nDnYr0o+c0JTUCWQtzee37Crqx4O1YAI8RzWrnwFybku5Q
	 G8OP9qLfyZz0l3jeGjYg0kYVx+WTlRVYKBBAi8nCZYuo8/CxHhUuI+rX10Piwybz4iJY4
	 GOghagSF5qqABjR6GzwYMLcP4+RzuMdewpuQfLsBNV9wUjuvpiW20F6KV2bGiaS+bL579
	 mCl6X4wOLy0PYeH4gMe+ag8WOQbv6utUN9iec8MAq/Ij0hNTVH7/tInEWSxml7BOFPrVR
	 syAJnqYj9+NBaf1zHfBtKITf3zQYutpQAQOfta4N8L2WtJRiH0lu1LlxAqskpvVMYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UPYqZ4jw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4qMfnipT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UPYqZ4jw;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4qMfnipT;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F1C606A339;
	Thu, 10 Dec 2026 08:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F1C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UPYqZ4jw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4qMfnipT;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UPYqZ4jw;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4qMfnipT
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3C9C82239D;
	Thu, 10 Dec 2026 08:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796891869; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iasuwaHZZLsXmt2zpScl+o95lLmT+ww2nbTD+w5TgWA=;
	b=UPYqZ4jwHNCLdxCafzMmjKXzKvb2O+dFpBxz5S0nSQmYk9y2dnYrMJeEvb0NfhnEbbBVT/
	l7/9X4w6LfV3NcMCrKNCs9qkdEFIlEgHlzbMueEc9DONJEiuuG9oZuprdGrmHG64Ed5FFb
	34XPVFcIWLgnboxTBGl+MRXhEAt6Q/4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796891869;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iasuwaHZZLsXmt2zpScl+o95lLmT+ww2nbTD+w5TgWA=;
	b=4qMfnipT8r/NanbGDSvdXNHrV0zkeE5oS7pQxUHgkAJkdbveB/2hNy7+qFJfZMJVcL25zM
	YrtXQWZNMr3RC7CA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796891869; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iasuwaHZZLsXmt2zpScl+o95lLmT+ww2nbTD+w5TgWA=;
	b=UPYqZ4jwHNCLdxCafzMmjKXzKvb2O+dFpBxz5S0nSQmYk9y2dnYrMJeEvb0NfhnEbbBVT/
	l7/9X4w6LfV3NcMCrKNCs9qkdEFIlEgHlzbMueEc9DONJEiuuG9oZuprdGrmHG64Ed5FFb
	34XPVFcIWLgnboxTBGl+MRXhEAt6Q/4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796891869;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iasuwaHZZLsXmt2zpScl+o95lLmT+ww2nbTD+w5TgWA=;
	b=4qMfnipT8r/NanbGDSvdXNHrV0zkeE5oS7pQxUHgkAJkdbveB/2hNy7+qFJfZMJVcL25zM
	YrtXQWZNMr3RC7CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E2D6213527;
	Thu, 10 Dec 2026 08:37:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id i6NRK9xkGmucbgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 08:37:48 +0000
Date: Thu, 10 Dec 2026 09:37:48 +0100
Message-ID: <87zeud8rab.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Seyediman Seyedarab <imandevel@gmail.com>
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer Kiyo X
In-Reply-To: <20261210054628.23447-1-imandevel@gmail.com>
References: <20261210054628.23447-1-imandevel@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Thu, 10 Dec 2026 06:46:28 +0100,
Seyediman Seyedarab wrote:
> 
> The microphone of the Razer Kiyo X webcam (1532:0e06) is a UAC1 device.
> Its capture endpoint (0x86) advertises the Sampling Frequency control,
> but the firmware stalls every GET_CUR request on it, so each probe logs:
> 
>   usb 1-3.3: 3:1: cannot get freq at ep 0x86
>   usb 1-3.3: 3:2: cannot get freq at ep 0x86
>   usb 1-3.3: 3:3: cannot get freq at ep 0x86
> 
> usbmon shows that the request is well formed (bmRequestType 0xa2,
> GET_CUR, wValue 0x0100, wIndex 0x0086) and is sent after the alternate
> setting is selected and a SET_CUR has succeeded. The device answers
> with a STALL (-EPIPE) at every one of its eight fixed rates, both at
> probe time and when the PCM is opened. SET_CUR itself is accepted:
> capturing at 8000, 16000 and 48000 Hz returns the expected number of
> frames, so the requested rate is in effect and only the readback is
> unsupported.
> 
> Add the device to the quirk table with QUIRK_FLAG_GET_SAMPLE_RATE so
> the readback is skipped.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Seyediman Seyedarab <imandevel@gmail.com>

Applied now.  Thanks.


Takashi
