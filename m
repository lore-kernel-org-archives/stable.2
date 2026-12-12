Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065481;
	b=EYrMFf6SDIOxp/acwhOt/r2z9tWA+RHjAKyZfsVN8qb41V6WY/R7VuF6QJdnyhXmhVGw
	 B6RjBAwXEyQhXW/CwVKabyjD/dLuaOcUlRIpeZQ69zTzcX4qXwHLLSXnYtx5hEgixwcW4
	 vTBX3rPXm85jkZ1OY0bf8i6PxUSmZje/qwauTs0oOkmzjiogdDebjs9lwRxctpVj5piel
	 1izDnj1IAe2oIpVHF2GqW0m7xwOrmeGqG4F2MFAMRSliBYP7Y5DVUWWcNH/6OdB7AfUCL
	 xwcn0+8guRRZjRFLjbO1hFuv+XlHh5hZnsQ58VB20BA5S2QYpTCHdvaE0fdtLua22Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065481;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=8uecbZJWRzqfp0I5DHycFsW+70eGsJBq/AQHS4SttqA=;
	b=HcD+iW07LcwWAPTI5PnuHjBkRN70mwl+sjvez+JSMIT4Q8s4gcimDlTh0svHnXCNkHBp
	 Y+xps2uPf3B99at5FEOJuNdqYmqU/Unvbmt80Vc87bdhm37ZVr63wQyFCRQ7EggrAT+HE
	 Cosw/FHOfV3bLLvoAECN5OKt2aFlXvVTWAOHjARAgb0Nv1Lfd5OgDKPf4BKHcANHWNX+v
	 p2GCTGH/JWwYGRnP7cky+/sKJcU8q55U0t//qYRLGLwj+wPoQk66UjAN5p58BIabdpKxQ
	 TC/ii+Z86A1tFqml32QnengMYNGZlFGnHzZrAPAN6VPts5dPjqalXEa/1m8QH/aaMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hyfytGQM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="1G8Eb7/D";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hyfytGQM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="1G8Eb7/D";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C26A606A31D;
	Sat, 12 Dec 2026 08:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C26A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hyfytGQM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1G8Eb7/D;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hyfytGQM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1G8Eb7/D
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 252AB1F387;
	Sat, 12 Dec 2026 08:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797065479; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8uecbZJWRzqfp0I5DHycFsW+70eGsJBq/AQHS4SttqA=;
	b=hyfytGQMFmY1EZ4ySOiWO0X+hdMLxLwGHkbGH2QGLsq0L23e2TlBHiWRErovL1H6E2my+t
	i22Pa2aPLuVxY5Y1lVJACajQ2z3s4KFXauChyx639qnSEsN5jBvURSWxuqLZTk4exKwCQQ
	GrQXE085ugxPq48LxADWbvP1Elj91bI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797065479;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8uecbZJWRzqfp0I5DHycFsW+70eGsJBq/AQHS4SttqA=;
	b=1G8Eb7/DIt7zQtvmXGucpg4PLUt371x08rcwzjaKu2ppbpuWM4cGfUJ5ZTcXsy1/HSiBZT
	hVc64exitVcrxPAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=hyfytGQM;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="1G8Eb7/D"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797065479; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8uecbZJWRzqfp0I5DHycFsW+70eGsJBq/AQHS4SttqA=;
	b=hyfytGQMFmY1EZ4ySOiWO0X+hdMLxLwGHkbGH2QGLsq0L23e2TlBHiWRErovL1H6E2my+t
	i22Pa2aPLuVxY5Y1lVJACajQ2z3s4KFXauChyx639qnSEsN5jBvURSWxuqLZTk4exKwCQQ
	GrQXE085ugxPq48LxADWbvP1Elj91bI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797065479;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8uecbZJWRzqfp0I5DHycFsW+70eGsJBq/AQHS4SttqA=;
	b=1G8Eb7/DIt7zQtvmXGucpg4PLUt371x08rcwzjaKu2ppbpuWM4cGfUJ5ZTcXsy1/HSiBZT
	hVc64exitVcrxPAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C0B7F134C1;
	Sat, 12 Dec 2026 08:51:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x02tJQYLHWvMDgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 08:51:18 +0000
Date: Sat, 12 Dec 2026 09:51:18 +0100
Message-ID: <87tskix4op.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	u.kleine-koenig@baylibre.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: mixart: init mgr->lock before requesting threaded IRQ
In-Reply-To: <20261211150102.1665071-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211150102.1665071-1-yuanfuxie@stu.pku.edu.cn>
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
X-Rspamd-Queue-Id: 252AB1F387
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[pku.edu.cn:email,suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -12.51

On Fri, 11 Dec 2026 16:00:58 +0100,
Yuanfu Xie wrote:
> 
> snd_mixart_probe() requests the threaded IRQ (request_threaded_irq() with
> IRQF_SHARED) before mutex_init(&mgr->lock).  mgr is kzalloc'ed, so until
> mutex_init() runs, mgr->lock is an all-zero mutex.  On a shared interrupt
> line, an interrupt from another device can be delivered while
> request_threaded_irq() is still running, and the IRQ core may run the
> thread handler snd_mixart_threaded_irq() before request_threaded_irq()
> returns; its first statement is guard(mutex)(&mgr->lock) (mixart_core.c).
> 
> Locking a zeroed mutex trips DEBUG_LOCKS_WARN_ON(lock->magic != lock) in
> __mutex_lock() on kernels with CONFIG_DEBUG_MUTEXES; without the debug
> checks the lock is silently acquired, leaving the mailbox state
> unprotected.  Observed on Linux 7.3.0 (QEMU i440fx, a snd-mixart device
> sharing its interrupt line with an e1000):
> 
>   DEBUG_LOCKS_WARN_ON(lock->magic != lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#0: irq/10-snd_mixa/250
>   Call Trace:
>    <TASK>
>    snd_mixart_threaded_irq+0x92/0x790 [snd_mixart]
>    irq_thread_fn+0x45/0xb0
>    irq_thread+0x275/0x470
>    kthread+0x1dc/0x220
>    ret_from_fork+0x3ca/0x530
>    </TASK>
> 
> Move the initialization block (msg_fifo pointers, mgr->lock,
> mgr->msg_lock, mgr->msg_sleep, msg_processed, setup_mutex) ahead of
> request_threaded_irq().  These initializations depend only on mgr itself
> and mutex_init() cannot fail, so no error path changes.
> 
> Fixes: 8d3a8b5cb57d ("ALSA: mixart: Use nonatomic PCM ops")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
