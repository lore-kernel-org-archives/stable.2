Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651286;
	b=NbaX/+99LMSjkvtQjE4z/Uv6urZ/kNJijX5E2XxgsHrVpMVjbKDSftefI7PKdy7tIp76
	 tbuYKc2/9XP/2wCddP1abf5GOkuNUzYF3gjVlEoSCHNwhjnLclhUVHh2peZXF4m9ZYlA1
	 KHPW6jPSgTHHZt3QxoM848LOvB6kCI4RbkqsqlTPAtGfo//j7GGhoSapntO0yC2N28kfH
	 y5zum6GkU+w4E8pkSsRxA44GTBWVYAWkrUGAO7hCWqq9nbUO+aGiiJh6sMGtvYPa+Sr4P
	 kDz+p8twdcuYagLu/ACMGtgVbpLJllFpXRmGdb4icQ+cKU3x/dv1QPXkLeVHFVjD50Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651286;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=30giZjruALZygC4HJkhIBvRtkJd6fVgbwSCcQGKu4oo=;
	b=lqwjfKoXQGKx8kDkfWEOBIl/8Xo0gvy7ZG2OvEW0cYH/22LNee5tO13DqcfrsRvctSj9
	 r9aMA8p7id2hT7b9kA21gkRA+YpzMm/WM1nwQlBo6ynGrlhjCasuD85MNz7TqHHSGkIBx
	 yj3bwoqWEWEohvHTH4cI6EdKmk98UP06B6P3qRA706zinLMWR6aSagQK0XfNAhHd6aEJL
	 gc+glVFwm4An1zOtVmXsanw+QMoB2jwpCb5uzQMjJZb7ibr/pWkWgHBuWfeny14LKuAnI
	 9go4qo6IOqAQKePwS9mI/N/XsIkGggQLuuHY4YH05YEXycW1R65qkRGVLHm1h5T1wLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BQIylBuE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Gw6y13tj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BiFqfRlN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t+ucsP1u;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95BC606A332;
	Mon,  7 Dec 2026 13:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95BC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BQIylBuE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Gw6y13tj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BiFqfRlN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t+ucsP1u
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DFE015FEC0;
	Mon,  7 Dec 2026 13:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796651283; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=30giZjruALZygC4HJkhIBvRtkJd6fVgbwSCcQGKu4oo=;
	b=BQIylBuEvI3wimYTWbEcR6frgFiXwXDcmbu8B8ma7SYQehsRJxgACZ0tLGusJV+8W72UQC
	lAlC8kcXpDkhXXyUC/+s2pdSDm0fZ/Gc0ZvsaiCG3JeYOuBdbtZ54EcyXUfWkEguHXi7+c
	ucYDzaELOREDGt80EKuRAVvP5qQRsLs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796651283;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=30giZjruALZygC4HJkhIBvRtkJd6fVgbwSCcQGKu4oo=;
	b=Gw6y13tjnS402f5y2XyJlFEFayRWcHB0WgjWuNnDcHuL/qaSHb662A0avzEracpmPEdUW8
	81YMdWakdSH/ASBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796651282; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=30giZjruALZygC4HJkhIBvRtkJd6fVgbwSCcQGKu4oo=;
	b=BiFqfRlNvaKjLcaZDFm8X1SQ0fKP0SUHYk1+c9RqR36tcg6y/fEXDqsXiL6IipBITGBFcI
	7XgPz2yynrPaiT+yibBHgDHNfGWgU+X8vOhJQb2sl9UYP08Ohr1g2M3nRx+dBUYW5ZoRJS
	Zt/WPXqTeH5euaGvyR87vGkcFgE3eAg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796651282;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=30giZjruALZygC4HJkhIBvRtkJd6fVgbwSCcQGKu4oo=;
	b=t+ucsP1uDUbc+rtAAiSYRY5pQWAk2Ratv8pjr0TUdBcflQFcP+dtfFfr0KouiWvKH+1NHH
	DKznHay08AiiRWDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7FDE3134C6;
	Mon,  7 Dec 2026 13:48:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /76jFRK5Fmt8QAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 13:48:02 +0000
