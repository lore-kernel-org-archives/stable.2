Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243537;
	b=4lLjbAy3d3TEPoAxc6S+czqjNGdW5ryppzYHrdU8hasNP/RT9p9b7HqvmyGqF9hj7/u+
	 F7NoQ099xqYSKXo4SYFxhp+fVLAyWtDJ0wB6oKTwPVDvKp3CgQKUtVqgGzylOTAEAsF2p
	 Uce7aSEW7qKJ9nxGmU33kL2ldgXPdRcwCnR74JcAbHp38Lk1SnN5Opt2jRe5a3aPRGj5U
	 9DfBDyVlYxC/CUMXLh2CCqjKt7FfyylmUx0ZziJAu9DWW84DsXIbYH8GvJyggRBcR1Nhr
	 md0TC5P5g9N2Vlr3n/JxlkYgukLA56fp4Nx0EkTlkFwtm6PNSDv90zwZe8ui+e6fbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243537;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=OEdN5NQgsFx0LIQwhb2/nTxldsDEnG1Iy78Yfa2Iavk=;
	b=vd3NU/SfrYjn00YxX2CuCU74mq4/QeTq+tJUd9UCEbD52wYBDF5uRzTdcImS33dj37zz
	 +4JfUfLhJlq8/mPoZk50MCdCGKZgzUOMbcogyD7F+VoplPM2zWQdJpY+q4W8h4FIaXM0w
	 ifuFGmW88Etzdb95G6pZkgMfeCLILaMtQyAYHyVE97jium3FVJp/pcerdKo3geEvLJc0q
	 U9f1X3+niVBf9dtjVk2E41TjVj7Uyo7DY1szzLbm+9vL+uGpsVJCguJdtyYo+0PaHRNS5
	 +1n92WlRxM643DtN/pynuuhOYS5Cztbz400JSju99zP+/pk35cE0VOYvyuJi5y+D7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Yy58Jnak;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PjunrY7k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Yy58Jnak;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PjunrY7k;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FCD606A31D;
	Mon, 14 Dec 2026 10:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Yy58Jnak;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PjunrY7k;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Yy58Jnak;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PjunrY7k
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B7C901FF24;
	Mon, 14 Dec 2026 10:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243534; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OEdN5NQgsFx0LIQwhb2/nTxldsDEnG1Iy78Yfa2Iavk=;
	b=Yy58JnakQRppqAlLm/FwhOmf55eQ73gz5C/xzr6zY28Ubwj+aB5xUnwos4jGfJ271R/GAf
	Z0yWGvON0JFFf+EsIggwyDEHshToGePKMw2izr/pi8K3Ge/9JHg4D38H2Cv+Qw+9CW20rt
	nkYJJghixEyIDlcJspAUw9kWe2jupVA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243534;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OEdN5NQgsFx0LIQwhb2/nTxldsDEnG1Iy78Yfa2Iavk=;
	b=PjunrY7ktpRYcVj+PiPOtPBly+egMkL3v4TItAI0ljQIIJcf638zpfeCAdmzBqDMqH9Tvl
	e/AQZnkiy3/+I0Cg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243534; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OEdN5NQgsFx0LIQwhb2/nTxldsDEnG1Iy78Yfa2Iavk=;
	b=Yy58JnakQRppqAlLm/FwhOmf55eQ73gz5C/xzr6zY28Ubwj+aB5xUnwos4jGfJ271R/GAf
	Z0yWGvON0JFFf+EsIggwyDEHshToGePKMw2izr/pi8K3Ge/9JHg4D38H2Cv+Qw+9CW20rt
	nkYJJghixEyIDlcJspAUw9kWe2jupVA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243534;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OEdN5NQgsFx0LIQwhb2/nTxldsDEnG1Iy78Yfa2Iavk=;
	b=PjunrY7ktpRYcVj+PiPOtPBly+egMkL3v4TItAI0ljQIIJcf638zpfeCAdmzBqDMqH9Tvl
	e/AQZnkiy3/+I0Cg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 624A21344F;
	Mon, 14 Dec 2026 10:18:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id CfyIEI7CH2v0IQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 10:18:54 +0000
Date: Mon, 14 Dec 2026 11:18:53 +0100
Message-ID: <87mrq85fn6.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lee Jones <lee@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>
Subject: Re: [PATCH] ALSA: pcm: Constrain period_bytes to an integer
In-Reply-To: <20261213155140.2996081-1-lee@kernel.org>
References: <20261213155140.2996081-1-lee@kernel.org>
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
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[sashiko.dev:url,suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Sun, 13 Dec 2026 16:51:23 +0100,
Lee Jones wrote:
> 
> snd_pcm_hw_constraints_init() constrains SNDRV_PCM_HW_PARAM_BUFFER_BYTES
> to an integer, but omits SNDRV_PCM_HW_PARAM_PERIOD_BYTES.  For 4-bit
> formats such as SNDRV_PCM_FORMAT_IMA_ADPCM, drivers that only constrain
> SNDRV_PCM_HW_PARAM_PERIODS can therefore end up with a fractional
> period_bytes where buffer_bytes exceeds periods * period_bytes, causing
> drivers such as virtio-snd to index past their per-period message array.
> 
> Add an integer constraint for SNDRV_PCM_HW_PARAM_PERIOD_BYTES in
> snd_pcm_hw_constraints_init() alongside BUFFER_BYTES.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Closes: https://sashiko.dev/#/bug/linux-55523690-71ca-44ff-a615-2ac0d215ba22
> Cc: stable@vger.kernel.org
> Suggested-by: Takashi Iwai <tiwai@suse.de>
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied to for-next branch.  Thanks.


Takashi
