Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045893;
	b=Oc/VLIWhPPQaHo22tNZN6CTGRBPH+o+hC4jk8tr4AtfbTF+fJrX7MlbFuF+VswVOEujM
	 nyZ2Ec9sawtHoR7GltY0xhuopuXPjig6auXt+iRTmlImW72bGrkP2SSj4WUJgtITcJ9ed
	 Yql5tokKvNoiBq5C8DeOSy91A0PlFJFg8RT3esLf10tGBSJtR8+IjwrA/pqZB7GAFdGPR
	 vavWHlffUe6kiYjVS3GRtwR8V4i6FUdhQcmdDGsoyPms6ZEi/YrLTiTOoeE/7OUNBIJTe
	 +SJ3yCLpzNeVK6hS+7QLG9uNly6EsXMqXOf8FEl3Fc5gvBxKS/8kKKqvd7w9cOwWibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045893;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=Zpu2iA5dDNU4vBypA+Vh/v03S67OVKl8V4OjfMof0e39/6Khpm66duQ7SGyxZ1ZkYNoa
	 rDFCApKg2rDnrL6fM8ezo93m0Kd4LXFvqWNtNGXpkQB1pBBp9CSEZ0wk+GDaE0D3BLyGM
	 wE3+/VQ983MGaHybnrFwzBTDHkbMjGbdA9seEkjKK+iea1J+v6SWdf0fgudPwUaHRJQLZ
	 mtCEaaE5xZ/UzEdxoQWUjjGf/gr9fGaEWSA6aS46MF8EK8nkkffWTudXSRjyM0ClrMmoB
	 ZZDrtzx/Df5habxt+vqEZ+IFuDkWZLPquPuDTf645pr1pFu7MP1IBIUQ4sMMR8DUmGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YVmGBu5g;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=I36dtSUB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MmNRva28;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MbgcbPwa;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE310606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE310606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YVmGBu5g;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=I36dtSUB;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MmNRva28;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MbgcbPwa
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D67121F458;
	Mon, 30 Nov 2026 13:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796045891; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=YVmGBu5g0apXe942sWHtRhQfOf0T4F6Zp4bVfJARP3vrTcUfo8CIeNLnTc0du/3mkMp9JF
	uZ64O5xtQoayTajCWM+njNWswAjLt2vqxOs6e19zWmBtCiTaJcvb7fwDkJerCZ8p+aBWnu
	B+6b14nLhCOaMXmHyoqZpp+L9JDRYM4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796045891;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=I36dtSUBVm3eV0WmQj0mDhlFUbc8Rr0bmgqoL6R74KovAXISfxdsKq+yLuiyC6+eT/J3k5
	VSJkpqDM8nK9IBCQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=MmNRva28;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=MbgcbPwa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796045889; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=MmNRva28Ndcr6lv1QV5w6ZYGeW0CaF2D+01dAJe9R0VIFPoKNfoKSsxE6NBdTu8HQTcuSB
	T1vAux+cC2gOwRALcP1xBJZZTgne/yy0BoozAQtZI0bvCPuKgk0ntY7W9bNlPHh2XTTIU6
	xYcfEnR7/FgGu6u58CHmkV7nfm0fy/I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796045889;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=MbgcbPwafvX7vKKKSL1zvXHLAYGBKuEooQIf+lpHhsAjN4Bt+uJGepNYmN/zz33ldMtT8O
	KachHxy0AeFWK6Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6FAB813408;
	Mon, 30 Nov 2026 13:38:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +p2RD0F8DWtmXAAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:38:09 +0000
Date: Mon, 30 Nov 2026 13:38:07 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: david@kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH 6.12.y 0/6] Backport of "mm: limit pagecache folio
 refcount"
Message-ID: <aw170CVKtyqrh2Rz@pedro-suse.tail5790ac.ts.net>
References: <20261130132456.391567-1-pfalcato@suse.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130132456.391567-1-pfalcato@suse.de>
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,kvack.org:email];
	TO_DN_NONE(0.00)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: D67121F458

+CC linux-mm

Of course I had to mess up when playing with send-email CC supression :)
Please see https://lore.kernel.org/stable/20261130132456.391567-1-pfalcato@suse.de/
for the full backports.

On Mon, Nov 30, 2026 at 01:24:50PM +0000, Pedro Falcato wrote:
> Hi,
> 
> here's the backport of the "mm: limit pagecache folio refcount" (or part of
> it) to v6.18. This wasn't particularly trivial, all patches Kind Of Apply,
> except where they don't.
> 
> This includes two patches which are dependencies (not present in the v6.18
> series).
> 
> Also note that this doesn't include the iommufd patch, as it blamed commit
> was only introduced in 6.13.
> 
> These backports do not include the net fixes, which haven't hit
> mainline yet.
> 
> I'm probably stopping here. I tried on our (downstream) 6.4 kernel and
> nothing applies. I fully expect it to not apply on 6.6 LTS, and other
> vintage kernels.
> 
> Anyway, please consider for stable.
> 
> To: stable@vger.kernel.org
> Cc: linux-mm@kvack.org
> Cc: "David Hildenbrand (Arm)" <david@kernel.org>
> 
> David Hildenbrand (Arm) (4):
>   mm: limit pagecache folio refcount when mapping pages
>   mm: limit pagecache folio refcount when splicing into pipes
>   mm/mmu_gather: flush pending references early before the folio limit
>   mm/gup: limit pagecache folio refcount when grabbing references
> 
> Matthew Wilcox (Oracle) (1):
>   filemap: Add folio_next_pos()
> 
> Max Kellermann (1):
>   mm: constify pagemap related test/getter functions
> 
>  fs/fuse/dev.c             |  5 ++-
>  fs/ocfs2/alloc.c          |  2 +-
>  include/asm-generic/tlb.h |  6 +--
>  include/linux/mm.h        | 89 +++++++++++++++++++++++++++++++++------
>  include/linux/pagemap.h   | 66 +++++++++++++++++------------
>  mm/filemap.c              | 29 ++++++++-----
>  mm/gup.c                  | 32 +++++++++-----
>  mm/huge_memory.c          | 10 +++++
>  mm/internal.h             |  4 +-
>  mm/memory.c               | 39 ++++++++++++++---
>  mm/migrate.c              | 11 +++++
>  mm/mmu_gather.c           | 10 +++--
>  mm/shmem.c                |  7 ++-
>  mm/userfaultfd.c          |  4 ++
>  mm/util.c                 | 26 ++++++++++++
>  15 files changed, 259 insertions(+), 81 deletions(-)
> 
> -- 
> 2.56.0
> 

-- 
Pedro
