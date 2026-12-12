Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085745;
	b=gOECY1CNnLiMRKSHe/lY3LRZP6x61ap0De4xsu6CLWf6smldsg6vKkQUCelIN4DOlICp
	 NQ8DHJRfcy/zpYfVbdEoE7uYip4Y1cA6GEHrTLc8hQL0vZ2ZkZwiOyoaQKbAOnU8fFXzK
	 +uESoeNEQpz+uOa9931PNAwj9kJ5HBe32aTiYwuZPk/RaitGd3m1HCDTDd5h4ldEUO5el
	 1hVveOGLy6qmVWANMWC0a1QRVw3RMIvtlFWxDq8ZSYgdWFTrM8BYsITgGDBFAx5pgyiBC
	 EhbrhU1pY2d0UP8a6/FTN3D4jxdoYRVPzfRlK4GOEHrGbcipVshL0y4cNUpa98Hm3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085745;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=Cl9+AXI2vii3FPVi37ixM1AOQii+6RkeEnCOWEqcxk0=;
	b=QEccnyqyxRGQXGs9D/X0vpkxTNqgGpNBI++Bns7DPeO5H/uzqr7uig9hMIZPOD6XSkCM
	 c5WMG7+VPrXm0ceTDJuMe4/n1qNeS8d3YBA7YcPvPUia8TVJ6Cz3yW5BhN8V+z5U3B66z
	 57pSGl7h9GWrLgUn/OI3PW8eA5QgkMehHLd2iyU7h6yw0wSrPzy7cDq1NhosnR2glZHgw
	 9hczmR5uh5go4xi2G7CUUaCQkncdlXSqqSzRhYYWWAnwzEfgdHeOJ2Vn97GqH8hSbKKN3
	 I9+cCT5wd9NvV719DyNbJIAyTzUyPzwXnukyUaHdpHEwgAP6CcuemI2LLZ7CLe26SQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MELqc+Ap;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DczST7f4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mhLcTOix;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xCrFkLfV;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F2606A31A;
	Sat, 12 Dec 2026 14:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MELqc+Ap;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DczST7f4;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mhLcTOix;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xCrFkLfV
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E61AA22445;
	Sat, 12 Dec 2026 14:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085743; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Cl9+AXI2vii3FPVi37ixM1AOQii+6RkeEnCOWEqcxk0=;
	b=MELqc+AphPSD87/JyCV1GC+Y5oVi0R/Bs/pXx8VpoxNC5n/e7HYUfMcttuloaLgszYI9/p
	wZWyss1/GvH488z+Z052rf00LJKV3U3lxmn68IIJtzECr7gTJOeLYULdV72b9+6fOTLS1o
	Y6H2czSTq97euRW/z9bnIfVXI8VE8r4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085743;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Cl9+AXI2vii3FPVi37ixM1AOQii+6RkeEnCOWEqcxk0=;
	b=DczST7f4LAkCK3NiDJWdlydyhZ5N8FCCIf8SP3cfTDpB1yfq8frRgX5HbNL+CXv7ZKRXy4
	ZqGCuKUrnTFV6OAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085742; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Cl9+AXI2vii3FPVi37ixM1AOQii+6RkeEnCOWEqcxk0=;
	b=mhLcTOixKyDVNjSJcrLUS8KJ0Pu/H9rYQ3Id11fxMEaoBDphl0Wte2CHshBK0SdRVlKRwz
	Vcv5eslQAwla2H3DM8hJvPUvw0WX6pPSzxPtspvlXXquMWRmMtCpTOOxvEZfOB2Ro+OsDT
	9s7A0BIt9P1iI915pHxiwGJOmJRFevI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085742;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Cl9+AXI2vii3FPVi37ixM1AOQii+6RkeEnCOWEqcxk0=;
	b=xCrFkLfVDmmos1j59znrWHHc+S1/NivATVcJil9Km1hKDFSHk8vQLeeRORjOlWF8AdJ/jR
	arJU/RCVxhhdKGDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8922F134C1;
	Sat, 12 Dec 2026 14:29:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id zCEjGi5aHWvPUAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 14:29:02 +0000
Date: Sat, 12 Dec 2026 15:29:02 +0100
Message-ID: <878q1uwp1t.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lee Jones <lee@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matze Braun <MatzeBraun@gmx.de>,
	Zach Brown <zab@redhat.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 11/11] ALSA: es1968: Guard against freeing mmapped buffers and clear runtime buffer
In-Reply-To: <20261211130835.3757133-12-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
	<20261211130835.3757133-12-lee@kernel.org>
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
	FREEMAIL_ENVRCPT(0.00)[gmx.de];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,gmx.de,redhat.com,vger.kernel.org];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[sashiko.dev:url]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Fri, 11 Dec 2026 14:07:20 +0100,
Lee Jones wrote:
> 
> Neither snd_es1968_hw_params() nor snd_es1968_hw_free() checks
> substream->mmap_count before freeing chan->memory, nor do they clear
> runtime->dma_area via snd_pcm_set_runtime_buffer(substream, NULL).
> When a DMA buffer is freed while mapped into userspace (for instance
> during OSS emulation or reallocation), subsequent accesses or page
> faults dereference freed DMA pages.
> 
> Reject buffer reallocation or freeing with -EBADFD when
> substream->mmap_count is non-zero (while still permitting reuse of an
> adequately sized buffer in snd_es1968_hw_params()), and clear the
> runtime buffer with snd_pcm_set_runtime_buffer(substream, NULL) before
> freeing chan->memory.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Closes: https://sashiko.dev/#/bug/linux-e9c4a343-062c-405d-bda9-30c913479d72
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

This is superfluous now, as the mmap race was already addressed in
ALSA core side.


thanks,

Takashi
