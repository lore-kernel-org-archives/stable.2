Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719613;
	b=nwZy6KKxzbNmPuO/cjBYXHS0XyUv7KSQkWahK0WOi98HV8EYfwgBXGfHvOGZCll3lAp5
	 L+Ehca9BqKdud3Ubo5C+/sgJQ6WoSR55qwNQUh7k4W70k++oeJ56DS+g7UnGq6CCoVQtZ
	 6m8+Q1onbOkyk47yOZ5q1X1+3ni8ciEL/bYlu/1rxGDc1f0r6qhy+SLxSynhBQdgBgPFP
	 O9wcu3fOpHMrRmzFH8gAKMD/ojBoVzYcpNzhhaNJya5MIdSgmwldqxm4HiURw8UTCtUlh
	 J9oFlMMV6ULHs5EGy+Qg7NGH4VvpTr9hKdKtTFb5+GGunjLyfqK/XzxKrYPd8IvK8lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719613;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=U6Jyp/6Ga2vB/c85gwNy9COsmzxiZln5is82+WBQ93Q=;
	b=uzvl2VMIXtyEo8fkE6y+4TwsuLT+6Q7P7XZgvFgdRzTXrsFqApUBlXWj6OJK3Kujy8Vo
	 wNt1vdd5uN7MqEJbcvntFw1v1BkJmGil1IGFesG3V8qOHBSaLKEz+88fPCVAwdgnHB2EG
	 mi6X8z5YXjEO7uH6bSiHUW997MBZY2+be74f0a0LprxqaxHyQ1HXCV6ijwqL9AEAdB7pZ
	 MaT8vQSmCkFxxjWZBc8znwM7Y3/MV9zzA85DdUfSvkSjeWgbav3hW9n08KCKMmvlKEga1
	 /1PF+x+2cd03g4YkHRytYWfx7ZrnnhJdey/IwwNru4V453bE6XNWznZpZ4GtjqSfEOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tAdVBvUn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FNHrWAAw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FebKUxES;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q4QOSwM9;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D4E606A68A;
	Tue,  8 Dec 2026 08:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D4E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tAdVBvUn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FNHrWAAw;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FebKUxES;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q4QOSwM9
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 807D5337DB;
	Tue,  8 Dec 2026 08:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719610; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=U6Jyp/6Ga2vB/c85gwNy9COsmzxiZln5is82+WBQ93Q=;
	b=tAdVBvUnnTL0iDZYBLH2aeI5a/iXYj70WPKLJixRBqjjYoKUUN+bQTG9tBseF0Hc2vFyEJ
	QX2N5/4vORNnLRc2HS/dTHT5Obo2U5qViLIgQTKlHidOH5kyRRyYI4ddoYdVy1BKD4J+vL
	enbqmj+uogBhLgjeZ7MPU5EbAgnqgLM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719610;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=U6Jyp/6Ga2vB/c85gwNy9COsmzxiZln5is82+WBQ93Q=;
	b=FNHrWAAwOgoAR8CUCE+U0SQXzTDjPZUmfSn/raYBolB4puJJACkKU1y94c/b1r6Rx1U1qT
	1xD9hHU2PWaK10DA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=FebKUxES;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Q4QOSwM9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719609; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=U6Jyp/6Ga2vB/c85gwNy9COsmzxiZln5is82+WBQ93Q=;
	b=FebKUxESyD2MIFIaZARhJM6nqGGhOS/VQb3rSq6tVIxXnJX5IBsquucXuVUxLCCYOqfdvG
	pTNJ/PdCh3j+6pWMxY3Yfp85f89YUmph0Bv0yQLScwUqJGFDWYl6qn2S1jrdIkuxu0Wq/G
	bWUgqDoBBHjoRq6y2lr8LfMEHjSZxIQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719609;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=U6Jyp/6Ga2vB/c85gwNy9COsmzxiZln5is82+WBQ93Q=;
	b=Q4QOSwM9aFE4pBPxsDcuHm7rxtiEywFrAyWJJ2h6cAotdGUV3FTNsnz0diutIfROePDKA1
	2pCbm84XhPFeoCDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2816C134C6;
	Tue,  8 Dec 2026 08:46:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 01FCAPnDF2voNwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:46:49 +0000
Date: Tue, 08 Dec 2026 09:46:48 +0100
Message-ID: <877bhkp3bb.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Kagura <me@mail.kagurach.uk>,
	stable@vger.kernel.org,
	zhanjun@uniontech.com,
	kernel@uniontech.com
Subject: Re: [PATCH] ALSA: usb-audio: apply quirk for TTGK Technology ECHO-A
In-Reply-To: <20261208-sound-v1-1-07249d6ccc40@linux.dev>
References: <20261208-sound-v1-1-07249d6ccc40@linux.dev>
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
X-Rspamd-Queue-Id: 807D5337DB
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[kagurach.uk:email,suse.de:dkim,linux.dev:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Tue, 08 Dec 2026 07:51:49 +0100,
Cryolitia PukNgae wrote:
> 
> It(ID 3302:12c5 ECHO-A) reports a MIN value -15360 for volume control, but
> will mute when setting it less than -14464.
> 
> Thanks to my girlfriend Kagura for reporting this issue.
> 
> Cc: Kagura <me@mail.kagurach.uk>
> Cc: stable@vger.kernel.org
> Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

Applied to for-next branch.

> ---
> I suspect this issue is much more widespread than the number of
> existing kernel quirks suggests. Many affected users probably just
> look for workarounds on forums or IRC, rather than investigating the
> underlying hardware behavior and reporting it to the kernel developers.
> 
> The ArchWiki [1] even documents this symptom and recommends bypassing
> hardware volume control entirely. Interestingly, the device reported
> in the referenced PipeWire issue [2] (0d8c:0012) is now covered by
> QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE.
> 
> Would it make sense to introduce a per-device module parameter to
> override the minimum playback volume, similar to the existing
> quirk_flags parameter?
> 
> This would allow users to verify the correct minimum volume without
> rebuilding the kernel, and give us a more appropriate workaround to
> recommend to downstream users instead of disabling hardware volume
> control altogether.

The minimum volume override is a quirk, but the problem isn't it's
trivial to provide in a generic and well-readable form that suits with
a single module. 

If you have a good idea, just submit an RFC patch.


thanks,

Takashi