Date: Mon, 07 Dec 2026 14:48:01 +0100
Message-ID: <87cxrdqk1a.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lee Jones <lee@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Uros Bizjak <uros@kss-loka.si>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6/9] ALSA: opl3: Synchronise patch table updates with voice_lock
In-Reply-To: <20261207125829.3434236-7-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
	<20261207125829.3434236-7-lee@kernel.org>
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
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,gmail.com,kss-loka.si,vger.kernel.org];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[sashiko.dev:url,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Mon, 07 Dec 2026 13:57:36 +0100,
Lee Jones wrote:
> 
> snd_opl3_clear_patches() and snd_opl3_load_patch() mutate and free
> entries in opl3->patch_table without locking, racing with each other
> and with snd_opl3_note_on() (which holds opl3->voice_lock) to cause
> use-after-free and double-free.
> 
> Initialise opl3->voice_lock in snd_opl3_new() so it is ready before any
> hwdep ioctl or write arrives, pre-allocate new_patch before acquiring
> opl3->voice_lock in snd_opl3_load_patch(), and detach opl3->patch_table
> under opl3->voice_lock in snd_opl3_clear_patches() before freeing the
> entries outside the lock.
> 
> Fixes: 224a033252bb ("[ALSA] opl3 - Use hwdep for patch loading")
> Closes: https://sashiko.dev/#/bug/linux-1685fe73-aa88-46fa-82a5-597daef0fdf2
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  sound/drivers/opl3/opl3_lib.c   |  3 +++
>  sound/drivers/opl3/opl3_seq.c   |  2 --
>  sound/drivers/opl3/opl3_synth.c | 36 ++++++++++++++++++++++++++-------
>  3 files changed, 32 insertions(+), 9 deletions(-)
> 
> diff --git a/sound/drivers/opl3/opl3_lib.c b/sound/drivers/opl3/opl3_lib.c
> index ea9b258b1e4b..977d3918307a 100644
> --- a/sound/drivers/opl3/opl3_lib.c
> +++ b/sound/drivers/opl3/opl3_lib.c
> @@ -332,6 +332,9 @@ int snd_opl3_new(struct snd_card *card,
>  	opl3->hardware = hardware;
>  	spin_lock_init(&opl3->reg_lock);
>  	spin_lock_init(&opl3->timer_lock);
> +#if IS_ENABLED(CONFIG_SND_SEQUENCER)
> +	spin_lock_init(&opl3->voice_lock);
> +#endif
>  
>  	err = snd_device_new(card, SNDRV_DEV_CODEC, opl3, &ops);
>  	if (err < 0) {
> diff --git a/sound/drivers/opl3/opl3_seq.c b/sound/drivers/opl3/opl3_seq.c
> index 1004a7df1b8c..85fdd8736c64 100644
> --- a/sound/drivers/opl3/opl3_seq.c
> +++ b/sound/drivers/opl3/opl3_seq.c
> @@ -213,8 +213,6 @@ static int snd_opl3_seq_probe(struct snd_seq_device *dev)
>  	if (opl3 == NULL)
>  		return -EINVAL;
>  
> -	spin_lock_init(&opl3->voice_lock);
> -
>  	/* Initialize the timer before an attached port can receive events. */
>  	timer_setup(&opl3->tlist, snd_opl3_timer_func, 0);
>  	spin_lock_init(&opl3->sys_timer_lock);
> diff --git a/sound/drivers/opl3/opl3_synth.c b/sound/drivers/opl3/opl3_synth.c
> index 47a2486be46d..21e9aec66d05 100644
> --- a/sound/drivers/opl3/opl3_synth.c
> +++ b/sound/drivers/opl3/opl3_synth.c
> @@ -5,6 +5,7 @@
>   *  Routines for OPL2/OPL3/OPL4 control
>   */
>  
> +#include <linux/cleanup.h>
>  #include <linux/slab.h>
>  #include <linux/export.h>
>  #include <linux/nospec.h>
> @@ -242,13 +243,28 @@ int snd_opl3_load_patch(struct snd_opl3 *opl3,
>  			const unsigned char *ext,
>  			const unsigned char *data)
>  {
> -	struct fm_patch *patch;
> +	struct fm_patch *new_patch, *patch;
>  	int i;
>  
> -	patch = snd_opl3_find_patch(opl3, prog, bank, 1);
> -	if (!patch)
> +	new_patch = kzalloc_obj(*new_patch);
> +	if (!new_patch)
>  		return -ENOMEM;
>  
> +	guard(spinlock_irqsave)(&opl3->voice_lock);
> +
> +	patch = snd_opl3_find_patch(opl3, prog, bank, 0);
> +	if (patch) {
> +		kfree(new_patch);
> +	} else {
> +		unsigned int key = (prog + bank) % OPL3_PATCH_HASH_SIZE;
> +
> +		new_patch->prog = prog;
> +		new_patch->bank = bank;
> +		new_patch->next = opl3->patch_table[key];
> +		opl3->patch_table[key] = new_patch;
> +		patch = new_patch;
> +	}

Since this was the only caller of snd_opl3_find_patch() with
create_patch=1, it's cleaner to change snd_opl3_find_patch() to only
look up the entry, and drop the element creation, too.


thanks,

Takashi
