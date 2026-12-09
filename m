Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804783;
	b=N2xfAbM4GMAMSuqwy59o6T99xKd/uxtlsKfJrI08nuEAI9jJ2byrzWMlXME4cbvudonH
	 oH8ATR04yLkoZIKVL3ifpGxmvgsmY1YTfcmqfiQ9bcU2ZxgMRjMcY3HYRM8rcZjPa9wXu
	 p1IApVJ48Za2NVOYC4d2Mrnoqh97xNOm+F7AteTIYjf30tcMGVWU11Cj9SOEifGOir0ES
	 ACqUo14W0OjQ9URXr38N2lCAYg+MOfwO53LV+P1K6/hjl6DAAH4Q0vly/lxXU1l3eMkMj
	 svxvQikOHxOAwVKcgTM8+HesGcNkXs/GTdDaK/7hRgekemwc5K4R2EXbTRGQ44MbZ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804783;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=naBzn2IGXAkz/h8HfPVTWpk8MUvn+IF4QgregqYgV0A=;
	b=tW2GtsIUeUQZYSuaWL4Ao5kWgN+hIPHcsG+NzAoDpE6mdzB80qH5m9w8GLbkN/X/DhEF
	 tdGEdDhLxp88pgaxwfSR6qE2M+yyUq7AyIvhjFjn3OxKHU5EEPePyQjVJo06hSvMeD6Ra
	 HEw75HRfKVJKeICvhV2Z2lSCbaGHwa3Ya1kgU/lN0xWYMQn2gwyTC+UpOMiahDzwD3ol5
	 S+k/JJbMUG73/YDPDCO7KywiVbg6J4OEVYPoMwzcToM+WsfyqFRVkn9o7b4hEiA0jRyhw
	 w4urwVVchewU3TzRV+KPSIX2epuzpuHh7VcaWkvkh7dVs22gMFgMIovVcBxLCLBVO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D9Jci8sr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kWqf61vE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D9Jci8sr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kWqf61vE;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2424606A31D;
	Wed,  9 Dec 2026 08:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2424606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D9Jci8sr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kWqf61vE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D9Jci8sr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kWqf61vE
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id BF61F22840;
	Wed,  9 Dec 2026 08:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804780; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=naBzn2IGXAkz/h8HfPVTWpk8MUvn+IF4QgregqYgV0A=;
	b=D9Jci8srfnJxt1xC7+nGE9N+Lgpp81q+2pho5bVNk12Zk4G45HK0XvyG0VmslWE6772FDC
	ALTo91X7IZH6IsGFPt+aC0FNW1XuvKHrM9O72Y6tVY8uViX6XeW09qPp/5im11TL7T7paP
	CIk4Orms8Y7rvpBbb0daJ0gvWzOXIUA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804780;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=naBzn2IGXAkz/h8HfPVTWpk8MUvn+IF4QgregqYgV0A=;
	b=kWqf61vE2VvaG892wdLWIjsQx6X1R8SfOC9pnBZqFOjuys+QneKnmLxNih2uh7n057t6if
	hd0fq0xuXkUDFcCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804780; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=naBzn2IGXAkz/h8HfPVTWpk8MUvn+IF4QgregqYgV0A=;
	b=D9Jci8srfnJxt1xC7+nGE9N+Lgpp81q+2pho5bVNk12Zk4G45HK0XvyG0VmslWE6772FDC
	ALTo91X7IZH6IsGFPt+aC0FNW1XuvKHrM9O72Y6tVY8uViX6XeW09qPp/5im11TL7T7paP
	CIk4Orms8Y7rvpBbb0daJ0gvWzOXIUA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804780;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=naBzn2IGXAkz/h8HfPVTWpk8MUvn+IF4QgregqYgV0A=;
	b=kWqf61vE2VvaG892wdLWIjsQx6X1R8SfOC9pnBZqFOjuys+QneKnmLxNih2uh7n057t6if
	hd0fq0xuXkUDFcCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 69239134AB;
	Wed,  9 Dec 2026 08:26:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /zdAEKwQGWv0DgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:26:20 +0000
Date: Wed, 09 Dec 2026 09:26:19 +0100
Message-ID: <87pkvac11w.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Yogesh Gaur <yogeshgaur.83@gmail.com>
Cc: tiwai@suse.com,
	clemens@ladisch.de,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	v1ron@mail.ru,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: oxygen: Xonar DG(X): use s8 for the capture volumes
In-Reply-To: <20261208125509.2129-1-yogeshgaur.83@gmail.com>
References: <20261208125509.2129-1-yogeshgaur.83@gmail.com>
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
X-Spam-Level: 
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,mail.ru];
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,ladisch.de,vger.kernel.org,perex.cz,mail.ru];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80

On Tue, 08 Dec 2026 13:55:09 +0100,
Yogesh Gaur wrote:
> 
> The capture volumes range from -24 to +24 but are stored in plain char,
> which the kernel has built as unsigned since commit 3bc753c06dd0
> ("kbuild: treat char as always unsigned"). A value of -1 reads back as
> 255, and change detection is wrong for negative values.
> 
> Use s8.
> 
> Fixes: cf218b2ef345 ("ALSA: oxygen: Xonar DG(X): modify capture volume functions")
> Cc: stable@vger.kernel.org
> Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175433
> Assisted-by: LLM
> Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
