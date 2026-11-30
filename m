Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043993;
	b=qg1iU7cl5asJcufVsptcQIIj9DUTAFHCuIHShqM03OGlKyq5DeM//eBzzXjAuubQ9SI2
	 v9c2Ysee8hiJywlPFY2eGuaZn782oU/z0qmftRZrKuWxcDUHr/K7a6MnQLdiZYh4/boGW
	 pnCk50C4MtZmOHRs37pKILW8/190YsFveZ4ZSQeHAR4qFRqGgE/vPSxZRtZifT7W9N4fP
	 o+T7dehmykH6PHpbwrQfsK+i1ybAz1qeCBCaA/2ldpq061xzqQM+LN8OhpQhT2SI3nK7K
	 8Ku7G54i9r/UIx1xsUmjeksy4z/zppjL4BSwILIsHOJRae1pz7uTkb9b2NL0H4b270Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043993;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=K4fxtf5fSZZNMX9ASe57rSFDrGQehrRW7loDsS/POEsS5J1DInCpoL2yjBdfKu6yHb+0
	 d0cwrXXFHC0ViW0BJxl9eVUFvSONSBqaQgSfgshn3uUH7y82+OzlgIRCYHnPtj+7cocwi
	 AOK+1FnuPupv+pw0iMAcMUPokTh8jOQe5Vojl/axNWohDcV5GRDDf9mD6gvWCdgIYZXPL
	 cZnMK7Q47XPgHCJAG/iln9gMFAN6KdNU3uAriK41XwfLmO34RP4cc3aGxLyjkoMMsngVd
	 aWkkZuLcQv1AdqKJoX7qvXIYkrYrsosOd19gcpVcikw62Mow4dkcaO2baP5czBenejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="Qg/wos3y";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PKb3gr69;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="Qg/wos3y";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PKb3gr69;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB70606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB70606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qg/wos3y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PKb3gr69;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qg/wos3y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PKb3gr69
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B991E220BC;
	Mon, 30 Nov 2026 13:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=Qg/wos3yoSHTs2UnvDvdnhTTkW+YjNq3+zSO5OvqYEGk2eLzsPqz/aMD3UZC8jkceo8XS6
	dshuvFnS+kRQFH4oaXtsFfMAIRmbgZCYUZyNn5j905g384OLtNclsE7162bdJvpVU5pNi1
	mH3cenUdivRUJTHOc2QncRmIQkyw4Zw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043990;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=PKb3gr6916xmqD9yULSHEMM3Wu37klwTvU/s2MtmQZIf6CCSR1AFPpGO8HHI9+qPQp62MM
	1qgbAOsKdS2L/nDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=Qg/wos3yoSHTs2UnvDvdnhTTkW+YjNq3+zSO5OvqYEGk2eLzsPqz/aMD3UZC8jkceo8XS6
	dshuvFnS+kRQFH4oaXtsFfMAIRmbgZCYUZyNn5j905g384OLtNclsE7162bdJvpVU5pNi1
	mH3cenUdivRUJTHOc2QncRmIQkyw4Zw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043990;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/12YVMf95kaweNZF/2vF77jczXORtBbi3nwboz+OjM0=;
	b=PKb3gr6916xmqD9yULSHEMM3Wu37klwTvU/s2MtmQZIf6CCSR1AFPpGO8HHI9+qPQp62MM
	1qgbAOsKdS2L/nDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 51CC713326;
	Mon, 30 Nov 2026 13:06:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lXDhCNZ0DWvROgAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:06:30 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: Pedro Falcato <pfalcato@suse.de>,
	linux-mm@kvack.org
Subject: [PATCH 6.18.y 0/5] Backport of "mm: limit pagecache folio refcount"
Date: Mon, 30 Nov 2026 13:06:23 +0000
Message-ID: <20261130130628.389952-1-pfalcato@suse.de>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

Hi,

here's the backport of the "mm: limit pagecache folio refcount" (or part of
it) to v6.18. This was mostly trivial, all patches Mostly Apply, apart from
a couple of userfaultfd hunks.

Note that these backports, as well as the following ones for 6.12, do
not include the net fixes, which haven't hit mainline yet.

Anyway, please consider for stable.

To: stable@vger.kernel.org
Cc: linux-mm@kvack.org

David Hildenbrand (Arm) (5):
  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/mmu_gather: flush pending references early before the folio limit
  iommufd: fix cleanup when adding memfd folio pins fails
  mm/gup: limit pagecache folio refcount when grabbing references

 drivers/iommu/iommufd/pages.c | 15 ++++--
 fs/fuse/dev.c                 |  4 +-
 include/asm-generic/tlb.h     |  4 +-
 include/linux/mm.h            | 89 +++++++++++++++++++++++++++++------
 mm/filemap.c                  | 28 +++++++----
 mm/gup.c                      | 32 ++++++++-----
 mm/huge_memory.c              | 32 ++++++++++++-
 mm/internal.h                 |  4 +-
 mm/memory.c                   | 39 ++++++++++++---
 mm/migrate.c                  | 11 +++++
 mm/mmu_gather.c               | 10 ++--
 mm/shmem.c                    |  7 ++-
 mm/swap.c                     | 26 ++++++++++
 mm/userfaultfd.c              |  4 ++
 14 files changed, 247 insertions(+), 58 deletions(-)

-- 
2.56.0

