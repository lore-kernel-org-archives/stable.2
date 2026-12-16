Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435953;
	b=FHX8jDdRj++SFv4IcjUMNDb0EjurgeL9sPGiK9La1KUM0wxAyu4YxkJv4YLOoiHgdvRF
	 y6HpOfdh1jyTkQpmD/Lvna0Vptf5i5uad16ewqale24gBAi4OD+G4F3OKz2gYToazM8Hr
	 jP5+pTBzIJX7UqTLAsulJMWVWuDy0K/6wHKxjyfFrq+bvaZclHWMP31zvLoM7BcEdG0k2
	 BotXMBu+tvh5lEzSUvicuJg48X9oh+sIUOOfRVaH9N5W7qy0B6E0gyqZCvZRdPt98/t91
	 UVUrmsuoUauGnLiEH/rOGOzIQrAhJvlCJpuA4vAiPP3OfdZjB01ViYnTqaWm+O4I/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435953;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=lOvhTGKS2ma/devj6/2fBt6lbScpwwNY2DcMqGGqFYc=;
	b=doF7Htn3kiwvq8+8w7L4f2D337/uB+1gAKc5ll2FH0BhIkI8RPs9SjjkMVlC4wiZ/05R
	 SQPDrO4bLO7fcMh60YUF3TENXlTqBtq5c+nWRtx5o83yh16IRsElgfVUFIW8nh2A4p3HF
	 CvLRan+jbIcmLQiqqvhvg7JW0ZeBH3O9svJOOzV0yZ1bT2XeW44J2s0CWilVyRw1zaVky
	 OJRa6q9o7yTNGfFFJzzaghWx//XsvGuFqpWhS73m2yHXiwZzq5hlxbslzm+mOOatNTnAH
	 6CodEAoyz8aFi0Gw4xK860E+IcLkFxAmbq4ruC3MwVUsX//WOyBuhtH/69nU/9R4Xew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=p67fMky+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WDkEsVAY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=p67fMky+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WDkEsVAY;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687DB606A32E;
	Wed, 16 Dec 2026 15:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 687DB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=p67fMky+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WDkEsVAY;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=p67fMky+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WDkEsVAY
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 021AE21BC7;
	Wed, 16 Dec 2026 15:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797435950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lOvhTGKS2ma/devj6/2fBt6lbScpwwNY2DcMqGGqFYc=;
	b=p67fMky+4TUGfFOMrV0JXBOWHmyzboeNi1cXnZw6jUtP4YM+VKyOIARVhjqPLnHd0znFi9
	BIL8Q2bO8Nv4Md+ATiAKITUYPC8wJZb9vbeFVbMAfK1uPpG3ubft7KPy7rKCLceXfHJqVP
	wh11iA7PfihpDa/mzkC/dRQVKvvgJkM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797435950;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lOvhTGKS2ma/devj6/2fBt6lbScpwwNY2DcMqGGqFYc=;
	b=WDkEsVAY2BpwsemVx8kVTfaSxxpla0U8sn8aXbRRzsKi/ebRwIat+8sssMCHbvoNDv0QVr
	7eiQ+MU7QDvgvcDg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=p67fMky+;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=WDkEsVAY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797435950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lOvhTGKS2ma/devj6/2fBt6lbScpwwNY2DcMqGGqFYc=;
	b=p67fMky+4TUGfFOMrV0JXBOWHmyzboeNi1cXnZw6jUtP4YM+VKyOIARVhjqPLnHd0znFi9
	BIL8Q2bO8Nv4Md+ATiAKITUYPC8wJZb9vbeFVbMAfK1uPpG3ubft7KPy7rKCLceXfHJqVP
	wh11iA7PfihpDa/mzkC/dRQVKvvgJkM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797435950;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lOvhTGKS2ma/devj6/2fBt6lbScpwwNY2DcMqGGqFYc=;
	b=WDkEsVAY2BpwsemVx8kVTfaSxxpla0U8sn8aXbRRzsKi/ebRwIat+8sssMCHbvoNDv0QVr
	7eiQ+MU7QDvgvcDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9138C13408;
	Wed, 16 Dec 2026 15:45:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2RUpHi2yImuucwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 16 Dec 2026 15:45:49 +0000
Date: Wed, 16 Dec 2026 16:45:49 +0100
Message-ID: <877bh91b6a.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH] ALSA: emux: register only the hwdep device in snd_emux_init_hwdep()
In-Reply-To: <20261216114746.115115-1-26031212453@stu.xidian.edu.cn>
References: <20261216114746.115115-1-26031212453@stu.xidian.edu.cn>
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
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 021AE21BC7
X-Spam-Flag: NO

On Wed, 16 Dec 2026 12:47:45 +0100,
Xincheng Wang wrote:
> 
> Registering a card can probe the EMU10K1 synth driver synchronously
> from device_add() for the sequencer device. At this point the device
> is still in SNDRV_DEV_BUILD because __snd_device_register() only
> updates its state after the registration callback returns.
> 
> When the synth probe creates the hwdep device, snd_emux_init_hwdep()
> calls snd_card_register() again. The second walk of the card's devices
> tries to add the same sequencer device twice. The nested device_add()
> fails with -EEXIST and clears dev->p, which the outer call then
> dereferences:
> 
>   kobject: kobject_add_internal failed for emu10k1-synth-0-1 with -EEXIST
>   KASAN: null-ptr-deref in range [0x0000000000000068-0x000000000000006f]
>   RIP: 0010:klist_node_init+0x24/0x150
>   Call Trace:
>    klist_add_tail+0x2a/0xe0
>    device_add+0x116c/0x18d0
>    snd_seq_device_dev_register+0x45/0x100
>    snd_device_register_all+0x113/0x1b0
>    snd_card_register+0x107/0x6e0
>    snd_card_emu10k1_probe+0xa57/0xe40
> 
> Register only the newly created hwdep device with
> snd_device_register(emu->card, hw), matching snd_emux_init_seq_oss()
> and snd_emux_init_virmidi().
> 
> Found with syzkaller in QEMU. Compile-tested on x86-64 with W=1.
> The fix has not been runtime-tested.
> 
> Fixes: 7c37ae5c625a ("ALSA: seq: Rewrite sequencer device binding with standard bus")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
