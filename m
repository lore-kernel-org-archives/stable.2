Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221244;
	b=aZMLm5WR8kR3p0nP4csFu3uk+8IzD+QMB4QC5Qybb1R4Iif/LdCMJwhxe2CND29iBUwO
	 YUPdx486tWxt+A0O/Nz7Qasm84vIbXka4sVwnwvsz0jSw9BYA3Y95UynpbTr9+g41ulbl
	 FGx0tKbQAcGC47uBH2slKIf9cNQNnaZ7We5rsaJe0EzuWBe7AZP8Ow6I4mpBakuC5mwte
	 iFMWD0XR5XmlAZTewqYkB51TiTxuwLy4EpkY58sKm/vjc/kCRtvOdhZ9WSetI+I7DSCeB
	 6ML6To2kxsD58eTYj9v9NSGO5HlOB0Fo2r6SxMWmcsEkU0Z1Y1cHUUO6VX801fxZXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221244;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=vpgn6rDwxPgPeHjJZcGYjDEfXommqHUdYmXpvaJ1TbY=;
	b=kh50o9if/LA6gzCmZGWXDu60m4BbEGJNzxHlAnXIGLOjxJv7Ym+UiIo/CbVc5B8PMhfl
	 59HQnQavm+GcPro5vQPdJr4jRqYMx+FFRKRQNXgoHLWBWEqxU1TGPAQ0zNFrznPk7627H
	 cfQwD6LhIiagaxvYCE7NTG64L/C0bUWVShu84QIT4Jhj5vlbvSOHn4t++QWmZRUat5wPf
	 52IyfDFg8eytKU9VuqXk/rhSXVrOdjRcJTJzY7b4MpRChTMus/oy0tkzUdKTzYwVKrDpF
	 Q9uzLASjMQEXEWGHud8Fg41blddubuftMXCYQ1hLJKQQ2h2cbZPt6un9Xpu4tGqFA/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="vh6/kbYz";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9nTqNWNj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="vh6/kbYz";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9nTqNWNj;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3B3606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D3B3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vh6/kbYz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9nTqNWNj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vh6/kbYz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9nTqNWNj
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CCEAC2258B;
	Wed,  2 Dec 2026 14:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796221234; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vpgn6rDwxPgPeHjJZcGYjDEfXommqHUdYmXpvaJ1TbY=;
	b=vh6/kbYzh0nj3iqPYKQec8pUw53bY1MDGd8uAS9vqmeiWB+h0JdqTfIRfF/IR5R0xbEdSl
	YXpVhGwrD99E1VZpxAehsbwfm7Vm/BXYFh7uYPMz6ayU229VeuslxUPn7A87s6fDg03gmZ
	NpYuTZeskM/rco5baQwrphVgD+ME8HY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796221234;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vpgn6rDwxPgPeHjJZcGYjDEfXommqHUdYmXpvaJ1TbY=;
	b=9nTqNWNjpuvjev1XwutlrxfW9jztXXJi7ULNp8A51o2R+ELJ6MJTyeK46ppf09R0Or0zd8
	W6NRkJnFO0bSt1BQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796221234; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vpgn6rDwxPgPeHjJZcGYjDEfXommqHUdYmXpvaJ1TbY=;
	b=vh6/kbYzh0nj3iqPYKQec8pUw53bY1MDGd8uAS9vqmeiWB+h0JdqTfIRfF/IR5R0xbEdSl
	YXpVhGwrD99E1VZpxAehsbwfm7Vm/BXYFh7uYPMz6ayU229VeuslxUPn7A87s6fDg03gmZ
	NpYuTZeskM/rco5baQwrphVgD+ME8HY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796221234;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vpgn6rDwxPgPeHjJZcGYjDEfXommqHUdYmXpvaJ1TbY=;
	b=9nTqNWNjpuvjev1XwutlrxfW9jztXXJi7ULNp8A51o2R+ELJ6MJTyeK46ppf09R0Or0zd8
	W6NRkJnFO0bSt1BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 709AB13505;
	Wed,  2 Dec 2026 14:20:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ytg7EDIpEGtbWAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 14:20:34 +0000
Date: Wed, 02 Dec 2026 15:20:33 +0100
Message-ID: <87se0fwyq6.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] ALSA: pcm: Remove is_oss_stream() bypass of mmap_count check
In-Reply-To: <20261202140117.1164633-2-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
	<20261202140117.1164633-2-ahmedabdelmoumen05@gmail.com>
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Wed, 02 Dec 2026 15:01:15 +0100,
Ahmed Abdelmoemen wrote:
> 
> hw_params_state_check() skips the mmap_count guard for OSS streams via
> the is_oss_stream() condition. This lets hw_params run while userspace
> holds a live VM_PFNMAP mapping obtained through /dev/dsp.
> 
> remap_pfn_range() mappings (VM_PFNMAP) carry no page reference counts,
> so the kernel cannot revoke them when hw_params reconfigures or
> reallocates the DMA buffer. The buffer can be cleared or freed while
> userspace retains read/write access to it.
> 
> Removing the bypass restores the intended safety invariant: an OSS
> caller holding a mapping gets -EBADFD on reconfiguration, the same as a
> native PCM stream. Reconfiguring the buffer under an active mapping is
> never safe regardless of stream type.
> 
> Fixes: 92ee3c60ec9f ("ALSA: pcm: Fix races among concurrent hw_params and hw_free calls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>

The same fix is already on sound.git tree for-next branch.


thanks,

Takashi
