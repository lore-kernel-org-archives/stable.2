Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733895;
	b=v/37Z6sP+mSakID7I6vKoZ9RvUPSh88wNIyAOdFaOIV/p6HbouHNGoWuJ0GBo2FI9pIH
	 SMw2rgz1avfPcPU8muLKjvMf0p3l+d1jQFEpoyy3md+ha76SYa2JYgNudWtHfPAyJJg+z
	 uDxyWFa3L3215ObgR8TyuXx8KVokYjxR9WqW6/kd+OZtFNTfzrrUvScHx4YPSceQ1UtV/
	 AVRCywoP8tyOtxWumFJelsF531m7RLd2BHSYgqzOQirdmrowZAqXpxucPeqWduxkMZpM2
	 d/q/PN00SgXR8Mrxx+bslqNco2aNkH5VYGngMZ4GPl2r9PCY/mNFbPGocaXLoxWhI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733895;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=dCdWviPgdDFQxDsNFVInKW8GnE9HohisoVatQ/V0tXI=;
	b=MC16jP3pRufcT25B0OwNnsga7ChoigkAkdgqn8Ms1Skr2nAwDsbMrtnBUHOBupvXUaam
	 7BQHpk3Y5G1gstoHPtDJPfV71iS+xqQ9P3d2ST4pWU97v8bEgTL0Hp2w/5rWO4WEnxPA0
	 3VPaneYY9x6WE0gOBrP4yHF4bOgnhtrFic06iBJ1B673uIbOtAR0U2EdsYLSO7H9/uCyY
	 k94r+h/PQPUPDHO+L/yuRLepRYF1W9D9bTk+/L2e8saEhJPfaSNOaBF94DX7rnlJNKUJz
	 X3ZlM+V6srvnQ6JWr4AsZj/lYBvMfb63InaRvZ76dnDLr1nY0AcpgAR/0uul7dSVNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=je2tTgSP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jjfyYZeO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=je2tTgSP;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jjfyYZeO;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80625606A31D;
	Tue,  8 Dec 2026 12:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80625606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=je2tTgSP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jjfyYZeO;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=je2tTgSP;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jjfyYZeO
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 30F011FDA0;
	Tue,  8 Dec 2026 12:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796733887; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dCdWviPgdDFQxDsNFVInKW8GnE9HohisoVatQ/V0tXI=;
	b=je2tTgSPeUZPjvPnG6tHWTkdedGuJ7ApLb8UFu3+IcVQdE180QyU7THwZJhyj1LxHYmAMJ
	XV8vkhhrB44byk4rK4yH/wkgi7NKd8OcAmnWU/5H66FqEI9BDDMx7gw47DqVQnpTq0TemL
	Bym6dgICcToAuv56ozX8fMr81X8hnok=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796733887;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dCdWviPgdDFQxDsNFVInKW8GnE9HohisoVatQ/V0tXI=;
	b=jjfyYZeO0fs/jNE2n5qiOQRci+xSOudxO1aZO5E8+gPzVMP6zQaPmjHwgDrKfsx3zk/r5r
	DmJMyQJieVJv2xBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796733887; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dCdWviPgdDFQxDsNFVInKW8GnE9HohisoVatQ/V0tXI=;
	b=je2tTgSPeUZPjvPnG6tHWTkdedGuJ7ApLb8UFu3+IcVQdE180QyU7THwZJhyj1LxHYmAMJ
	XV8vkhhrB44byk4rK4yH/wkgi7NKd8OcAmnWU/5H66FqEI9BDDMx7gw47DqVQnpTq0TemL
	Bym6dgICcToAuv56ozX8fMr81X8hnok=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796733887;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dCdWviPgdDFQxDsNFVInKW8GnE9HohisoVatQ/V0tXI=;
	b=jjfyYZeO0fs/jNE2n5qiOQRci+xSOudxO1aZO5E8+gPzVMP6zQaPmjHwgDrKfsx3zk/r5r
	DmJMyQJieVJv2xBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E156D134C6;
	Tue,  8 Dec 2026 12:44:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fe2HLr77F2vLNAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 12:44:46 +0000
Date: Tue, 08 Dec 2026 13:44:42 +0100
Message-ID: <87y0a0ndqd.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lee Jones <lee@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Uros Bizjak <uros@kss-loka.si>,
	Rob Hooft <hooft@chem.ruu.nl>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: opl3: Synchronise patch table updates with voice_lock
In-Reply-To: <20261208111125.2771875-1-lee@kernel.org>
References: <20261208111125.2771875-1-lee@kernel.org>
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
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,sashiko.dev:url];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,gmail.com,kss-loka.si,chem.ruu.nl,vger.kernel.org];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,sashiko.dev:url]
X-Spam-Score: -12.30

On Tue, 08 Dec 2026 12:10:34 +0100,
Lee Jones wrote:
> 
> snd_opl3_clear_patches() and snd_opl3_load_patch() mutate and free
> entries in opl3->patch_table without locking, racing with each other
> and with snd_opl3_note_on() (which holds opl3->voice_lock) to cause
> use-after-free and double-free.
> 
> Initialise opl3->voice_lock in snd_opl3_new() so it is ready before any
> hwdep ioctl or write arrives, pre-allocate new_patch before acquiring
> opl3->voice_lock in snd_opl3_load_patch(), simplify
> snd_opl3_find_patch() to a lookup-only helper that requires
> opl3->voice_lock, and detach opl3->patch_table under opl3->voice_lock
> in snd_opl3_clear_patches() before freeing the entries outside the
> lock.
> 
> Fixes: 224a033252bb ("[ALSA] opl3 - Use hwdep for patch loading")
> Closes: https://sashiko.dev/#/bug/linux-1685fe73-aa88-46fa-82a5-597daef0fdf2
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied to for-next branch.  Thanks.


Takashi
