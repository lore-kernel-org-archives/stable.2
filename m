Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373477;
	b=eRlQIfSkUXHZXf0K6hxW2jOsh9mkPLIZm0gt8jYQM/CJDLyaJFmDy0pK9MOOussNz23T
	 /ItoOLkso0PpRJUUNs2rrvO6JtuvNwkJ0szvHFhyFPxofnTY6Oo6L78T2SaSPcitk2O82
	 MbpaHx+D/MmXX+d5KUYa/hs+tqGvO05Q68MPPItE16dUorwpReML8F1hUEu2cWF1+ggAZ
	 Nk5VA3AbdhX9VoOgl7D3xGbPjxE9N1Toswej0Mm64UAKCoRfGenSqO0O2dceK8WA1lKu1
	 eHLubp+ItMom8RjiNhHanDMJNZHV2Lw+HiQFk7W69XGqnlkkyk9kk0XhQNLglW3oO3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373477;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=pfIzw5X50Jp46gRarX0ICL2mSksLLcp1b5YIckaJ7oA=;
	b=u1Z4rhT5fn33mZ9cQBgvyWZ0qH0z4L8gmW4aiBe5GoZQUdPxQDB6nI+yFQ9V4VaUXI7/
	 UcIV/LU8KpVEJSsmRrDaLQ9LtjQO3ob92d4F8f97+4Qazo82fvu6WMqvwCV8B2Hf1uBSJ
	 hmWzl/zEpNYtG0nQ4Qn5qpISSL3lUwOW+ZNefWZIyjZl7IqjqPOcQbXee+ce9caybjz3P
	 agfTsf5K47eWZuQKIyNcVvkNdBrQtkqzPnNW0VXEayO4sLqst6lWc5pqTSw7XUrghjY8x
	 xiur0CLViLZHIV9j8hVjsJeYYG3XG0igG5w10BvLg/GO5xtjZVHUHhr5NOg9kRhUWSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZP7DElAL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VIk72ceq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZP7DElAL;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VIk72ceq;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575BF606A691;
	Fri,  4 Dec 2026 08:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575BF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZP7DElAL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VIk72ceq;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZP7DElAL;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VIk72ceq
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 66C401F812;
	Fri,  4 Dec 2026 08:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796373473; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pfIzw5X50Jp46gRarX0ICL2mSksLLcp1b5YIckaJ7oA=;
	b=ZP7DElALWo6A4ufgWuclnqfMJG0lwZGuL2vCEgOP0FUnrJJzHdpQ42F6Rr36yTwnM50hbM
	v6TsGa0oElHrx9D1NBHN55ajI/Bv6Cej1TmwQOGFzxEqb3XrVErddFzijecpTuDaqgDNHT
	0ugtKMlixTh2ZfeZrhPgFS5vpDXR/GU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796373473;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pfIzw5X50Jp46gRarX0ICL2mSksLLcp1b5YIckaJ7oA=;
	b=VIk72ceqjQS0yfAT6aJMDK2n5G36tBwG69M4moZSzKUm2Z1vKPgxAT0WZ+3MPiUeZDn6/z
	suDf/5JjEbmfLNDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796373473; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pfIzw5X50Jp46gRarX0ICL2mSksLLcp1b5YIckaJ7oA=;
	b=ZP7DElALWo6A4ufgWuclnqfMJG0lwZGuL2vCEgOP0FUnrJJzHdpQ42F6Rr36yTwnM50hbM
	v6TsGa0oElHrx9D1NBHN55ajI/Bv6Cej1TmwQOGFzxEqb3XrVErddFzijecpTuDaqgDNHT
	0ugtKMlixTh2ZfeZrhPgFS5vpDXR/GU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796373473;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pfIzw5X50Jp46gRarX0ICL2mSksLLcp1b5YIckaJ7oA=;
	b=VIk72ceqjQS0yfAT6aJMDK2n5G36tBwG69M4moZSzKUm2Z1vKPgxAT0WZ+3MPiUeZDn6/z
	suDf/5JjEbmfLNDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2A30F1342D;
	Fri,  4 Dec 2026 08:37:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wZqVAOF7EmsMXwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 08:37:53 +0000
Date: Fri, 04 Dec 2026 09:37:52 +0100
Message-ID: <87ld65tp9b.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ezra Khuzadi <ezrakhuzadi@gmail.com>
Cc: linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Add quirk for HP Spectre x360 15-eb0xxx
In-Reply-To: <CAAi7oK5ufiZdnojEoSXNL4JyMgz0LsbCbqxXFirrywzEqSoHoA@mail.gmail.com>
References: <CAAi7oK5ufiZdnojEoSXNL4JyMgz0LsbCbqxXFirrywzEqSoHoA@mail.gmail.com>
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
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[uci.edu:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_TLS_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Thu, 03 Dec 2026 07:03:06 +0100,
Ezra Khuzadi wrote:
> 
> Add subsystem ID 0x86e5 for HP Spectre x360 15-eb0xxx so that
> ALC285_FIXUP_HP_SPECTRE_X360_EB1 (GPIO amp-enable, mic-mute LED and
> pinconfigs) is applied.
> 
> Tested on HP Spectre x360 15-eb0043dx (Realtek ALC285, SSID 103c:86e5).
> 
> Changes in v2:
> - Resubmit to linux-sound@vger.kernel.org (v1 was incorrectly sent
>   to linux-kernel@vger.kernel.org)

Don't forget to put maintainers to Cc, too, not only sending to the
ML.

> - Rebase onto current mainline (7.4.0-rc5, HEAD d06ce6f1eb5ee):
>   the quirk table has moved from sound/pci/hda/patch_realtek.c to
>   sound/hda/codecs/realtek/alc269.c
> - Fix tabs/whitespace (single leading tab, as in the surrounding
>   entries) and verify the patch applies cleanly before sending

This submission looks still broken.  Please test to submit to yourself
and verify that all works fine beforehand, then submit v3.


thanks,

Takashi


> Signed-off-by: Ezra Khuzadi <ekhuzadi@uci.edu>
> ---
>  sound/hda/codecs/realtek/alc269.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/sound/hda/codecs/realtek/alc269.c
> b/sound/hda/codecs/realtek/alc269.c
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -7808,6 +7808,7 @@ static const struct snd_pci_quirk alc269_fixup_tbl[] = {
>  	SND_PCI_QUIRK(0x103c, 0x86c7, "HP Envy AiO 32", ALC274_FIXUP_HP_ENVY_GPIO),
>  	SND_PCI_QUIRK(0x103c, 0x86c8, "HP Laptop 14s-dr1xxx",
> ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
>  	SND_PCI_QUIRK(0x103c, 0x86e2, "HP Pavilion 15-cs3xxx",
> ALC269_FIXUP_HP_MUTE_LED_MIC3),
> +	SND_PCI_QUIRK(0x103c, 0x86e5, "HP Spectre x360 15-eb0xxx",
> ALC285_FIXUP_HP_SPECTRE_X360_EB1),
>  	SND_PCI_QUIRK(0x103c, 0x86e7, "HP Spectre x360 15-eb0xxx",
> ALC285_FIXUP_HP_SPECTRE_X360_EB1),
>  	SND_PCI_QUIRK(0x103c, 0x863e, "HP Spectre x360 15-df1xxx",
> ALC285_FIXUP_HP_SPECTRE_X360_DF1),
>  	SND_PCI_QUIRK(0x103c, 0x86e8, "HP Spectre x360 15-eb0xxx",
> ALC285_FIXUP_HP_SPECTRE_X360_EB1),
