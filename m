Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907886;
	b=dd81nOTLiJycCL9U2XKHbqtUem9A3nm0kJtIcfY7OATXHkGfjx8BGd1SY78fApUyWPZM
	 lhXJ6GYFxYPM1UTpIHADOOd8sgf8Vbr/3m9Yi94g/1tTSIaY8eGeGL/GH41kcywsXScvi
	 lIJIIxjnv+v5Gxmvk8wyqYsg6ycUc5qPdpMuy0qLvx4QfyCXyHU/Nxw1XD+/cOYHwFRHb
	 8eJBYGyAkqcwLoBEDVKZLxY3umNpO9TlUvPJqgddkGgI3VVZv3fmJIQTB6tkL/avW/r4J
	 sphqa+MR7SGQYmD9N+Ok84y0m9b4yoE6LXA/NCEZbSE94eTy/3GKzg5/lywyTFbCEPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907886;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=bJvSruRGiV1b8efNc6UHNp0BWgr6/67a5NWO0vfsVkU=;
	b=Sqb50gsinIbLiHFCMJRj0xHqwYwYPoGdBs3noi5sYxZv5yq58thzPYygZmozZdtoSrFJ
	 QqgUFFrzyAarynb97t9I0mboq6Dkiz0m9lXI8Wl6oL10Lex1EgqMTiVElAmm6hJU1XHmV
	 T/8kQON3ROi36Jo7u/3mmBh8NSMIjmk0zmHZv+jxIehjHesv7tSnjPh2PM+MmxMfZHoXP
	 g7kTgTnznjp0E2S6WimM1PHAb5AhMRhG1E/ijiiS7bDfKY6Kerx/D5ijvSmf1vludJCU7
	 3jS0SK10ZMeabfDJqpAN45uJJZkVF88u+tf0bIo+SegxlC+ESEcgF6yELrbvVdcptKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WfDQUTOD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="y4D/+WQO";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WfDQUTOD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="y4D/+WQO";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FD7606A31A;
	Thu, 10 Dec 2026 13:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29FD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WfDQUTOD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=y4D/+WQO;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WfDQUTOD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=y4D/+WQO
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 8B1881F7F1;
	Thu, 10 Dec 2026 13:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796907884; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bJvSruRGiV1b8efNc6UHNp0BWgr6/67a5NWO0vfsVkU=;
	b=WfDQUTODx8c9MdMWrwmHIqDtjcYMF7D9FzXByk4sgEZeoVB0Udaqh/QspVM/EvWWolGIsj
	cQZrgwD4LERDdLzCMzYDIvtw3VQZ+TBkaJ1W7fyE4pputnZ70v0YpsGf4DkPbMwVs+RVjO
	49qcbe7s3zd8EKBffa8tAAMTjM4gajw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796907884;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bJvSruRGiV1b8efNc6UHNp0BWgr6/67a5NWO0vfsVkU=;
	b=y4D/+WQONnFS50+v+EVYaAY0NYhUoUsnyFDwH04Jx2AufoDV69EVMxWXOwxDlG5GuYqjAw
	vaiQB0Xq/qpVgFBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796907884; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bJvSruRGiV1b8efNc6UHNp0BWgr6/67a5NWO0vfsVkU=;
	b=WfDQUTODx8c9MdMWrwmHIqDtjcYMF7D9FzXByk4sgEZeoVB0Udaqh/QspVM/EvWWolGIsj
	cQZrgwD4LERDdLzCMzYDIvtw3VQZ+TBkaJ1W7fyE4pputnZ70v0YpsGf4DkPbMwVs+RVjO
	49qcbe7s3zd8EKBffa8tAAMTjM4gajw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796907884;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bJvSruRGiV1b8efNc6UHNp0BWgr6/67a5NWO0vfsVkU=;
	b=y4D/+WQONnFS50+v+EVYaAY0NYhUoUsnyFDwH04Jx2AufoDV69EVMxWXOwxDlG5GuYqjAw
	vaiQB0Xq/qpVgFBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2ADBE13682;
	Thu, 10 Dec 2026 13:04:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZpywAGyjGmtXHAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 13:04:44 +0000
Date: Thu, 10 Dec 2026 14:04:43 +0100
Message-ID: <87cxr98exg.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: cs35l41: Fix potential double free on firmware fallback
In-Reply-To: <20261208083047.2609815-1-liguangshuo@mail.sdu.edu.cn>
References: <20261208083047.2609815-1-liguangshuo@mail.sdu.edu.cn>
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
	RCPT_COUNT_SEVEN(0.00)[9];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[sdu.edu.cn:email,imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,sdu.edu.cn:email]
X-Spam-Level: 

On Tue, 08 Dec 2026 09:30:47 +0100,
Guangshuo Li wrote:
> 
> If the fallback coefficient file cannot be loaded, the fallback helper
> releases the firmware image and its filename. cs35l41_init_dsp() then
> releases both again through its scope-based cleanup.
> 
> Leave the final pair to cs35l41_init_dsp(). Earlier attempts still
> release their firmware before trying another filename.
> 
> Fixes: 81d3f4015489 ("ALSA: hda: cs35l41: Use auto-cleanup for firmware loading")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
