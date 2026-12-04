Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376093;
	b=Cls5IQGVPnnQWRLVETr+XJADMmzxB2kH1mAT7jLPBUT8d9RcdoU7t/UQo39cjJQVpWuI
	 gT+ANejH7BSfyUHJTrDo+rsJYlEgy5AuHBB1lIod1mRTsy1VkBWDsfHsVLMTcjMYAoTzN
	 1DzxDkOh/K7LDRpqT5ZJYjuXdE5KyrQmhC7w6TQGVrPJR/G0cn7JfqU+dfvgWLoWwAPG1
	 fTB6qen5vnEq75yX/p3Zyxo+fLsARh5CJ3dIG3mUP29A5cPSglxaPZp412hD1ReLFUHlb
	 5l12gYTXANKboyTNOlJZkmRQqFVcY9NvEWHML9+z6NCO/gUdCuMwSPvRkAc7jU7leGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376093;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=IbF1aWg2FpWI2Ysr92GPoCgw49Adq6zDJDctwIIUgvM=;
	b=Jl6g60CLUGT1lXVxz7tQi2SQQGz4IUA77csEaACzpIOmP8ATbysQdxZUVxw3NX4TJnsR
	 S3GQJQGXmTLHlves61/ptf+cUM5CiDxhjh0aO0ImVNZlqPmFpDACs5fpwP1Ac5634Tx2O
	 Xr2JEGOzu9J9lqqWUMuWeuUI9uegtr7QaHKOgzmCzvab5ET2g+iEoIj4Ul6hnhu4ppiyS
	 xnfbsuXu8/BIWd7Y83saYYQ2IjRU7cetyxqjLN3sMez9YtnzIMI4Debxy2EPE0j71n2Nr
	 oogGDEgIGnS9cFuWTKertK8rx9hiOA/XhLlbMn/fGuvhzNyoh2nA74IQbYeUNb9krIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="MazfVQ/z";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="sxEf/dYr";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="B/oL7nk2";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Muv9Vj0G;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6650606A686
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 09:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6650606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MazfVQ/z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sxEf/dYr;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=B/oL7nk2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Muv9Vj0G
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id F015338098;
	Fri,  4 Dec 2026 09:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796376083; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IbF1aWg2FpWI2Ysr92GPoCgw49Adq6zDJDctwIIUgvM=;
	b=MazfVQ/zNxUlFCnsuwfhqm29tGnl0JieLRzsX/P+++eTHgIznnFC/9i5mQPbGBj9Sm2lLX
	vimlp8KZLCnMaoSp37j9aMeeBkITFbevZzwyyX0TCQ4XVdcUQ3jOR3AIuhUuQT5m423WWx
	fq4xWNgetTwwTmsUNJ2gbr4Bzyunw+w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796376083;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IbF1aWg2FpWI2Ysr92GPoCgw49Adq6zDJDctwIIUgvM=;
	b=sxEf/dYrcqPnm1N16PnYNxA1H+SV+GwWNbYlCrRXosb+TVqHcPdxXTYSvI8KSpLur8aq26
	oUQN4lk7gVjK3OBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796376082; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IbF1aWg2FpWI2Ysr92GPoCgw49Adq6zDJDctwIIUgvM=;
	b=B/oL7nk2CEPPnLIZZAbaCUpnOhtj88qc9f8UO/BHX76ThTxHrJ7wiBYqhZAY6DgPqs/c8c
	/xRYlXF5atcDVXSISOB9vcdJWOswL8JiX0LiqsSILYEz7un1QkSJBc/xdlsWkRWGMGOefG
	G+Tcn5XAqfD7m+WxjawP654UvBcDSf8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796376082;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IbF1aWg2FpWI2Ysr92GPoCgw49Adq6zDJDctwIIUgvM=;
	b=Muv9Vj0G6v+UTRkbmxiQ9xBu4JSd7CghOVmAuKNw+Yasz6Z9C0Mkx3VHafrivaPhIbLnfv
	qQzPCEE3prCqu7Cw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A24451352B;
	Fri,  4 Dec 2026 09:21:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id uLxBHhKGEmv7DAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 09:21:22 +0000
Date: Fri, 04 Dec 2026 10:21:22 +0100
Message-ID: <87ik19tn8t.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lee Volkov <voilthuman@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] ALSA: usb-audio: Reuse active sync endpoint format for implicit feedback
In-Reply-To: <20261202181013.145045-3-voilthuman@gmail.com>
References: <20261202181013.145045-1-voilthuman@gmail.com>
	<20261202181013.145045-3-voilthuman@gmail.com>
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
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCPT_COUNT_FIVE(0.00)[6]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Wed, 02 Dec 2026 19:10:13 +0100,
Lee Volkov wrote:
> 
> On devices where implicit feedback shares a capture endpoint with
> multiple altsettings (such as Solid State Logic SSL 12, where 16/12ch
> capture altsets support up to 96 kHz and 10ch Altset 3 supports up to
> 192 kHz), opening capture on a non-first altsetting (e.g. Altset 3 at
> 48 or 96 kHz) and then starting playback triggers a failure:
> 
> snd_usb_find_implicit_fb_sync_format() scans subs->fmt_list from the
> first entry and picks Altset 1 because it also matches the rate and
> channel-agnostic check, ignoring that the shared sync endpoint is
> already open in Altset 3. snd_usb_endpoint_open() then rejects the
> mismatch in endpoint_compatible() and fails playback with -EINVAL
> ("Incompatible EP setup for 0x81").
> 
> Look up the live sync endpoint with snd_usb_get_endpoint() under
> chip->mutex first; if it is already opened with a compatible
> cur_audiofmt, reuse that active audioformat directly instead of
> selecting a conflicting altsetting.
> 
> Fixes: 5d15f1eb4560 ("ALSA: usb-audio: Choose audioformat of a counter-part substream")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Volkov <voilthuman@gmail.com>
> ---
>  sound/usb/implicit.c | 24 +++++++++++++++++++++++-
>  1 file changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/sound/usb/implicit.c b/sound/usb/implicit.c
> index bd4d569a8..56fb87345 100644
> --- a/sound/usb/implicit.c
> +++ b/sound/usb/implicit.c
> @@ -3,6 +3,7 @@
>  // Special handling for implicit feedback mode
>  //
>  
> +#include <linux/cleanup.h>
>  #include <linux/init.h>
>  #include <linux/usb.h>
>  #include <linux/usb/audio.h>

This is superfluous.  guard() is already used in this code.

Also, Sashiko gave an interesting review result.  Could you check it?


thanks,

Takashi
