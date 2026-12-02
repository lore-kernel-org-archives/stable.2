Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225494;
	b=FDOfHsZ+Icj2ajc0Aw63LS6Q8U7rmkfYyF71q9NyUIISjcY7uohEsNeqiE5Qgs/7mMld
	 tk55tLKuQbePud5Xad61t0ju74BfqwZsmF/P8bSTyKr6d/NyBkRd+TqLtpCvf9cbUbV/P
	 UBmqoBexNdLOFN1FOKwkMj0BA4uHu9VKSE2/ED2Dyl2O4Yh1I32dmoKrj4YiJoxH/i0OQ
	 pY7VpRGHmRepa46Gpza4Thdsh1cGOhAhyIInB6lA33XaPyYXnBZCqFbx5CGPeqDFVFUIH
	 29q+ZqEbsWqXQ9nI8UQ7jiJTmJ9teSg82IwlNxDk+kI1jM0zwZqz2QO9pqoxFQ3R61Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225494;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=4Qh1SNk5D/SkQgmzyJIVfbfjHla3hFYxhCj1X/tnOcI=;
	b=r522ta7lbxgnDP6w92WW+azzc04jY5+9qiLxNK8BaXDDHqMql3Zvq5IycKmXASknQale
	 RF9fdW5k4KMsu2bsALZz1bVJshsIDTfOjJUHWJ08EJoC7eQVjeYcBWXiCu7nLubo/DQZW
	 K15gQ2mH4zUduTCbS0r+LLvOEupx65UKkUIAAnQsACrd16Tyc7YXWKkgzU+6nwAM+E2VZ
	 GjvTrD2grYmipbH1pz597POYpeitj5q0ryb7iFz+rz1tPXg1e6echJtwNZUmPiJT4BJxO
	 GNW52phirc5Zj1JHk1X3kmmru/2YU31mC2ZU8tIEaiQULEyGZRpJ3U4yStSafN1M+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=esGnP4+y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Ad24no6";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=esGnP4+y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Ad24no6";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30187606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30187606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=esGnP4+y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Ad24no6;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=esGnP4+y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Ad24no6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0BE82201C4;
	Wed,  2 Dec 2026 15:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796225485; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4Qh1SNk5D/SkQgmzyJIVfbfjHla3hFYxhCj1X/tnOcI=;
	b=esGnP4+yHO9R2ZTDkb0HlxCu13uHVV4hWSVH/yK4diFvwolGeRsgmMjF0OCN1vMLL45UHH
	QU2vwQt18UKYP5oquarcnNuhsOLOSF6ABpIC+c4Y0zuIKTP6ksJmIHXhTPl4/l70hVtfsV
	x9jGjRLXuh9Kmki8jYe6Tc/p+sD6AqY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796225485;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4Qh1SNk5D/SkQgmzyJIVfbfjHla3hFYxhCj1X/tnOcI=;
	b=/Ad24no6DeFRXMWVzyKw5LIjr9tnWqWSsX4LFg7q8x44snGdnlFjH8kOr75U8ms10lUeLV
	su3FFsn7K8UphSCQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796225485; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4Qh1SNk5D/SkQgmzyJIVfbfjHla3hFYxhCj1X/tnOcI=;
	b=esGnP4+yHO9R2ZTDkb0HlxCu13uHVV4hWSVH/yK4diFvwolGeRsgmMjF0OCN1vMLL45UHH
	QU2vwQt18UKYP5oquarcnNuhsOLOSF6ABpIC+c4Y0zuIKTP6ksJmIHXhTPl4/l70hVtfsV
	x9jGjRLXuh9Kmki8jYe6Tc/p+sD6AqY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796225485;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4Qh1SNk5D/SkQgmzyJIVfbfjHla3hFYxhCj1X/tnOcI=;
	b=/Ad24no6DeFRXMWVzyKw5LIjr9tnWqWSsX4LFg7q8x44snGdnlFjH8kOr75U8ms10lUeLV
	su3FFsn7K8UphSCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AE44A1348F;
	Wed,  2 Dec 2026 15:31:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id iN40Icw5EGsJJAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 15:31:24 +0000
Date: Wed, 02 Dec 2026 16:31:24 +0100
Message-ID: <87qzfzwvg3.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 3/3] ALSA: pcm: Clear mmap tail padding to avoid info leak
In-Reply-To: <20261202140117.1164633-4-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
	<20261202140117.1164633-4-ahmedabdelmoumen05@gmail.com>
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
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6]
X-Spam-Score: -12.30

On Wed, 02 Dec 2026 15:01:17 +0100,
Ahmed Abdelmoemen wrote:
> 
> snd_pcm_mmap_data() validates the request against
> PAGE_ALIGN(runtime->dma_bytes), so when the logical buffer is smaller
> than a page (e.g. 512 bytes via OSS SETFRAGMENT) userspace may map the
> whole page. The tail padding is backed by the same page and may hold
> data from prior use of the buffer. hw_params zeroes
> PAGE_ALIGN(dma_bytes) for MMAP-capable streams, but a stream mapped
> through the OSS path can be exposed without that memset having run.

Hmm, how does it happen?


Takashi
