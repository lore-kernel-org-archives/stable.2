Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635471;
	b=Wa7+dbHyV23lC5NgbTVBrHsSheEIDDOE7zOb8k2P5QFxRQoOLau+nUb0XxdkL45RRdNE
	 baOPAXE13a0C6XQq6FxYJyDcOpFxRdeyhYj0pKJnK5MHVVD6ON5jCiCdvrk/xVD6kIEb+
	 N+wIK07xp9f1G/QUkM1hAWlNr9NnQfO3s01UfFx+sayd/zC7xy9EL1lURRJ5artaJrt/j
	 W4A0+Gh/Ej+2a55A3pehH77DTi5fexqxMv+54At7zQdlbr+HdvgkRqrlpngqk6PtEPX9S
	 ZBnTieq00nwuXfmwIUqReUe5yoV4p+C+6jx8ed23+/Ne8vIxJVZXRR3btIKfEegE2VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635471;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=OVv0bUZ+5CbvUwqoXjS+4tuKkUwf4hjwspukeZETyok=;
	b=wLp7en7QShPf/8detfS0oxmvkP5sXx1nFDG0k+5ENJmyYIAdEmBvFkrTt5pa4NHmytpY
	 cxGJK0AWcL651G7/cFl/cFv8DD3I1cjjKBCF86aKgSUcAbphT/OLeLDB4K3SwkeXJOShR
	 zi6rYyrG0Y0ZqGCjMxJDiNBiXUSfLCgupYAyXCkkT/fhbyo5zmbTH2JhzAb0pIM2JMDQ+
	 Oj7CbCidAOkEpWrehR2qRVt2ejpiFD2+7vyYKVAfB00jIWtCgFhnSI6RVzBJkrKHVae/Q
	 MOXSBXpvMJYSjjH7uBsnGIWex/3BEGNhLPyrlHrUioA2o6oaphBbY0ejUdZ2lumfzlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=U2e+8ZbJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mk4W8zj3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HGpTShK3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9dV43iWG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484D1606A31D;
	Mon,  7 Dec 2026 09:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=U2e+8ZbJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mk4W8zj3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HGpTShK3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9dV43iWG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2A6EA3F457;
	Mon,  7 Dec 2026 09:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796635123; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OVv0bUZ+5CbvUwqoXjS+4tuKkUwf4hjwspukeZETyok=;
	b=U2e+8ZbJbaLzk+uvcy6HVoy7JfpFgy5Cp2yh9Rv6eA8Wy3EtDeSCUff7PlN1Hwa3cMtXVF
	wLX0XTKFt7OeajhHmd54b8Gx4rlKvwS4fgsptACA5goygctP4bsmt9KeMEb52+vnyIbuFk
	o0koklB/gAP2LUXDepQpWPyB+mgPOm0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796635123;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OVv0bUZ+5CbvUwqoXjS+4tuKkUwf4hjwspukeZETyok=;
	b=mk4W8zj3n6lw0nWjU2w85fTXsul+mrUdK3xonfKIibuXBfhwm0wE/C9DNZl7Ns5CpxUbOY
	FDhUchNQkKs6b8Ag==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796635122; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OVv0bUZ+5CbvUwqoXjS+4tuKkUwf4hjwspukeZETyok=;
	b=HGpTShK36FHPaT+/5qyDC8aKrsWUaf5psdmXLEoeqlxL4KwFFkErOiv6BPvLE5Pf67MKLi
	S8YfclZOeebHJTFTisUZW2LY5FM6S7P/sUCLLecbCpYSPtAKhW/fg2Tl/ChCzaHGmzKoYC
	gYWu55tu1J1zejaU++POQCySarRwzew=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796635122;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OVv0bUZ+5CbvUwqoXjS+4tuKkUwf4hjwspukeZETyok=;
	b=9dV43iWGWbMzGAXjsuLuqudIxIErv3RMt9mmu8oKTsaKnKOhGtdT6aZiplkf0LFqFssrOC
	zqaPCQfd5y+k4zAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BC2451352B;
	Mon,  7 Dec 2026 09:18:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id W3zFIvF5FmvcJgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 09:18:41 +0000
