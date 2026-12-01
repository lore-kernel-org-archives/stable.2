Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106880;
	b=IdPf8XgcoWRJyZL71iWiMZMiFbitD+QBsc+LrQP2DoboFgJ/ZTryjqdlz1GN1NU/IcGJ
	 +got8NRlI2ylUhquwl9ilNkxChVj0qyCIy8oPMkqSLZmIzuFQCSogR5FiffGVfpKxSSSe
	 Ibs4zVCR0j0jWyA4kq6TDNW8I9BtfuAJzfC8r57wo7FFEmRXfbMwFLYgHRiUsJtR+3sTW
	 t0Igi5ON97+lSG3rNPNAQlldcL6C8xiwpR7ffrRLr6A3lW2UxBHVBAr3YalpPLqbBBDh9
	 jUNP9UT6faI5uU/wENBfMi1hurwscUHcHftI9jprzJnB+mecY8Mgc4PCybtcTv71Ogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106880;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=+V8P7Reg0n4D0ZNrKkrcFqpcPEYqGbBUhFJYetNlA9I=;
	b=VOyjs0T9o0lC5NMnaVFGtHBamNlTTpCKWPf+uTXWOQEye2NjxQcgO22XDc7TBjyM47S1
	 oZEpr5s1WKEHgAxSF+eFBZX11aC0OVw1r7Pxlw3b740k0rCiaMr+dycnroqRNAeZaMkJP
	 CnzXTirfOnjvYKtU8d42MYMbTtWQ+ddWuCLj0vVa9vOZp4Ndf+J4bgQ3CVu0BjXL6Aubn
	 QSC1b9CT+tNGr3L6v5cQGw51E35drjCJbKxCr9OkYZytqczzG6Dwsb6PnOi1zEo2Qlayx
	 3ZpLslpqurc4/eeXPmHoea+Ca4LLsXcjs4hyPDLQ2eax6tqE+ZYgXylkuiCbjNIT/Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="ePz/BFld";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="NWhV1de/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="o9WUfm/a";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="rg/NNJfH";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96A2606A31A;
	Tue,  1 Dec 2026 06:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ePz/BFld;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NWhV1de/;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=o9WUfm/a;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rg/NNJfH
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7F0CD223B9;
	Tue,  1 Dec 2026 06:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796106877; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+V8P7Reg0n4D0ZNrKkrcFqpcPEYqGbBUhFJYetNlA9I=;
	b=ePz/BFldE9ULv5GXTu4aQuD5moYcxkXKm9BRp+XKfIIJ+Jyk3ldNAqSpw0Fz0IZj2zOPYS
	yUcM4KsKRS4xCUKIrRvXROb8foAz9Q6qoMGEJAmC361KvZECv4fc/IOP/PlzxhpG9mXouN
	U5UJdibCwr6OQCkJMTRVGEZcV56BGVY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796106877;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+V8P7Reg0n4D0ZNrKkrcFqpcPEYqGbBUhFJYetNlA9I=;
	b=NWhV1de/vF2D6roDcRY1oeSjLq5oJOG+iwzRxM648heyyK1O3b6fKvGiuRcYOR15tyw4h9
	w70JNZW072p/VsDw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="o9WUfm/a";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="rg/NNJfH"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796106876; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+V8P7Reg0n4D0ZNrKkrcFqpcPEYqGbBUhFJYetNlA9I=;
	b=o9WUfm/azF8pwVeNwKz500rst89BhTD11hejiSJLjCpFHOm1kF61GrcBmt4CpUfF3No7wW
	w+NuBiBbnDsrJb5m84bcpWjx3XIBwo0P+jnmzhMnERO4C1CWewt22LMj/U2vTES3lBtNuG
	Lasfzv08ZQ9GoKYhDMAUSJE7WJaT4Yg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796106876;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+V8P7Reg0n4D0ZNrKkrcFqpcPEYqGbBUhFJYetNlA9I=;
	b=rg/NNJfHnH1fTvB31HRJnEicjzorZFRuyXvR7spOU0op8BsdZ9M5SWmBxV/rUuGD6gLdis
	vQQpxrPz+8rklUDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2E878134E9;
	Tue,  1 Dec 2026 06:34:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id MlDMAXxqDmsqXwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 06:34:36 +0000
Date: Tue, 01 Dec 2026 07:34:35 +0100
Message-ID: <87o6b51pc4.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: <ismail@ismailbahloul.com>
Cc: "Takashi Iwai" <tiwai@suse.com>,
	"Jaroslav Kysela" <perex@perex.cz>,
	<linux-sound@vger.kernel.org>,
	"Stefan Stistrup" <sstistrup@gmail.com>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits
In-Reply-To: <179607388314.299107.6947794007730497348@ismailbahloul.com>
References: <179607388314.299107.6947794007730497348@ismailbahloul.com>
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
X-Rspamd-Queue-Id: 7F0CD223B9
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,vger.kernel.org,gmail.com];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Mon, 30 Nov 2026 22:24:43 +0100,
Ismaïl Bahloul wrote:
> 
> [yBewdd] The Babyface Pro mixer controls keep their register index and their
> value in private_value as idx | (val << SND_BBFPRO_MIXER_VAL_SHIFT).
> Commit e9606148a671 added the main outs at index 992 and widened
> SND_BBFPRO_MIXER_IDX_MASK from 0x1ff to 0x3ff, but left the value
> shifted by 9, so bit 0 of the value now lands on bit 9 of the index.

Some strange suffix at the beginning?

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
> Fixes: e9606148a671 ("ALSA: usb-audio: Add input gain and master output mixer
> elements for RME Babyface Pro")

Don't fold, a Fixes tag should be a single line.

> Cc: stable@vger.kernel.org
> Signed-off-by: Ismaïl Bahloul

Please give the mail address to Signed-off-by line.

> ---
> sound/usb/mixer_quirks.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c
> @@ -2920,7 +2920,7 @@
> #define SND_BBFPRO_MIXER_MAIN_OUT_CH_OFFSET 992
> #define SND_BBFPRO_MIXER_IDX_MASK 0x3ff
> #define SND_BBFPRO_MIXER_VAL_MASK 0x3ffff
> -#define SND_BBFPRO_MIXER_VAL_SHIFT 9
> +#define SND_BBFPRO_MIXER_VAL_SHIFT 10
> #define SND_BBFPRO_MIXER_VAL_MIN 0 // -inf
> #define SND_BBFPRO_MIXER_VAL_MAX 65536 // +6dB

The patch can't be applied cleanly because the mailer broke
spaces/tabs.

Could you correct the above and resubmit?


thanks,

Takashi
