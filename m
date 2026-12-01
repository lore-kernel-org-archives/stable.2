Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111620;
	b=XrTfkK/rdzMNbvgufbZUbOM4Wn6dR/Qo/QavGwhVMgt5wKt0sE9pdwIc5ljuCSFZrapJ
	 YMbNhXb2I3QqNXKRhDR62T46YGO7+yOYnn8/1bF5NigjySaX4TGsO4Myrd9pH/S7eIwGg
	 ULC6MLofRw8HBGG31gP1LZlIoGtSmu3VHqT30XsQsM8OrJxeSxTIbENKh9ULY9FI6fXMf
	 et6VnJO6wqofcErxm0trFVJgez9yEYsGZoiJOZUfOy3LRpv8Ee6ew6b/0H76Yx947fVkc
	 LtWNimtEbSTpiVUHlIXmenk/fKeyYAsWm7L295/zQrSIjk4JdV6KkYVZ06nFkNb3NHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111620;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=yokS+3Y9ZlssTFElvFTxPKgzZ00SHIZ7xemEv8lmrB8=;
	b=VSNDvOPrxR/KYQ40RIRiZlGtvfbD9cy4nBni8Fi+7u89l17WA0TFS8h0Sw0slNmKZrXd
	 KTycZEh614suqHDDVoDOYLb0Nyqhqv2RpR5IaHn3i5ZquvJ5W+CJvP0mtLRPR4ZUeH/W4
	 IiV+vpmkWKGhv18xVvRfSi6e0LW+q2J/JIJ8aevO0m4rgCqLb3w4KYQMzBOWooYAmWiCf
	 Fdaq+motKcWaJBR28HY773UMOmWlA2F2LbvJ8WiG6qzXAflsEUAQK48/UE+CByOurlBWr
	 lNxov58X4upXAtDU9onCprn8B0ra4Q2VRrf4sK4xzgq5xDyW2zZMeWeq3kgLm/fZr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KIurAHAA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9QN047bd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ds+ebZtW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AoD6yzv2;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81531606A327;
	Tue,  1 Dec 2026 07:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81531606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KIurAHAA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9QN047bd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ds+ebZtW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AoD6yzv2
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id AD1E2223A2;
	Tue,  1 Dec 2026 07:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111617; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yokS+3Y9ZlssTFElvFTxPKgzZ00SHIZ7xemEv8lmrB8=;
	b=KIurAHAAX26GsDiuJQXORKJuemg8wmPDwtcJ8q0MyK5yd5puWi77/TPx24VZxs2NZQeOnS
	Ndcwr4JUKRmJ1ti70sUCEfT3smB+9A+z92jbfgBlu9Ki1nJ2ljNttI5lS7a97s6ffbOUEV
	gRjrHlc4UYHEZoh2Fd+3fr50AdELgPA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111617;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yokS+3Y9ZlssTFElvFTxPKgzZ00SHIZ7xemEv8lmrB8=;
	b=9QN047bdVAdbDUwc6/XAcUmv2Ve+qu7RgTVpm1k9ml1QgJwxxoUdBDBL95Q1hw8i65Um0a
	wqAJmkswkvqX7mBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Ds+ebZtW;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=AoD6yzv2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111614; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yokS+3Y9ZlssTFElvFTxPKgzZ00SHIZ7xemEv8lmrB8=;
	b=Ds+ebZtWq2FZX/lUbXWgwANjnuzpHqu0/cKPPkuAPxtUuPkq/A/0DW1159b0yNw406lgm/
	zkixDLeKaNalSejF2HX1uP1Vj2MFmECjoHpSFZwtjnAZOELd//QN9c1O7Kz1PP4zlg4siy
	6mwG8jA7eeKeGK9YWHQziU6RCnK/q+g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111614;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yokS+3Y9ZlssTFElvFTxPKgzZ00SHIZ7xemEv8lmrB8=;
	b=AoD6yzv2VXCAXpra51m6GTMMUHmYs5yFqYACiNUxTaqNHv/wWJ2URHzyAamo9Kc7n8eMB4
	BxLtpZp8XMWjn3Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 52506134E9;
	Tue,  1 Dec 2026 07:53:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UlVpCv58DmubLgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:53:34 +0000
Date: Tue, 01 Dec 2026 08:53:33 +0100
Message-ID: <878q291loi.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Jaroslav Kysela <perex@perex.cz>,	Takashi Iwai <tiwai@suse.com>,
	=?ISO-8859-2?Q?=A9erif?= Rami <ramiserifpersia@gmail.com>,	Takashi Iwai
 <tiwai@suse.de>,	linux-sound@vger.kernel.org,	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: us144mkii: Do not submit a MIDI URB when there is no data
In-Reply-To: <20261129-s2p-c02-v1-1-b697e1fe317f@mbzuai.ac.ae>
References: <20261129-s2p-c02-v1-1-b697e1fe317f@mbzuai.ac.ae>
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
X-Rspamd-Queue-Id: AD1E2223A2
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,gmail.com,suse.de,vger.kernel.org];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,mbzuai.ac.ae:email]
X-Spam-Score: -12.51

On Sun, 29 Nov 2026 08:27:43 +0100,
Arina Kharlamova via B4 Relay wrote:
> 
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> In tascam_midi_out_work_handler() the "No more data" break sits inside
> scoped_guard(), so it only leaves the guarded block and not the while
> loop. The URB is then anchored and submitted with the previous buffer
> contents and length, without its bit set in midi_out_urbs_in_flight.
> 
> Return from the handler instead, as the "no free URBs" case already
> does. The guard drops the lock on return.
> 
> Fixes: 67afec157fe6 ("ALSA: usb-audio: us144mkii: Add MIDI support and mixer controls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Applied now.  Thanks.


Takashi