Date: Mon, 07 Dec 2026 10:18:41 +0100
Message-ID: <87pkvdqwi6.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: ivan@novikov.lv
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Fix headset mic and buttons on Acer Predator PT315-53
In-Reply-To: <20261204-acer-pt315-headset-v1-1-de691e4afff5@novikov.lv>
References: <20261204-acer-pt315-headset-v1-1-de691e4afff5@novikov.lv>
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,novikov.lv:email]
X-Spam-Score: -12.30

On Fri, 04 Dec 2026 05:27:49 +0100,
Ivan Novikov via B4 Relay wrote:
> 
> From: Ivan Novikov <ivan@novikov.lv>
> 
> The Acer Predator Triton 300 PT315-53 (ALC295, SSID 1025:1540) leaves
> the combo jack mic pin (0x19) unconfigured in the BIOS, so a TRRS
> headset plugged into the combo jack has no working microphone.
> 
> Configuring 0x19 as a headset mic is not enough on its own: the pin's
> presence detect only reports a plugged mic once the jack has been put
> into headset mode, and the driver switches the jack to headset mode
> only while the headset mic is the selected input.  With auto-mic
> enabled the internal mic therefore always wins and the jack stays in
> headphone mode, which records nothing but noise.
> 
> Expose 0x19 as an always-present headset mic, disable auto-mic so the
> input is chosen by the user (selecting the headset mic switches the
> jack mode and runs the CTIA/OMTP detection), and enable the headset
> key detection so the inline volume buttons work.
> 
> Tested with a 4-pole CTIA IEM headset: the mic records with headset
> mode active, volume up/down keys are reported, and the internal mic
> keeps working when selected.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Ivan Novikov <ivan@novikov.lv>
> ---
> ALC2XX_FIXUP_HEADSET_MIC, used for several Acer Nitro models with the
> same codec, is not enough on this machine: it configures the pin but
> never switches the combo jack into headset mode, so the mic records
> only noise.  The new fixup follows alc287_fixup_legion_16iax10h_aw88399(),
> which combines alc_fixup_headset_mode_no_hp_mic(), alc_fixup_headset_jack()
> and suppress_auto_mic in the same way.
> ---
>  sound/hda/codecs/realtek/alc269.c | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)
> 
> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
> index a4b433387..30c09842d 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -3993,6 +3993,30 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
>  	}
>  }
>  
> +/*
> + * Acer Predator PT315-53: the BIOS leaves the combo jack mic (0x19) unconfigured.
> + * Its presence detect only works once the jack is switched to headset mode, which
> + * the driver does only while the headset mic is the selected input, so auto-mic can
> + * never pick it.  Expose it as an always-present headset mic with manual input
> + * selection (selecting it switches the jack mode), and enable the inline buttons.
> + */

Could you reduce the comments to a more concise one?
If it's given by AI, instruct so.

> @@ -9136,6 +9166,7 @@ static const struct hda_model_fixup alc269_fixup_models[] = {
>  	{.id = ALC285_FIXUP_HP_GPIO_AMP_INIT, .name = "alc285-hp-amp-init"},
>  	{.id = ALC236_FIXUP_LENOVO_INV_DMIC, .name = "alc236-fixup-lenovo-inv-mic"},
>  	{.id = ALC2XX_FIXUP_HEADSET_MIC, .name = "alc2xx-fixup-headset-mic"},
> +	{.id = ALC295_FIXUP_ACER_HEADSET_JACK, .name = "alc295-acer-headset-jack"},
>  	{.id = ALC245_FIXUP_BASS_HP_DAC, .name = "alc245-fixup-bass-hp-dac"},
>  	{.id = ALC256_FIXUP_HONOR_MRB_XXX_M1020_AUDIO, .name = "alc256-honor-mrb-xxx-m1020-audio"},
>  	{.id = ALC287_FIXUP_LENOVO_LEGION_AW88399, .name = "alc287-lenovo-legion-aw88399"},

We don't need a new model string unless it's inevitably required.
Usually user can apply the existing quirk with ID alias XXXX:YYYY,
instead.


thanks,

Takashi
