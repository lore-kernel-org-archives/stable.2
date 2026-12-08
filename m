Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719062;
	b=D37Cf/e4/atlX6KkSbumCXjHeYMLRjVp+Z2pyPC/g+42Tj2enXY54ApZwLxFZcfJeveC
	 PWNl4D7M+lXQuoHETtX1jlbejusEutRduWq0DMnHKSB2ps8U+ZT16dg1Dgh3OYpakVSPH
	 6TfFqXZ4fenNgfjCoL1HNaQHg4a62MU2PcUSvYjffekEOl1Ewv5NzgQ09pd7w6krT5ofK
	 2//o/bbITP7F8GMT6GthdmjAhbnK6mM6rs8s60I49X80SSCVEshtpTj3kjkpvCFADZWEJ
	 dMRZTotIcXgD7vqw0Lz5SvUMbWJjhHQUPTEeXzs8NvHaNPhM/hz1ySIOZEoNjKHXS7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719062;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=gsx4x5XxT72Ae0tuBnNR0iPc1+7d0KyaMt++/KeE4wU=;
	b=naHWC6YXQjO4eWdjvMwAALvrQMsEjk96L+SUrp+6dYSpssBVHn4FIZVoSv0V2ohCmmmr
	 +184pwU31JQUlWRlJcD36B8tBkDNzxaksX151Gp9Sf4rBSxkGAJbimbOzzTsieaeKaa4v
	 EkY3dYGtyjtJMQeX6zzhrwT1KRAOL9Gag7ha5kyrDoV+ntWhr4Y9elUUi/Lo8OOsR/MKd
	 +RqHIul9uJD5kzSeGWOAK72+SrvNpbm3ndTuw8M7SOYHpSfTVqsXPXs28R4KgaI39GdPQ
	 Es7vimbLxLfNhr8hxzTxU5GM8No4zVQeib5lWu/3IqWun6oJNvUyVWjrOpJe8ztW9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AiCHZwo0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pVNWuAMb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="b3iXFHj/";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ujUxMZn6;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A05606A698
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A05606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AiCHZwo0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pVNWuAMb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b3iXFHj/;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ujUxMZn6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AB7B7202FD;
	Tue,  8 Dec 2026 08:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719049; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gsx4x5XxT72Ae0tuBnNR0iPc1+7d0KyaMt++/KeE4wU=;
	b=AiCHZwo06QxPv1LmYuuuDYcIUKmXtnPz4LJAwXkjbHmd40EE5ydzJCFISd0RhJE2zICF2N
	UkbwgtwdJS4M+CN4emiPdWc9Q+x1xkUJueoDsTdEzE/ZjSd2TS44oNm0eAh5vPQXbLBf1o
	b1YTwk4Bz84M/E38nR7Vi66nQznAPk4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719049;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gsx4x5XxT72Ae0tuBnNR0iPc1+7d0KyaMt++/KeE4wU=;
	b=pVNWuAMb//LdXOIxI73bIz5iWC1dxAQ7tqJrQ9E2kVwp1nrdm8rz2jOXHE9g51yIEEnXbK
	EwdNwDWl8gcU3cBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719048; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gsx4x5XxT72Ae0tuBnNR0iPc1+7d0KyaMt++/KeE4wU=;
	b=b3iXFHj/VUePUd38oNI8TDcZvEY297AqQEkIUwFcM6JJqQA/SD1CWoAV9Lx5avYz8cuEj+
	R2HFG5EzCJS+6bzLY7V+ACweEhV43+XwRrHPBDoiKz1AqagvYaI5nhKjbNvA8Gt0uEulOq
	cloztV8JN7DVSTon5JCJxmFyMkRLibE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719048;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gsx4x5XxT72Ae0tuBnNR0iPc1+7d0KyaMt++/KeE4wU=;
	b=ujUxMZn6wbUv7+EJj4VPqPKZmBP0USlY0j0rU866zOCr0yk8nYi5SYAR5TJlSw5oejQi1T
	oDeFKZ34VR37/6AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5E004134C6;
	Tue,  8 Dec 2026 08:37:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id bvzZDcjBF2viLQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:37:28 +0000
Date: Tue, 08 Dec 2026 09:37:27 +0100
Message-ID: <87h5gop3qw.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: J Sangster <jdsangster24@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap
In-Reply-To: <20261207165548.334403-1-jdsangster24@gmail.com>
References: <20261207165548.334403-1-jdsangster24@gmail.com>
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
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Mon, 07 Dec 2026 17:55:48 +0100,
J Sangster wrote:
> 
> Since commit c01fb2ed90c0 ("ALSA: usb-audio: Fix invalid UAC2/3 mixer
> unit matrix evaluation"), parse_audio_mixer_unit_v2() returns -EINVAL
> when the bmMixerControls bitmap doesn't fit in the descriptor.  The
> error propagates to the feature unit that takes the mixer as its
> source: parse_audio_feature_unit() returns before building any control,
> so the whole output path loses its volume and mute.  Before that
> commit, the parser stopped at the overflow and returned 0, and the
> units after the mixer got their controls.
> 
> The Creative Sound Blaster AE-X (041e:32b6, Realtek ALC4082) has two
> such mixer units, 36 and 42: 3 input pins, 2 output channels and
> bLength 16, i.e. no room for the 1-byte bmMixerControls that UAC2
> requires (bLength = 13 + p + N).  They feed FU 29 (Headphones OT 21)
> and FU 30 (Speaker OT 22).  Since the backport of the commit above
> (v7.3.6) the card logs
> 
>   usb 1-1: invalid channels for MIXER UNIT 36: input=3, output=2
>   usb 1-1: invalid channels for MIXER UNIT 42: input=3, output=2
> 
> and has no playback volume or mute at all.
> 
> Treat a missing or too short bitmap like a mixer without programmable
> controls: parse the sources, but create no mixer controls, so the
> bitmap is never read.  Unlike the parser before the commit above,
> which stopped at the first input pin, all sources are parsed now, so
> the feature units on the other input pins (on the AE-X, the mic
> monitor mute/volume units 35/38/41/44) get controls as well.  The
> limit of 256 matrix entries stays a hard error.
> 
> Fixes: c01fb2ed90c0 ("ALSA: usb-audio: Fix invalid UAC2/3 mixer unit matrix evaluation")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: J Sangster <jdsangster24@gmail.com>

Applied now.  Thanks.


Takashi
