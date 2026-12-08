Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718852;
	b=aom7Ca3X62xfPt19O+mNvJAaKIuRpKwC8wf1VQu7BwjqNItH7OeORXxOfBckOXGOX8kP
	 PG1CNSD72huT7UfIiZ6x7lci/rRIrUM9oKDpujxn1Hvg6Kb80czC4yEuJAIhEb7DdwQwL
	 UA0kDnF3eZ2Or3/tgZgxjSLUxAjhxzus+qhHPIAmMnNHuCYqxqF6i8y8ogNzZZ3dZnUIr
	 wlR2y/QzqSZvL6JdbginegsAQYGtnCECwtNw6U1AHHGCwMlzdJI+fEjiVnbv1WJ8E3ZlK
	 26KhDUW1s2uGm+kNoV3SUCr0Q1Fmk58iqQrc3fWx+05PvSSFLAEwK8Z3X8+FZn8/mJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718852;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=YMskjNHbIQhS6tCnD/neyVoJ8YNlq7Z06bC0EI9ajU8=;
	b=OS5XsnVz5TXgxxSGAtN+OdShipN56vdhve0Jh8bLtX/LOmEGcqK+YsIftCbrZHCvJoZy
	 LotDE5Nq3edOyGkLvijz2OZcL7LSZaQAeDpWteSZ0cpp5xo5ViNLyDQcXMSogWwRh8grU
	 TT5S0lpYtHSB5qYnD1j7q7M0vzTn+J5IX+kk3oh70oISU/TqFF/z683e4DLlSxpAfwHTD
	 VDa6Ru1VKteyASrKaQrH6vYeydV2P8Nhcj/ZSQokpZiVSkhwUJbTw+fFAxdgoTkK6WUCW
	 mdesUiMRSj5nAOU7iirn2gn6sqnc72JW7EHCdxAgRX3d9rx1JGij8gHklBdwzbj/0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IWcbc+Gt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=f0jnmwdW;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IWcbc+Gt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=f0jnmwdW;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8389D606A6A4;
	Tue,  8 Dec 2026 08:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8389D606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IWcbc+Gt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=f0jnmwdW;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IWcbc+Gt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=f0jnmwdW
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7F1FE33687;
	Tue,  8 Dec 2026 08:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796718842; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YMskjNHbIQhS6tCnD/neyVoJ8YNlq7Z06bC0EI9ajU8=;
	b=IWcbc+GtImErQrgjRxL8MelWJreEueLZUpxyZNYVt5FG3ricM4/I1YrHho5zXSbWsQRpQi
	yb9AFmaiv61XK5Z/7049aXGVsNwJrlrPVueiMws3sxCtqa5OQ9izumBNlLTaBR5AoSflX/
	ZHSd9TyAGjQdbAKbLhaNGsgkwobFLVM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796718842;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YMskjNHbIQhS6tCnD/neyVoJ8YNlq7Z06bC0EI9ajU8=;
	b=f0jnmwdWX3ChcicU/VGV/BDwNzEgFkLYNHIc+QHXwyseJBOvpkNeq9LDhpxwJAFw9XnJBm
	7sFw2Fh9qH01vjDw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=IWcbc+Gt;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=f0jnmwdW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796718842; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YMskjNHbIQhS6tCnD/neyVoJ8YNlq7Z06bC0EI9ajU8=;
	b=IWcbc+GtImErQrgjRxL8MelWJreEueLZUpxyZNYVt5FG3ricM4/I1YrHho5zXSbWsQRpQi
	yb9AFmaiv61XK5Z/7049aXGVsNwJrlrPVueiMws3sxCtqa5OQ9izumBNlLTaBR5AoSflX/
	ZHSd9TyAGjQdbAKbLhaNGsgkwobFLVM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796718842;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YMskjNHbIQhS6tCnD/neyVoJ8YNlq7Z06bC0EI9ajU8=;
	b=f0jnmwdWX3ChcicU/VGV/BDwNzEgFkLYNHIc+QHXwyseJBOvpkNeq9LDhpxwJAFw9XnJBm
	7sFw2Fh9qH01vjDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2A1DF134C6;
	Tue,  8 Dec 2026 08:34:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KvkYAfrAF2vLKgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:34:02 +0000
