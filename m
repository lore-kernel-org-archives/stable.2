Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274719;
	b=YTxc3d4gZaC1aKn8BvNr46YH5ohDS51ccX7a0TuJxoiw/hsU+0hORanWZmyR7Qn9/kMc
	 Ze6crbctLhQax9a8FHJ9nlN3aELh/9r3JcgU7cVOJgwdqZalFl/JuUtJEjKJhN3ydRc0k
	 GKGOsVsboDCnQOnrYdbLrxDVzTsGm/fx2nEmqS4DVHKB8BYl3yazZHFXgfz+r4IC5Tbka
	 RDZeI1vjXCc0XwGy3RK2nY3xY58G51SC6pBoCgefR4to5XeSjbcDJ4CPI/Wvt3LqFDERS
	 lpRD5ATxHB4g6ark4YU0aA7x86bFKTUtN55D1AdhtROX/7JW7OJi0gphXeBmT0/eu+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274719;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=wCvGDG6Bkaanx1u+jZ0FQW/57GPDb6RQd+nevY/UjDY=;
	b=KiQDD6bJZQbFgbELqc7W5NSgmQ5lcnr0pXNTKrHP4yZSRu5gW0+gEWstCciN7HWJG6fJ
	 1y8tw3DW0oLW/6LfR/oiZn4a1tmIThkixKy5kZsmbVMjY3vy6n/5WNzpgsHSiH609WYeV
	 2QV7Dafvq4DUCmaY7o32a9jwZIVcVLzmqOUJV1dhZimAxYf61rah5XVV+2unU7KGpH+Oo
	 3/bhBNRyJMLfZfYFtPbvqKR847QrKmZx5ez1MjTxCRVnuhU6fOaMKIPLj0ZVW5qw7dzMU
	 bS+HvWU4ZRBi8bpXLEv32UMie9cV+CU2xPw+6fjOpaEMBukaAwmfbZAN1pmq4gmT+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1eP102XB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=icXJaGXg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1eP102XB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=icXJaGXg;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255F5606A31D;
	Mon, 14 Dec 2026 18:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1eP102XB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=icXJaGXg;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1eP102XB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=icXJaGXg
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 566A11FDAF;
	Mon, 14 Dec 2026 18:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797274717; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wCvGDG6Bkaanx1u+jZ0FQW/57GPDb6RQd+nevY/UjDY=;
	b=1eP102XBNTLOYxQgAPulyJPTYgIxoHC8i562HZGMW+9cEAhQ6C9JR1DVq1l7AqkDf5BUyt
	2R2Qk+xtvKZBFtBQ8ZQQY0d7wj7He1vSJUntiLs7uKJbqO3Ng043nqNXoqggrEY1EBP0pZ
	0F0OEDXYG4sKTgR+GcirC8Hs66EnYHw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797274717;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wCvGDG6Bkaanx1u+jZ0FQW/57GPDb6RQd+nevY/UjDY=;
	b=icXJaGXgmXOYdjXzlnL7OvYPGb4Qy1LewaXTrAtSOTZ3tadddmcfCyd1dUrSC86Tzb8yNx
	HuYsPAkQmwod4aCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797274717; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wCvGDG6Bkaanx1u+jZ0FQW/57GPDb6RQd+nevY/UjDY=;
	b=1eP102XBNTLOYxQgAPulyJPTYgIxoHC8i562HZGMW+9cEAhQ6C9JR1DVq1l7AqkDf5BUyt
	2R2Qk+xtvKZBFtBQ8ZQQY0d7wj7He1vSJUntiLs7uKJbqO3Ng043nqNXoqggrEY1EBP0pZ
	0F0OEDXYG4sKTgR+GcirC8Hs66EnYHw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797274717;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wCvGDG6Bkaanx1u+jZ0FQW/57GPDb6RQd+nevY/UjDY=;
	b=icXJaGXgmXOYdjXzlnL7OvYPGb4Qy1LewaXTrAtSOTZ3tadddmcfCyd1dUrSC86Tzb8yNx
	HuYsPAkQmwod4aCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 01C6A1344F;
	Mon, 14 Dec 2026 18:58:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TmnLMlw8IGtzSAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 18:58:36 +0000
Date: Mon, 14 Dec 2026 19:58:36 +0100
Message-ID: <87sdzz4rkz.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Kailang Yang <kailang@realtek.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: disable internal mic boost on ASUS ROG Flow Z13 GZ302
In-Reply-To: <20261214-alc269-gz302-mic-boost-9a3f71d0@empyreal.works>
References: <20261214-alc269-gz302-mic-boost-9a3f71d0@empyreal.works>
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
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-0.997];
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Mon, 14 Dec 2026 18:54:14 +0100,
Andrei Rusu de Castro wrote:
> 
> On the ASUS ROG Flow Z13 GZ302EA (1043:1fb3) and GZ302EAC (1043:1514),
> the internal microphone pins (0x12 and 0x13) have a high baseline noise
> floor. Combining pin boost with maximum ADC gain (+60 dB total) drives
> self-noise to full-scale clipping, and each boost step adds more noise
> than the equivalent ADC gain.
> 
> Override the input amp capabilities on pins 0x12 and 0x13 to remove pin
> boost while chaining the existing ALC287_FIXUP_CS35L41_I2C_2 speaker
> amp quirk; the ADC still provides up to +30 dB of capture gain.
> 
> Fixes: 12784ca33b62 ("ALSA: hda/realtek: Fix Asus Z13 2025 audio")
> Fixes: 59f68dc1d8df ("ALSA: hda/realtek: Add quirk for ASUS ROG Flow Z13-KJP GZ302EAC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>

Applied to for-next branch.  Thanks.


Takashi
