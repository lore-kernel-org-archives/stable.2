Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717412;
	b=VARdBKlfL9PT73NMytJsHptLWoGRN6rwtzRqsFNQwkCQCarfj3vzVhNjCDjE7dXOOkml
	 1h8UutltelIGVhCbySQLqFCDKGAf9LEaVemmwaIbm4/vU5/8zs/8dRwegP+LCsuqHilVv
	 Aa9MbsnzGevDU3o7md/93ru0qHkeVVykxzwp/4I2UHmuE+vTMEoPRjZgDsBXFbVk+J4Vc
	 A4jHjAkb3/MLtwckp7XNl66o6x9ZwT1F9jx1iePFrsTqfaW/zaxrFfnADRuxJ4iDklRnk
	 amVCkvdnEmVhZaiNviqD6KY28tg9WjGh1FVBca9brI/UV8CYFcMN9OUuNTq8bG0oOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717412;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xqh49bGEXGtVhFu5+pv3yvAorn7rawEw/cG23X1/xZk=;
	b=wE1gZ1IPRBrSfaSIsaj/HCT0VDu8PdiEf3w3d2lbtS8SccymTKKL/wiNeCGFJwMEMYzP
	 cocYb0lrzoP4py7ghSywbTOAuoamxOcHzNWflPHbMy59/NPLqplJrPclGW3t8rGeVFXeh
	 +ZmebZnuWvjW16fwlCQoIhvzb4N5GeJwmQk6Zm6YHDNfUSAi5Gh4LfFV6bI2DZTt3Us83
	 Y0Yb+yu7YFiO9QBlg6UpHKOtNzhg72CWvsw43paZMYXLCKlKmybsRCFTKR/72Geno7FSf
	 Pvx9EyF4UVXen2QuK2Hb1GuPf1ygZdRyqPuwDV8opvjlIZ31Wma2fQ+rzIuJtnu5/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhFENmNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97F4606A31D;
	Tue,  8 Dec 2026 08:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhFENmNZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1D4C1F0092B;
	Tue,  8 Dec 2026 08:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717412;
	bh=xqh49bGEXGtVhFu5+pv3yvAorn7rawEw/cG23X1/xZk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AhFENmNZHFaI1/Lz1Kxhtq3ZukkiBNDCMR/N9NjPVvVQGaH89aCAf3nrf2/RxdvX2
	 /ajTEpJhKaW7QCtXVQzWABwVuxHCGskhQGoDoIVi6U01QKHOkp7rhv3aABaPq3gZ1e
	 60q9tyTSMzMWmbrAv6v7+SUVofbb6hYGarRgf73f43xLhKo6mvBqtrhf23Tg7z4J04
	 icjtuUplEbm7lu0x80W10eaBSCPfXF952PB2QiffjFxSlnKaEbiQ6kmro7y4QUgGyk
	 94h414BV2J8pvl1+EA56SJALd36X0B8ScMFBuJWrN9a51eDmefh5r861F/4SLKE87J
	 HW8odjOlvCfkw==
Date: Tue, 8 Dec 2026 08:10:08 +0000
From: Lee Jones <lee@kernel.org>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Cen Zhang <zzzccc427@gmail.com>, Uros Bizjak <uros@kss-loka.si>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6/9] ALSA: opl3: Synchronise patch table updates with
 voice_lock
Message-ID: <20261208081008.GN12361@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
 <20261207125829.3434236-7-lee@kernel.org>
 <87cxrdqk1a.wl-tiwai@suse.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87cxrdqk1a.wl-tiwai@suse.de>

On Mon, 07 Dec 2026, Takashi Iwai wrote:

