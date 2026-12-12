Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065649;
	b=wFpz7ziMSlGE9pQT9v21kJBEkIW3160XGxolNv0gxRIu7IYHn1oxUI3ecylacpjzGWut
	 zaq0Tjy0wTzSJrQjXeeMQ3lcg/r2wP9ZQKOrUH1GNseThje6o0wXcEcEiKTagrEKzWgBH
	 TKfYASf/t3DTjmXqqSqdphOLQKvy2wcXm/1dJFv5tOhAbhihl4z6pVnkWQCaUEg7q1tl/
	 HTDmJvCNNvnlPV8cgScY2YD3XlBCBn9xe2FOxXd1a1afcT/VFLIy1lS9XCwxmpAaHYjzM
	 5LJzmpipdupj6WzIBEUVyAiHeiXLqAylhygHkNxRVSym6Ja0eCjO5kn3UT32JWjXOgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065649;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=AW/+MeP8G7iE39OMTJ33xJB6+hOL5oNtOQ01mn0IAwI=;
	b=tXD3b1lYeXO1SXJm133I54mcz4wO+9WohfJ5iLnPZ8jvnXMkEHBDS7BLWb0F03hUpY9G
	 rWKAv9VYqVydB/+hNpofwQV6wrukniekvk0GKet0Yi1o+pluXCfSXyLQflQKDN2fYlzuQ
	 j4aEm0etBke6HUtCsjF0uf85InrxnErc1swrUzg5Okkn4L/rolH81sKp5WC81liV6M31c
	 /vTmzcpmw8WIBgbS9h7R2Q3ZSDjP4MrfFz9B0eHONdWK9UPUYhitpEq1/2fG4U/wDn9sX
	 PpFyqI6I6DSIopTM0Tn15b9gXRZAax2kwcfD8hHLSBG6roSclBE8esNAx/6nJc922jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rhsppFcl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FxNgXoDW;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rhsppFcl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FxNgXoDW;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D01606A330;
	Sat, 12 Dec 2026 08:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D01606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rhsppFcl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FxNgXoDW;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rhsppFcl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FxNgXoDW
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A7DA91F387;
	Sat, 12 Dec 2026 08:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797065646; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AW/+MeP8G7iE39OMTJ33xJB6+hOL5oNtOQ01mn0IAwI=;
	b=rhsppFclWroQMHvKvlECjXyOeJ0K2wrY3dli51z5ew5Hrv7pgQ5QFupbTJVuBYzMikY50y
	twx49G2kW+UbMyX6a1dtKoFDOrvF+vnfRPczA3E7+QB66itfYns8g1lD3gFn4MJ2C+eIwY
	xTwVQAcESr7rLmBSArTUNF8kPNvh81M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797065646;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AW/+MeP8G7iE39OMTJ33xJB6+hOL5oNtOQ01mn0IAwI=;
	b=FxNgXoDWiF5QIz/KuyC/ugQjUuFoQr3bxTcOpYVhkRjJpMcXsbS8StgcOtmM0RdE60iiVL
	9ljnFlpMgY9zIGCg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797065646; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AW/+MeP8G7iE39OMTJ33xJB6+hOL5oNtOQ01mn0IAwI=;
	b=rhsppFclWroQMHvKvlECjXyOeJ0K2wrY3dli51z5ew5Hrv7pgQ5QFupbTJVuBYzMikY50y
	twx49G2kW+UbMyX6a1dtKoFDOrvF+vnfRPczA3E7+QB66itfYns8g1lD3gFn4MJ2C+eIwY
	xTwVQAcESr7rLmBSArTUNF8kPNvh81M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797065646;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AW/+MeP8G7iE39OMTJ33xJB6+hOL5oNtOQ01mn0IAwI=;
	b=FxNgXoDWiF5QIz/KuyC/ugQjUuFoQr3bxTcOpYVhkRjJpMcXsbS8StgcOtmM0RdE60iiVL
	9ljnFlpMgY9zIGCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 51515134C1;
	Sat, 12 Dec 2026 08:54:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ch3dCq4LHWuYEQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 08:54:06 +0000
Date: Sat, 12 Dec 2026 09:54:05 +0100
Message-ID: <87qzfmx4k2.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Joonho Lee <mynameisjune111@gmail.com>,
	linux-sound@vger.kernel.org,
	virtualization@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: virtio: cancel control messages after resetting the device
In-Reply-To: <20261212011154.759806-2-oss.patchbox@gmail.com>
References: <20261212011154.759806-2-oss.patchbox@gmail.com>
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
X-Spam-Score: -10.80
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[suse.com,redhat.com,perex.cz,gmail.com,vger.kernel.org,lists.linux.dev];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[]
X-Spam-Level: 

On Sat, 12 Dec 2026 02:11:49 +0100,
Yuho Choi wrote:
> 
> virtsnd_remove() and virtsnd_freeze() cancel the pending control
> messages before resetting the device. Canceling drops the queue's
> reference, so a waiter can free a message the device still owns. When
> the device completes it before the reset, virtsnd_ctl_notify_cb() uses
> the freed message. Cancel the messages after the reset, when the device
> can no longer complete them.
> 
> Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
> Fixes: 575483e90a32 ("ALSA: virtio: introduce device suspend/resume support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
