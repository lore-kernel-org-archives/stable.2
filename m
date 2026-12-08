Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719194;
	b=gBouODW6V4YJMcf9P3Omd7ifH+AvuMT+HIwC1VlfgOBpwBQ+PtjLBoO+ifNl203jPuv7
	 OLVyNnwiCxJNAl+chRjIU8X/jqIhomlNjwaBcisKjyLoXir2Zb0kPFoYuQTfYEh78ecaO
	 bfpbQN9khU4Ev0i9Ty64pdLBj/pgjbHNf281sRZBISpUAF8ua/AUJlJ37tSz5RshWPdVs
	 o/HCbWS6SUjd50Ig7etefH+75bbg9Sik76vKEpIfSvduVg7dwl1aRL26bQ13DFC0v7Ytc
	 lC2y0HSWDEeH2v2YkoKXJtlMGsdiP6ppRmcJ3et8x0ehZOl1/GgeANj/GUQMiSnFCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719194;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=d7jCcM03ZUpNLM65lgi5tPbgoxadI/zvU9iDtLyW72M=;
	b=QQ2UuakOG5mLbJhnwWbz239lgB+XQ1cyVImYbBQZwOhk/dPpp/E/f5W0UReW7Q7n3eBv
	 TByqOmN3l475TT5c+JzELONCTnnffupXm/ItR/EmHzxatrSw//aIyeU6VYE3J7deFjMF6
	 3xWc5NeslOmMQPUalJws1kmF9KvD8xw/9AI83RuS4YQLKRoep4v/GA9PUrDwWJweI+adm
	 Mcw40xWf8cNXNUjrZovINCtmwuoEoUdXUHlVY4ad3B6enEPpXAWIBRl+mzb4m1CU+XKnG
	 O7GEvO2tR4fq2DBNjdBWUtpc9/dS179agbtCsCtzbvm02m1FkPrSl6gixPudHYaocSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XZohUnqO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tI96Y+PX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XZohUnqO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tI96Y+PX;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9D5606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XZohUnqO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tI96Y+PX;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XZohUnqO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tI96Y+PX
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9D1A8202FE;
	Tue,  8 Dec 2026 08:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719184; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d7jCcM03ZUpNLM65lgi5tPbgoxadI/zvU9iDtLyW72M=;
	b=XZohUnqOoWJyNrK7jCCvkfSDsBCrINQ0nZX4zGGbHUr791fzFOtk0bfEkOoIk0QT/kqM9t
	XuKBP+9st7RkWEP6vC4+StPrx8rZxZZvoVM8h4j0rUrdKHW1pF/utfXmVLYXZhzuYxScQf
	wEgMOwQKGUSosHHa6xNhyZP8MvA6u1A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719184;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d7jCcM03ZUpNLM65lgi5tPbgoxadI/zvU9iDtLyW72M=;
	b=tI96Y+PXyVkZBGaXNXhiUkJKJ83Oji7R0PSRVUmy2ZyKZSrDH6jAr+iYaiDxPV+9t8reWl
	/UdHXa5wm7E54nBQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=XZohUnqO;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=tI96Y+PX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719184; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d7jCcM03ZUpNLM65lgi5tPbgoxadI/zvU9iDtLyW72M=;
	b=XZohUnqOoWJyNrK7jCCvkfSDsBCrINQ0nZX4zGGbHUr791fzFOtk0bfEkOoIk0QT/kqM9t
	XuKBP+9st7RkWEP6vC4+StPrx8rZxZZvoVM8h4j0rUrdKHW1pF/utfXmVLYXZhzuYxScQf
	wEgMOwQKGUSosHHa6xNhyZP8MvA6u1A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719184;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d7jCcM03ZUpNLM65lgi5tPbgoxadI/zvU9iDtLyW72M=;
	b=tI96Y+PXyVkZBGaXNXhiUkJKJ83Oji7R0PSRVUmy2ZyKZSrDH6jAr+iYaiDxPV+9t8reWl
	/UdHXa5wm7E54nBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 54C0D136A9;
	Tue,  8 Dec 2026 08:39:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZKNlCVDCF2u/MAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:39:44 +0000
Date: Tue, 08 Dec 2026 09:39:43 +0100
Message-ID: <87ecbsp3n4.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: GitMcSwig@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] ALSA: hda/realtek: Fix woofer bass on Dell Inspiron 16 7640 2-in-1
In-Reply-To: <20261207-dell-7640-woofers-v4-1-f7146e97bf60@gmail.com>
References: <20261207-dell-7640-woofers-v4-1-f7146e97bf60@gmail.com>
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
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 9D1A8202FE

On Mon, 07 Dec 2026 20:57:11 +0100,
Phil McSwiggan via B4 Relay wrote:
> 
> From: Phil McSwiggan <GitMcSwig@gmail.com>
> 
> The Dell Inspiron 16 7640 2-in-1 (SSID 1028:0c96) drives its woofers
> from pin 0x17 through two TAS2781 amps, next to the main speakers on
> pin 0x14. ALC295_FIXUP_DELL_TAS2781_I2C chains to ALC289_FIXUP_DUAL_SPK,
> which ties pin 0x17 to DAC 0x02 together with pin 0x14. The woofers
> play, but with all four speakers active the bass between roughly 130
> and 200 Hz is clearly weaker than with pin 0x17 fed from DAC 0x03. With
> the main speakers muted both routings sound the same, so the two paths
> presumably partly cancel when they share DAC 0x02.
> 
> Add a fixup that keeps the TAS2781 binding, puts the main speakers and
> the headphone on DAC 0x02 and the woofers on DAC 0x03, and orders the
> speaker pins so the switches come out as "Speaker" and "Bass Speaker".
> As DAC 0x02 also feeds the headphone, rename the two DAC volume controls
> like alc285_fixup_thinkpad_x1_gen7() does, so that PulseAudio and
> non-UCM PipeWire leave them alone and use Master only.
> Also replace the "Dell Polaris 2in1" codename with the model name.
> 
> Tested on 7.3.6 with level-matched tone sweeps (woofers alone and all
> four speakers, in both orders) and a blind, randomized A/B of the two
> routings, where the new one was picked as fuller in 10 of 10 rounds.
> Speakers, volume, mute and headphones with speaker auto-mute work.
> 
> The issue was investigated and this patch drafted with the help of an
> AI coding assistant (Claude).
> 
> Fixes: ec8f26092e52 ("ALSA: hda/realtek: Add ALC295 Dell TAS2781 I2C fixup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Phil McSwiggan <GitMcSwig@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
