Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635492;
	b=GjSldhQdJZubIKmdJuRN6wSaXeMRh+9x0owVPei/bipFwksNppfrID7CksGPfoixjKyT
	 oAZ7a/CSd9Hs/Nnlm5152SdaLjpvwXOrbnl/VagPB0ZSKAoRqEg5N2tDzzoasjv6YYN5R
	 p7qBSfir5l1PUdmN/7G6ohKSgYc9CnyenzQBp1Fl+Fp/aNsPCfvzZ3AD997uHsMHZDaqW
	 676px+3tphyRho47ClWZD3JTLvPHNgv/ZwSOpBoWGUHx96ZWF3e5j27B3EBVvsMm7X+sy
	 z3lJPvEL42hSxzRquG6bzTiHI8P99pQXgD3d6jHESh5omUW5hOUw87v6WJ1of9p6GQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635492;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=9Eo7YlnlcEcVhdFTO/CZ71QOhEnCmzhCEFCxDO8atSw=;
	b=impZr/tZIa//GVDVUZWc4WbpdSXfpl6rTMpQnhLMa/ImhBiq67PpnJxACYbxUtdT8+H1
	 KgN9ISNXBUfAAVgS0li7rZaTR7+ywyvDWYJn7Q8Wj97ga4iGWXu307of7/QxrjtAQCHWb
	 RlomTbf84q1Eh3E1Jl1zp9kTlN2iDhkJ9Q15JPWEt573YDtxgvegYzxcZZXeI6PtuguAG
	 rwOAsOtBlnXmozd3nJLSXzdijv57TqWNHtBwayLaWwS2o05XVWQBk0HL28SukcO2ykVFw
	 AuRlvrEbmZqsB9c2bM3h1YkJGLgTxQxesfguFGubSl8TMQLMzWMLlnmOtatKqiFmu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mANJKkzl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mz5xeNXk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mANJKkzl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mz5xeNXk;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FB7606A69D;
	Mon,  7 Dec 2026 09:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FB7606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mANJKkzl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mz5xeNXk;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mANJKkzl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mz5xeNXk
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2F8E5686F4;
	Mon,  7 Dec 2026 09:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796635374; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9Eo7YlnlcEcVhdFTO/CZ71QOhEnCmzhCEFCxDO8atSw=;
	b=mANJKkzlYV3roMg0KXWYn3WH7iPpJDmh38sy99SX645oh23ipzBqa4brefobaizA2qsi3g
	V+6rmCzeeQWn3HikOrBV+lwABHIcwACFW2OvQch/CTj24UApXJjVgalWZXxr1hFCnn2ssy
	egMJ0sdDYqHcC3rAFjBl6OIyS5RoIwk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796635374;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9Eo7YlnlcEcVhdFTO/CZ71QOhEnCmzhCEFCxDO8atSw=;
	b=Mz5xeNXkFA6CiNolrw0wnz3sfwiVbUiWcbiVgNBTu514qgj+eXyRAb7BHgHoRJnAntKRJt
	HZu6cgqqnr8Y1wDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796635374; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9Eo7YlnlcEcVhdFTO/CZ71QOhEnCmzhCEFCxDO8atSw=;
	b=mANJKkzlYV3roMg0KXWYn3WH7iPpJDmh38sy99SX645oh23ipzBqa4brefobaizA2qsi3g
	V+6rmCzeeQWn3HikOrBV+lwABHIcwACFW2OvQch/CTj24UApXJjVgalWZXxr1hFCnn2ssy
	egMJ0sdDYqHcC3rAFjBl6OIyS5RoIwk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796635374;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9Eo7YlnlcEcVhdFTO/CZ71QOhEnCmzhCEFCxDO8atSw=;
	b=Mz5xeNXkFA6CiNolrw0wnz3sfwiVbUiWcbiVgNBTu514qgj+eXyRAb7BHgHoRJnAntKRJt
	HZu6cgqqnr8Y1wDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AD1291352B;
	Mon,  7 Dec 2026 09:22:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 75XfIO16FmuJKwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 09:22:53 +0000
Date: Mon, 07 Dec 2026 10:22:53 +0100
Message-ID: <87mrqhqwb6.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Bharat Dev Burman <bharat.singh7924@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	stable@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming 15 dk-2xxx
In-Reply-To: <20261206163627.87681-1-bharat.singh7924@gmail.com>
References: <20261206163627.87681-1-bharat.singh7924@gmail.com>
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
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[13];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,kylinos.cn,gmail.com,realtek.com,cachyos.org,vger.kernel.org,perex.cz,suse.com,vivaldi.net];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Level: 
X-Spam-Flag: NO

On Sun, 06 Dec 2026 17:36:16 +0100,
Bharat Dev Burman wrote:
> 
> The mute LED on the HP Pavilion Gaming 15 dk-2xxx (PCI SSID 103c:88e5)
> does not work out of the box.
> 
> Add a quirk entry to map this device to ALC245_FIXUP_HP_MUTE_LED_COEFBIT,
> which was verified to control the mute LED properly by a laptop owner
> via hda-verb testing.
> 
> Signed-off-by: Bharat Dev Burman <bharat.singh7924@gmail.com>
> ---
>  sound/hda/codecs/realtek/alc269.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
> index a0fbcae31971..40442c19ccaf 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -7977,6 +7977,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
>  	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
>  	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
>  	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
> +	SND_PCI_QUIRK(0x103c, 0x88e5, "HP Pavilion Gaming 15 dk-2xxx",
> +		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
>  	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx (MB 88EB)",
>  		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
>  	SND_PCI_QUIRK(0x103c, 0x88ed, "HP Victus 16-e0xxx (MB 88ED)",

The patch can't be applied either Linus upstream or sound.git tree
for-next branch cleanly.  Please rebase and resubmit.


thanks,

Takashi