Date: Tue, 08 Dec 2026 09:34:01 +0100
Message-ID: <87jylkp3wm.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lee Jones <lee@kernel.org>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Uros Bizjak <uros@kss-loka.si>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6/9] ALSA: opl3: Synchronise patch table updates with voice_lock
In-Reply-To: <20261208081008.GN12361@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
	<20261207125829.3434236-7-lee@kernel.org>
	<87cxrdqk1a.wl-tiwai@suse.de>
	<20261208081008.GN12361@kernel.org>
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
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,perex.cz,suse.com,gmail.com,kss-loka.si,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[sashiko.dev:url,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 7F1FE33687

On Tue, 08 Dec 2026 09:10:08 +0100,
Lee Jones wrote:
> 
> On Mon, 07 Dec 2026, Takashi Iwai wrote:
> 
> > On Mon, 07 Dec 2026 13:57:36 +0100,
> > Lee Jones wrote:
> > > 
> > > snd_opl3_clear_patches() and snd_opl3_load_patch() mutate and free
> > > entries in opl3->patch_table without locking, racing with each other
> > > and with snd_opl3_note_on() (which holds opl3->voice_lock) to cause
> > > use-after-free and double-free.
> > > 
> > > Initialise opl3->voice_lock in snd_opl3_new() so it is ready before any
> > > hwdep ioctl or write arrives, pre-allocate new_patch before acquiring
> > > opl3->voice_lock in snd_opl3_load_patch(), and detach opl3->patch_table
> > > under opl3->voice_lock in snd_opl3_clear_patches() before freeing the
> > > entries outside the lock.
> > > 
> > > Fixes: 224a033252bb ("[ALSA] opl3 - Use hwdep for patch loading")
> > > Closes: https://sashiko.dev/#/bug/linux-1685fe73-aa88-46fa-82a5-597daef0fdf2
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Lee Jones <lee@kernel.org>
> > > ---
> > >  sound/drivers/opl3/opl3_lib.c   |  3 +++
> > >  sound/drivers/opl3/opl3_seq.c   |  2 --
> > >  sound/drivers/opl3/opl3_synth.c | 36 ++++++++++++++++++++++++++-------
> > >  3 files changed, 32 insertions(+), 9 deletions(-)
> > > 
> > > diff --git a/sound/drivers/opl3/opl3_lib.c b/sound/drivers/opl3/opl3_lib.c
> > > index ea9b258b1e4b..977d3918307a 100644
> > > --- a/sound/drivers/opl3/opl3_lib.c
> > > +++ b/sound/drivers/opl3/opl3_lib.c
> > > @@ -332,6 +332,9 @@ int snd_opl3_new(struct snd_card *card,
> > >  	opl3->hardware = hardware;
> > >  	spin_lock_init(&opl3->reg_lock);
> > >  	spin_lock_init(&opl3->timer_lock);
> > > +#if IS_ENABLED(CONFIG_SND_SEQUENCER)
> > > +	spin_lock_init(&opl3->voice_lock);
> > > +#endif
> > >  
> > >  	err = snd_device_new(card, SNDRV_DEV_CODEC, opl3, &ops);
> > >  	if (err < 0) {
> > > diff --git a/sound/drivers/opl3/opl3_seq.c b/sound/drivers/opl3/opl3_seq.c
> > > index 1004a7df1b8c..85fdd8736c64 100644
> > > --- a/sound/drivers/opl3/opl3_seq.c
> > > +++ b/sound/drivers/opl3/opl3_seq.c
> > > @@ -213,8 +213,6 @@ static int snd_opl3_seq_probe(struct snd_seq_device *dev)
> > >  	if (opl3 == NULL)
> > >  		return -EINVAL;
> > >  
> > > -	spin_lock_init(&opl3->voice_lock);
> > > -
> > >  	/* Initialize the timer before an attached port can receive events. */
> > >  	timer_setup(&opl3->tlist, snd_opl3_timer_func, 0);
> > >  	spin_lock_init(&opl3->sys_timer_lock);
> > > diff --git a/sound/drivers/opl3/opl3_synth.c b/sound/drivers/opl3/opl3_synth.c
> > > index 47a2486be46d..21e9aec66d05 100644
> > > --- a/sound/drivers/opl3/opl3_synth.c
> > > +++ b/sound/drivers/opl3/opl3_synth.c
> > > @@ -5,6 +5,7 @@
> > >   *  Routines for OPL2/OPL3/OPL4 control
> > >   */
> > >  
> > > +#include <linux/cleanup.h>
> > >  #include <linux/slab.h>
> > >  #include <linux/export.h>
> > >  #include <linux/nospec.h>
> > > @@ -242,13 +243,28 @@ int snd_opl3_load_patch(struct snd_opl3 *opl3,
> > >  			const unsigned char *ext,
> > >  			const unsigned char *data)
> > >  {
> > > -	struct fm_patch *patch;
> > > +	struct fm_patch *new_patch, *patch;
> > >  	int i;
> > >  
> > > -	patch = snd_opl3_find_patch(opl3, prog, bank, 1);
> > > -	if (!patch)
> > > +	new_patch = kzalloc_obj(*new_patch);
> > > +	if (!new_patch)
> > >  		return -ENOMEM;
> > >  
> > > +	guard(spinlock_irqsave)(&opl3->voice_lock);
> > > +
> > > +	patch = snd_opl3_find_patch(opl3, prog, bank, 0);
> > > +	if (patch) {
> > > +		kfree(new_patch);
> > > +	} else {
> > > +		unsigned int key = (prog + bank) % OPL3_PATCH_HASH_SIZE;
> > > +
> > > +		new_patch->prog = prog;
> > > +		new_patch->bank = bank;
> > > +		new_patch->next = opl3->patch_table[key];
> > > +		opl3->patch_table[key] = new_patch;
> > > +		patch = new_patch;
> > > +	}
> > 
> > Since this was the only caller of snd_opl3_find_patch() with
> > create_patch=1, it's cleaner to change snd_opl3_find_patch() to only
> > look up the entry, and drop the element creation, too.
> 
> Wilco.  Thank you.

Meanwhile I applied all patches except for this one to for-next
branch.  Please resubmit only this patch.


thanks,

Takashi
