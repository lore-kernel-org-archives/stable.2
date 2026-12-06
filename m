Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555466;
	b=uJ6AEB+YVtsz79CZn6PV4tY7LNCOZzex/mmQy5ecHyOTLoFKqocwz8CsRp4IuEz+LzSd
	 juazY1gmWjiRGuIeRB1obVxktnVe1zEKh0H7A5RJMqwqMVeEZdKEqqEhXoDSnDttYLNs1
	 jNn1DOCffFVDrA3xsam0KtVT0pQ0kN+hlKkyA4NP7ex5k+BzIJQJWh+Ny84BoQd3ZsXGT
	 dYZj0oRoNHHU5OqXeoW/RDpe3wgX8FwLjFpW2dEszDXccx9vZsXqI/XDV2CEJpd+F+OVy
	 WtmFZ++8S00wuEzX5ejTvyaeFVYBUDZdxb/VgenfxHIjO1LMwK5vEPSeyIYBTgTFX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555466;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=wINipkHlYSkvHOk5QjUtAlFHt6XnK2mdQyKQzAVGHDA=;
	b=aDaKAKsA7qtbVNNd6g4rvVEvTRcVNhgETndZW4pGJFFPgkXBZSPcoNsfaHK/USb62vtN
	 WDaHoPNJy72wPQhYH9YPg+xwp1JQ/HxEU9PHZNVQkCuB3OK9hVvxRrJ++tL9uhSKdBUjU
	 tIKFSL+qkx/klenIgZS6s8RL0yuktXEDoFtmuEUlQq8Vjq1tw0rVzERk0R6NFin4aGO8J
	 NTY+YjJKoAAv+qxGy4NzX6zF6pBF8kqtndN+OvAds7fYur+0Px2numGI54KdDxltDBk7C
	 fvjOCn70aBO5PF9goiCL9g3N9j82WRBOG8L9t7+smIlxTKhTGg5x69OUu39DN80gOvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=y5MBL4yQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=l0JFiE9A;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1yuAafPp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="aL3BHd/H";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15644606A31F;
	Sun,  6 Dec 2026 11:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15644606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=y5MBL4yQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=l0JFiE9A;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1yuAafPp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aL3BHd/H
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 721CA20D7E;
	Sun,  6 Dec 2026 11:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555464; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wINipkHlYSkvHOk5QjUtAlFHt6XnK2mdQyKQzAVGHDA=;
	b=y5MBL4yQkr0cE2hXc9DW1S6uXQc2FcMXjlmFj9UR6zb6kyUBGuqWrpJvM/ew2Y4xamF3dY
	Dr1lUhPSVBTyn8U1PzySKhzKz9JLDexroiz+PIUQ+ub9dzMRwf+AfM35JGFwovynk+RkkK
	OpBiS8TsAcrdP3cCjuMgxhkX4lscIPc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555464;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wINipkHlYSkvHOk5QjUtAlFHt6XnK2mdQyKQzAVGHDA=;
	b=l0JFiE9AA0dfW+91RK1TatP5CxI3cdXey9Hs/gq+1EHoCVdxLITXZPpOaD4dSr2jTow/kG
	KsaMxcQtwmMAfQBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555463; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wINipkHlYSkvHOk5QjUtAlFHt6XnK2mdQyKQzAVGHDA=;
	b=1yuAafPpjPLFpi60Ixi65tQ/11OwUbsLrLH3qxCksrtne28HdaBqTih3rszHTyuQWAGPpe
	IRf5ampA1/aq2pNu65fXnCnKR8GajH6Qc0i/vl2fIUW86bmkCaZczzklfQ/laKsQ4w7quv
	Q08kgBZOvNDDPh3bfKepRHz7Fua1Ooc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555463;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wINipkHlYSkvHOk5QjUtAlFHt6XnK2mdQyKQzAVGHDA=;
	b=aL3BHd/HkK2QhP9SiCPzu6Q1qFlMmN8MYIrOYImQWWIECPsDnNItvAk9h8e+4OywA4TOPV
	qZFMkwyAaBfd/4Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 179FA1352B;
	Sun,  6 Dec 2026 11:11:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cmFIOcZCFWvoAQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 11:11:03 +0000
Date: Sun, 06 Dec 2026 12:11:02 +0100
Message-ID: <877bhmslyx.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: line6: Fix endless MIDI transmit loop on closed substream
In-Reply-To: <20261204161327.16858-1-25031212351@stu.xidian.edu.cn>
References: <20261204161327.16858-1-25031212351@stu.xidian.edu.cn>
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
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Fri, 04 Dec 2026 17:13:27 +0100,
YuanZhe Liu wrote:
> 
> line6_midi_transmit() moves data from the rawmidi output buffer into the
> driver's MIDI buffer in a loop:
> 
> 	for (;;) {
> 		...
> 		done = snd_rawmidi_transmit_peek(substream, chunk, req);
> 		if (done == 0)
> 			break;
> 		line6_midibuf_write(mb, chunk, done);
> 		snd_rawmidi_transmit_ack(substream, done);
> 	}
> 
> snd_rawmidi_transmit_peek() returns -EBADFD when the substream has been
> closed or its runtime released, but the loop exits only on a zero return.
> line6_midibuf_write() turns the negative length into a no-op and
> snd_rawmidi_transmit_ack() fails without advancing the buffer pointers,
> so the loop spins forever.
> 
> That state is reachable when userspace closes the rawmidi output while a
> MIDI URB is still in flight.  snd_rawmidi_drain_output() skips the
> driver's drain callback when the wait is interrupted by a signal, and
> line6_midi_output_close() does not stop pending URBs.  When such an URB
> completes, midi_sent() calls line6_midi_transmit() for the already closed
> substream, and the CPU stays in the URB completion softirq without ever
> reporting a quiescent state.
> 
> Break out of the loop on any non-positive return, treating a negative
> error as "no data left", as was already done for the receive path in
> commit d683469b3c93 ("ALSA: line6: Fix endless MIDI read loop").
> 
> Fixes: 463a20fd3481 ("ALSA: rawmidi: Check stream state at exported functions")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
