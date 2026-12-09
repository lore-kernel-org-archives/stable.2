Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804820;
	b=bX6bfwQLWBXIImVDZXzaynJ/COoI1lzFb4P+nbetDEgQbeh5rZPkFIwyD/vBsnp6uwsZ
	 j3coT+OTjt3h5NGh8q274aHNMAGwrsFi+J6BtFoGnPnqDK9oMzuYlshCNGjwyUYTWJPOa
	 M+AHrF3CdOvB7Hv2f32wsS9HJrp226AvjctjLm8XcLV+8EqHbX20BwEgyuRFk7ts6wDuk
	 4IWuY8r3wDb8imzeS4oczQ2PJGPySTeQ7zoJsgd7BpQN2zyGul/N9vGtAmbuL6xAsSDNS
	 +0cRquBT8BvBiguNQUFXs7FGuLrpVskB980vqqFk8Tiw0cm9JwPJrg+knvApLZz02sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804820;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=P+SKKvwgfhA80y+3ChZSBAhSSJyLia7ERf+ojNqPFbE=;
	b=U/4QfKoduQHEXtDL8U2ywiDFjUNvycisPRZEVNKeHIz1ldNZZGzd4GmZ2Gc3QwaMDGvG
	 lxnny2zsCoJkahDkKDZL62F3ytpuZ30Yans5B59qbGrxAyJTQ8RrCNBZQpT0gbkb2ta+w
	 SNOrrWM/blsP+C0zTH+7EqWiW5aAUYwpHQdnWCMqX+TrIjelma9fTg98vUeoVdcNo187d
	 rGA8J5MkFSi884EZ+p87KWR1D1/zok9JCpDAO8GIOj7zfZ5fGDA4GJ55KltNfY7EzTtxb
	 /PsI0JamFSoNQtnf/RLsQ2vxKy5MfiTn5xc9r+6qvw6YA5vCLQZMQFKrxTEfLxGgQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bFZE41T7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mWNoJ96l;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Vt8cBzWJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T38gxEku;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8928F606A336;
	Wed,  9 Dec 2026 08:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8928F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bFZE41T7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mWNoJ96l;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Vt8cBzWJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T38gxEku
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 78A922283D;
	Wed,  9 Dec 2026 08:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804817; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P+SKKvwgfhA80y+3ChZSBAhSSJyLia7ERf+ojNqPFbE=;
	b=bFZE41T7axxWwarqH9GUjESqXflM9C12w7D1F2D16CwAfQV0T/ykHtBf6pOfRbsRB/37r6
	RqKcqqUeR6GHZtuhHgiKWOeKUiWuvPS1gDBezA9MmPj9FaWw1h35XTNjvGTAtT2/ZxOEyI
	tPn+fUSGIdsmIqmZ6QDR3Gp+h+jxS1c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804817;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P+SKKvwgfhA80y+3ChZSBAhSSJyLia7ERf+ojNqPFbE=;
	b=mWNoJ96lxbAuZVr/xGLnMN2kzXkEA1jkIV1gwntk23O/lfr+BQEiRqnTWu8qhRqHvGy8t/
	CivgEWZg5tDni9Dw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Vt8cBzWJ;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=T38gxEku
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804816; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P+SKKvwgfhA80y+3ChZSBAhSSJyLia7ERf+ojNqPFbE=;
	b=Vt8cBzWJlk21o4Aoe9NEZrVTaDKYnYYQMu56IHbZmaph6L7w4MUmc+dEciqYU4uiTL/v1c
	r3CT9G+Y/itgIDBGxIw7l/70QrPaAdanlDxUbBXDyHMRjHWmx8TGVNvPwFVFpAO7xrlJSt
	GoBqQDVQ63I+hbRrile7LEkZVdoZeI4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804816;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P+SKKvwgfhA80y+3ChZSBAhSSJyLia7ERf+ojNqPFbE=;
	b=T38gxEkuNWNI5uzKPuHZyq7tLEg6ZO4ATsqyh4AKEhL7jzlloFDgrCV0rHfjXPkKFnaN4A
	zrY9uisCg2b5AoCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 184EB134AB;
	Wed,  9 Dec 2026 08:26:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KH7uN88QGWvDDwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:26:56 +0000
