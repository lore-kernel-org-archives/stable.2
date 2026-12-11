Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009243;
	b=lowBwRHLSWlq6dnZZW12HaxovARiqMqQ/avXRS53kXbVHuXvSOrpFxGUFofOzEHEMFXc
	 upqMnpQaGjnhaznItqwyqomnxe/mOqxNxI8jk5I5u73Kkvby/3xByZ8L1eO+06TrcEOyu
	 XmE/e3GZP+8IcMTMZeO0PQrW1N56D2fy4L53IzjZQnomptOeL/41XP49bnsVTTLCc5upI
	 +Zx2cdVdCjAjDalRjTrhUB48SDJi85rhEpQqIXglzfie+T95kRDSeVmn5seAAU16cIT2G
	 kPy3FD3Ga7H+Xohmnr4NWlBro2idre8oP13ipFS9nlHUqat2R51i0Ch/Pr51FDAUGFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009243;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=sJJTbuPOptdVmjDBQNV2uxhl/4W09pTmQhsbOrNC7Ow=;
	b=VnKZl/wZdVqk0yXNZAvWK86OZIvvhXoQZjx0/CQZjHrzGTABHeBUKk6iA5/DAtsXLJZo
	 nskAFLsNWZN+pGkYoxNIH6uQ1yl0WQMJNlvohnmZ/SDd93WPyEEGL6EcpYqP/PNKlbe/m
	 SiocUqR/GADznDlMD5XFKP0kPk8gpbEY34ZpN4a92fPMR+EFrToCrqJ3pwXjc8cJH1aJ+
	 D5FfHqRp/BjtZ/JF8an0kxJFnAhWB7W4yJ4AaFB4eTknWT3e1vBbKanh5AjVS+3L7ldho
	 6HtrXOBcKm/xa8EOunKOrQ3Crpf0TKTMv3YjHblj4bOCWaOA6hV4RB9fGSotybOVwmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="PqUe//t0";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Yhukxnbg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=R+fdma1y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=udAGslg8;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DCD606A334;
	Fri, 11 Dec 2026 17:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DCD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PqUe//t0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Yhukxnbg;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=R+fdma1y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=udAGslg8
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6D19A21C12;
	Fri, 11 Dec 2026 17:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797009240; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sJJTbuPOptdVmjDBQNV2uxhl/4W09pTmQhsbOrNC7Ow=;
	b=PqUe//t0SDGF5yrGR8MgdNloTTuKlQI3a563tygDYysp0nYHe/qI2M62CLjE1JB0x45E08
	KTtJ4wnXqpeWIuT8pERCyMMrIfT3VgAg0RPzb8fAvzyECBjIhGRJ0k19dTx1jaHxAMqhzx
	wWEMuf8L8kiZJIyEagcTaEI/+8vPK+E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797009240;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sJJTbuPOptdVmjDBQNV2uxhl/4W09pTmQhsbOrNC7Ow=;
	b=Yhukxnbg3TNcklY+9qsDPdI3UH3AbbVPQiwq2ik1zNA0tmkRe0Rfx0x7MRYY9PXNFnafqb
	CyWKeJo6RWx4b0DQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797009238; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sJJTbuPOptdVmjDBQNV2uxhl/4W09pTmQhsbOrNC7Ow=;
	b=R+fdma1yqBH+BkhSCahCLCR3X4WwPGluSMUncvk3ReDuI+1gQ/lS/dIj2iCeAcb6MRwK3c
	kVMkJYGLpVgWileuOHPx+H6FXcags6xPt70gGuE+7SglaUqL/4KD72dhfnm89xZVGRbzC+
	s3MRlja+WpOnVDH9pVkN7ZLyBQyDoiA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797009238;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sJJTbuPOptdVmjDBQNV2uxhl/4W09pTmQhsbOrNC7Ow=;
	b=udAGslg8vrSsHJ2IkBh2w7tfpRFy7WaYUKW1zYkWYXiUtqdxybWirzk+K4B+q3YBVEZVuV
	uwetRDD1Jw+WvWBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0DAD313316;
	Fri, 11 Dec 2026 17:13:58 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id V8tJNVUvHGujZwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 17:13:58 +0000
Date: Fri, 11 Dec 2026 18:13:57 +0100
Message-ID: <877bhfyc2y.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: korg1212: request the shared IRQ after initializing the MMIO pointers
In-Reply-To: <20261211093215.592052-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093215.592052-1-yuanfuxie@stu.pku.edu.cn>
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
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,pku.edu.cn:email]
X-Spam-Level: 

On Fri, 11 Dec 2026 10:32:14 +0100,
Yuanfu Xie wrote:
> 
> snd_korg1212_create() requests the shared interrupt before the MMIO
> register pointers and the shared DMA buffer are set up.  The interrupt is
> enabled when request_irq() returns, and snd_korg1212_interrupt() reads
> korg1212->inDoorbellPtr unconditionally; a shared interrupt in that window
> dereferences NULL.  korg1212->sharedBufferPtr, used by two doorbell
> commands, is assigned even later.
> 
> Move the IRQ request after both initializations.
> 
> The crash seen when the interrupt arrives during the window:
> 
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  #PF: supervisor read access in kernel mode
>  RIP: 0010:snd_korg1212_interrupt+0x2a/0x320 [snd_korg1212]
>  Call Trace:
>   <IRQ>
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_fasteoi_irq+0x15f/0x3d0
>   __common_interrupt+0x58/0x120
>   common_interrupt+0x79/0x90
>   </IRQ>
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