> On Mon, 07 Dec 2026 13:57:36 +0100,
> Lee Jones wrote:
> > 
> > snd_opl3_clear_patches() and snd_opl3_load_patch() mutate and free
> > entries in opl3->patch_table without locking, racing with each other
> > and with snd_opl3_note_on() (which holds opl3->voice_lock) to cause
> > use-after-free and double-free.
> > 
> > Initialise opl3->voice_lock in snd_opl3_new() so it is ready before any
> > hwdep ioctl or write arrives, pre-allocate new_patch before acquiring
> > opl3->voice_lock in snd_opl3_load_patch(), and detach opl3->patch_table
> > under opl3->voice_lock in snd_opl3_clear_patches() before freeing the
> > entries outside the lock.
> > 
> > Fixes: 224a033252bb ("[ALSA] opl3 - Use hwdep for patch loading")
> > Closes: https://sashiko.dev/#/bug/linux-1685fe73-aa88-46fa-82a5-597daef0fdf2
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >  sound/drivers/opl3/opl3_lib.c   |  3 +++
> >  sound/drivers/opl3/opl3_seq.c   |  2 --
> >  sound/drivers/opl3/opl3_synth.c | 36 ++++++++++++++++++++++++++-------
> >  3 files changed, 32 insertions(+), 9 deletions(-)
> > 
> > diff --git a/sound/drivers/opl3/opl3_lib.c b/sound/drivers/opl3/opl3_lib.c
> > index ea9b258b1e4b..977d3918307a 100644
> > --- a/sound/drivers/opl3/opl3_lib.c
> > +++ b/sound/drivers/opl3/opl3_lib.c
> > @@ -332,6 +332,9 @@ int snd_opl3_new(struct snd_card *card,
> >  	opl3->hardware = hardware;
> >  	spin_lock_init(&opl3->reg_lock);
> >  	spin_lock_init(&opl3->timer_lock);
> > +#if IS_ENABLED(CONFIG_SND_SEQUENCER)
> > +	spin_lock_init(&opl3->voice_lock);
> > +#endif
> >  
> >  	err = snd_device_new(card, SNDRV_DEV_CODEC, opl3, &ops);
> >  	if (err < 0) {
> > diff --git a/sound/drivers/opl3/opl3_seq.c b/sound/drivers/opl3/opl3_seq.c
> > index 1004a7df1b8c..85fdd8736c64 100644
> > --- a/sound/drivers/opl3/opl3_seq.c
> > +++ b/sound/drivers/opl3/opl3_seq.c
> > @@ -213,8 +213,6 @@ static int snd_opl3_seq_probe(struct snd_seq_device *dev)
> >  	if (opl3 == NULL)
> >  		return -EINVAL;
> >  
> > -	spin_lock_init(&opl3->voice_lock);
> > -
> >  	/* Initialize the timer before an attached port can receive events. */
> >  	timer_setup(&opl3->tlist, snd_opl3_timer_func, 0);
> >  	spin_lock_init(&opl3->sys_timer_lock);
> > diff --git a/sound/drivers/opl3/opl3_synth.c b/sound/drivers/opl3/opl3_synth.c
> > index 47a2486be46d..21e9aec66d05 100644
> > --- a/sound/drivers/opl3/opl3_synth.c
> > +++ b/sound/drivers/opl3/opl3_synth.c
> > @@ -5,6 +5,7 @@
> >   *  Routines for OPL2/OPL3/OPL4 control
> >   */
> >  
> > +#include <linux/cleanup.h>
> >  #include <linux/slab.h>
> >  #include <linux/export.h>
> >  #include <linux/nospec.h>
> > @@ -242,13 +243,28 @@ int snd_opl3_load_patch(struct snd_opl3 *opl3,
> >  			const unsigned char *ext,
> >  			const unsigned char *data)
> >  {
> > -	struct fm_patch *patch;
> > +	struct fm_patch *new_patch, *patch;
> >  	int i;
> >  
> > -	patch = snd_opl3_find_patch(opl3, prog, bank, 1);
> > -	if (!patch)
> > +	new_patch = kzalloc_obj(*new_patch);
> > +	if (!new_patch)
> >  		return -ENOMEM;
> >  
> > +	guard(spinlock_irqsave)(&opl3->voice_lock);
> > +
> > +	patch = snd_opl3_find_patch(opl3, prog, bank, 0);
> > +	if (patch) {
> > +		kfree(new_patch);
> > +	} else {
> > +		unsigned int key = (prog + bank) % OPL3_PATCH_HASH_SIZE;
> > +
> > +		new_patch->prog = prog;
> > +		new_patch->bank = bank;
> > +		new_patch->next = opl3->patch_table[key];
> > +		opl3->patch_table[key] = new_patch;
> > +		patch = new_patch;
> > +	}
> 
> Since this was the only caller of snd_opl3_find_patch() with
> create_patch=1, it's cleaner to change snd_opl3_find_patch() to only
> look up the entry, and drop the element creation, too.

Wilco.  Thank you.

-- 
Lee Jones