Date: Wed, 09 Dec 2026 09:26:55 +0100
Message-ID: <87o6auc10w.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	=?ISO-8859-1?Q?C=E1ssio?= Gabriel <cassiogabrielcontato@gmail.com>,
	=?ISO-8859-1?Q?=22Uwe_Kleine-K=F6nig_=28The_Capable_Hub=29=22?=
 <u.kleine-koenig@baylibre.com>,	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: pcxhr: allocate the common RMH before requesting the IRQ
In-Reply-To: <70D0E990-42F5-4B5D-A35E-A5BFF5FDAA7A@stu.pku.edu.cn>
References: <70D0E990-42F5-4B5D-A35E-A5BFF5FDAA7A@stu.pku.edu.cn>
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
X-Rspamd-Queue-Id: 78A922283D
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[9];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,vger.kernel.org,seu.edu.cn,gmail.com,baylibre.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,pku.edu.cn:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Tue, 08 Dec 2026 13:17:42 +0100,
Yuanfu Xie wrote:
> 
> pcxhr_probe() requests the interrupt handlers before it allocates the
> common RMH buffer the threaded handler works on:
> request_threaded_irq(pci->irq, pcxhr_interrupt, pcxhr_threaded_irq,
> IRQF_SHARED, ...) is at sound/pci/pcxhr/pcxhr.c:1545 and mgr->prmh =
> kmalloc(..., GFP_KERNEL) at :1558 (master 292ac9b693fa). mgr comes from
> kzalloc() (:1494), so the handlers run with mgr->prmh == NULL until the
> allocation at :1558 completes.
> 
> On a shared interrupt line the handlers can run as soon as
> request_threaded_irq() has registered them: pcxhr_interrupt()
> (sound/pci/pcxhr/pcxhr_core.c:1211) wakes the threaded half on an event,
> pcxhr_threaded_irq() (:1260) calls pcxhr_msg_thread() (:1324), which
> takes prmh = mgr->prmh (:1030) and, when the event bits include
> FREQ_CHANGE or TIME_CODE, calls pcxhr_init_rmh(prmh, CMD_TEST_IT)
> (:1045).  pcxhr_init_rmh() writes rmh->cmd[0] at :721, a write at NULL +
> 8.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified snd_pcxhr module,
> bound to the guest's e1000 PCI device with driver_override. A test
> module held the probe thread for 3 s right after request_threaded_irq()
> with a kretprobe and called the two handlers from a kernel thread in
> that window, as a device on the shared interrupt line would:
> 
>  BUG: KASAN: null-ptr-deref in pcxhr_threaded_irq+0x546/0x650 [snd_pcxhr]
>  Write of size 4 at addr 0000000000000008 by task pcxhr_trig/85
>  CPU: 1 UID: 0 PID: 85 Comm: pcxhr_trig Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   pcxhr_threaded_irq+0x546/0x650 [snd_pcxhr]
>   worker_fn+0x18d/0x1f0 [pcxhr_trig]
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000008
>  Oops: Oops: 0002 [#1] SMP KASAN NOPTI
> 
> 0x8 is the offset of cmd[0] in struct pcxhr_rmh.  On a kernel without
> KASAN the same write faults and the IRQ thread is killed by the Oops.
> 
> Allocate the common RMH before request_threaded_irq(), so that the
> handlers always find mgr->prmh set.  The failure path stays correct: a
> failed kmalloc() runs pcxhr_free(), whose free_irq() is skipped because
> mgr->irq still holds the -1 stored at sound/pci/pcxhr/pcxhr.c:1536 and
> whose kfree() is safe on NULL.
> 
> Fixes: e12229b4d2b7 ("[ALSA] Add PCXHR driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
