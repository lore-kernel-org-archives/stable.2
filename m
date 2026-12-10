Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892335;
	b=rwyVlybi56Ze24+3BKZibmrrSUAJnGyfQuj7QVc8u2QAEXglXyrEfBKDilmIH7+b5RLN
	 60fUz5FYIXkWQFRfkAc8ZQdpa2ffI2sOYGu9hhyhR8JBJ4OvSXudkvCQKX5tI/TGanLXL
	 pt6LCE72aJTmJCWcki0d37W76Qq7o1L1KRYl6xIMrggn6ffmNSmKc8Q70iDUi6FqLWWOe
	 ArN62yIJhHTPbHL0CneW4hLMyRHLpwNEeVIY6u5Fv2thy7Brvft1KYh+2jk9aaASendmP
	 Y+8i+k5l3CnPdqGTsTWQw49NA/nbPLS89oq996B1uccabKmLNFdRBTCffy0eiAwSwnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892335;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=wPPawhi/IUFR6wvdfyA5tRIPdyZyCC8npCO7BlfOVIQ=;
	b=Z3oywoz8G6/nVTtyhDc9eAeKvziaagmgPuE9GNJB7v0j13JcS5dNvrAh+Sc4wrT2tqc6
	 4kbiWPnlb8ZS2+qh3Vc5FkCw9IhQhjtkP3edNXq5N2YH4o0h3PsIo2/dGZNzRJdOAc3Sf
	 3UPkzKlI/KjYgOT5vOVLen/L8M2HV7LXKAWyBTRr/wIMAzSB7wCdB2RBwEpLYBEKIcqzS
	 SM0MtjDuvdheKFDTG0Lvyozzr1satUNXkO9VimmuZE/KjrCZXrIL5D2Z6rjZ0GbULqWVD
	 0Jff7niARzcEYgwVjjFFEFS5bdQaG/F2Xx856AV9KI/skFlRFGgvSjxyEdXnOHR7Nnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=znji9n2r;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jDSaUop6;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bFlXJyCX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RLsarbCa;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13468606A31D;
	Thu, 10 Dec 2026 08:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13468606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=znji9n2r;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jDSaUop6;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bFlXJyCX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RLsarbCa
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CD1711F750;
	Thu, 10 Dec 2026 08:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796892333; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wPPawhi/IUFR6wvdfyA5tRIPdyZyCC8npCO7BlfOVIQ=;
	b=znji9n2rnYllwRSauyepP0wO4Fl7ZMTer73aXfGUR8UiDJtF3gZX74x3dOkAT8wl96yMb8
	HG27Dhpt2u+04m/dMwzdbn5qm/k5NaMMAnJCXx58Z5Ym1FyDMKZkvFeS6+sA3RhGYRPGRx
	X2Wj1PoT/U0zmWhFSYXfzDBvlnEDAWw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796892333;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wPPawhi/IUFR6wvdfyA5tRIPdyZyCC8npCO7BlfOVIQ=;
	b=jDSaUop61iLkq1KrKq5z7kLngHq1DrwKCahW+n0Tl8EGI+6bn6WAm/80vxC+ZzCGzzQpD9
	29yXoSTvnOWlpeAA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=bFlXJyCX;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=RLsarbCa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796892332; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wPPawhi/IUFR6wvdfyA5tRIPdyZyCC8npCO7BlfOVIQ=;
	b=bFlXJyCXjmgSPLuBG2RiXAhcqmf+QV9fk7r+u6SSddyyx4j3vhIBCjhg9U01eLHyIbYKS5
	OFSz4TJxvcvRgQAHsinAwtEEmfzvhuNzP2UwfJ4SRiUlfEPOJX2ctx2rRaDqrni8qVFQgc
	UE8NARdk98OEVpBcmS7JGeYXLexw36I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796892332;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wPPawhi/IUFR6wvdfyA5tRIPdyZyCC8npCO7BlfOVIQ=;
	b=RLsarbCalvVyhNUEDuLgkOO8qZJWgUY19vLmLXgvSaQJrVAUlo/7BUstQ2+cwg3rQ8KpJ3
	QPePlFvxGognWvDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7CCAF13527;
	Thu, 10 Dec 2026 08:45:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ca+CFaxmGmsGdgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 08:45:32 +0000
Date: Thu, 10 Dec 2026 09:45:32 +0100
Message-ID: <87tskl8qxf.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?ISO-8859-1?Q?Isma=EFl?= Bahloul <ismail@ismailbahloul.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits
In-Reply-To: <20261209160813.28623-1-ismail@ismailbahloul.com>
References: <87o6b51pc4.wl-tiwai@suse.de>
	<20261209160813.28623-1-ismail@ismailbahloul.com>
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
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: CD1711F750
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Wed, 09 Dec 2026 17:08:13 +0100,
Ismaïl Bahloul wrote:
> 
> The Babyface Pro mixer controls keep their register index and their
> value in private_value as idx | (val << SND_BBFPRO_MIXER_VAL_SHIFT).
> Commit e9606148a671 added the main outs at index 992 and widened
> SND_BBFPRO_MIXER_IDX_MASK from 0x1ff to 0x3ff, but left the value
> shifted by 9, so bit 0 of the value now lands on bit 9 of the index.
> 
> Writing an odd value to a crosspoint (index below 512) therefore sets
> bit 9 of its index: every later write to that control goes to register
> idx + 512 instead, and the control reads back as value | 1, until the
> module is reloaded. alsactl restore of a saved odd value does this at
> every boot. The main outs already have bit 9 set, so they always read
> back odd (an unwritten one reads 1) but keep their register.
> 
> Shift the value by 10 bits. The 18-bit value still fits.
> 
> Seen on a Babyface Pro FS in class-compliant mode, on 7.3.6, writing 1
> then 32768 to "PCM-AN1-ADAT3 Playback Volume" (index 168). Without
> this patch the second write goes out with wIndex 0x02a8 (index 680)
> and reads back 32769. With it, every write goes to index 168 and
> reads back exactly.
> 
> Note for users: a state saved by alsactl on an affected kernel holds
> 1 for any main out that was never written. The old kernel skipped
> restoring it, since the control already read 1. With this fix the
> write goes through and sets that main out to 1/65536 (about -96 dB),
> so those outputs come up nearly silent until the level is set again.
> 
> Fixes: e9606148a671 ("ALSA: usb-audio: Add input gain and master output mixer elements for RME Babyface Pro")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>

Applied now.  Thanks.


Takashi
