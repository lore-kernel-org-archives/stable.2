Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804183;
	b=3NRL23WFC+1Ym9oTT7y7nCe/yZBGIjZ3cOTjhMCyVLpKuuInalJwp7i+A2PS4HTiZFp2
	 sH4wivnnUvACHUdHtXGMFkXcwVewxxwILRiMsx8W265JzvWfc/vK5KXzbp5tidSYpy1mB
	 K8JdKMN9xoxJUnzN+g8oFP3VyluLunURdJUplIOA867ixgEfKSg5DkwssFyL6CaH4soaC
	 nK1T/b2CVN5f3zRWq2UuJUJUm3KVOCts+91D18D2G5owVBnzKPkkia2AiDRlZKj6hqCIN
	 Mo8FowIEiuIrGPjHcoKIyiYjgNe/pVaHYlUj4nMwfBERkTYs/zcNyOFuQQWYIrxvDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804183;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=X9WuhqZTOqnXPwxLHaxOtfDXqAQxRwW2Jf0r+mgSK2E=;
	b=1Cb7DPa+X6RpUQ/m8PvLUsp0OiYbnmTtLt7gjNS+3OOZzjVWV15ssJtyhO72OteWyBL/
	 TETcdEuisGmWSnQonvL/DeFf9VTaGK+0en70+RXozjs4l2XZ8MyPMR64cCNARZvd9vDKT
	 LzwjT6eMZdFMyL9yo2ZsYKno0JENu/hwiSQcGa51KX2My0G2DWUlVNLTiTXPqcJePJAvg
	 PJgiyocH7jMgZcwGc5IuYwLHnJdovH1ZG2uG3Ho+V4ruwY2CaFl2l6wVd2b8De0cvpkOc
	 PFiX4gM7kURFfh3JqAarJZK2m3W7pBueDAWtwr3/Fo3H67PwYwFOTBjAzDf3qjTSDCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="mfJqRO/P";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3mQPewlz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aG8QqXwp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2OjSN5Dx;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8BF606A32F;
	Wed,  9 Dec 2026 08:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8BF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mfJqRO/P;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3mQPewlz;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aG8QqXwp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2OjSN5Dx
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 242BC1FE2E;
	Wed,  9 Dec 2026 08:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804181; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X9WuhqZTOqnXPwxLHaxOtfDXqAQxRwW2Jf0r+mgSK2E=;
	b=mfJqRO/PSzRhzq2nuDI/VmTjYpO782/knWmyxURD8W9uDX5hcZkcImfiQ2QLxlV/ox8Bc+
	NlHOurMwz1sHzaIwLvvHQL71GT+VAs+hwYCHOND9cP9ffbUU7lx5zKWZ+QyhfmRqa3/WTc
	dfxV96UljEqs9GPVm3UeTmzolsWIJoY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804181;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X9WuhqZTOqnXPwxLHaxOtfDXqAQxRwW2Jf0r+mgSK2E=;
	b=3mQPewlzrlnUquw8EG54MbqNEkSKz8enKqYhqJiMY8No7986UZLuie8bxbfqcg5ZtR2C2Q
	xT8drbrfIetybKAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=aG8QqXwp;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=2OjSN5Dx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804180; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X9WuhqZTOqnXPwxLHaxOtfDXqAQxRwW2Jf0r+mgSK2E=;
	b=aG8QqXwpm2ZLUG2pPU9NVKXTpIe2SR6+5jqzEgkt3LPAEQSVCbgHjl2jAa6HNM+cvIZM5a
	ttoWV8KLsB/VaLNOSPYDw5AgUTpEdmm8mt+9avLW7FcEz1UD1dF23TPJ6OqT+IxXS/q/6/
	5u/rsqgNyyQw8WN8HE/ezqJm4qh1XJ4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804180;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X9WuhqZTOqnXPwxLHaxOtfDXqAQxRwW2Jf0r+mgSK2E=;
	b=2OjSN5DxA8fp/oH4qrXKJ8JjeXUpStS+Evb4ln3GvD+E00kz4r3Fn6SsfDgAPdKWA/9t68
	cbd1QDV0yJmTX4AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 99B9A134AB;
	Wed,  9 Dec 2026 08:16:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +euPGFMOGWvrBAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:16:19 +0000
Date: Wed, 09 Dec 2026 09:16:19 +0100
Message-ID: <87v752c1ik.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Bharat Dev Burman <bharat.singh7924@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	stable@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming 15 dk-2xxx
In-Reply-To: <20261208232657.19592-2-bharat.singh7924@gmail.com>
References: <20261208232657.19592-2-bharat.singh7924@gmail.com>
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
X-Rspamd-Queue-Id: 242BC1FE2E
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-11.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	RCPT_COUNT_TWELVE(0.00)[13];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[suse.de,kylinos.cn,gmail.com,realtek.com,cachyos.org,vger.kernel.org,perex.cz,suse.com,vivaldi.net];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.01

On Wed, 09 Dec 2026 00:26:41 +0100,
Bharat Dev Burman wrote:
> 
> The mute LED on the HP Pavilion Gaming 15 dk-2xxx (PCI SSID 103c:88e5)
> does not work out of the box.
> 
> Add a quirk entry to map this device to ALC245_FIXUP_HP_MUTE_LED_COEFBIT,
> which was verified to control the mute LED properly by a laptop owner
> via hda-verb testing.
> 
> Signed-off-by: Bharat Dev Burman <bharat.singh7924@gmail.com>

Applied now.  Thanks.


Takashi
