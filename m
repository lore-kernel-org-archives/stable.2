Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045100;
	b=BKCREzH0VI61cLq7qdysVOZlzDTRfc/EMN810N6uHLN2gSt/TJvrm+tXhyN3rIUsWJB6
	 otgH/VuH0ciAXV3UBFyggpJEVKXRo+qiVuSNApyHcIkwKyAUOoK58WlHXlw2vCJQe5maN
	 qVCyM2CWdmebIe7lh02ldJndIu1h+3HCDxS2BFVOpBYMS9iYMXk+UfFmkquem5mz3nrin
	 kcr7yf2DshR8ly1Th+S9kyISxHOmKDssnarZ4wftGVZbf3W7nKYG9VTgh3Fw9Rw33z09l
	 5Ts7JuijlZjpQ4kZy1k550ApWr9R6HeIGoqsTKtQQ51F4iz7B845Cf88Tr/cxCk4BWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045100;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=cTr8n3aqc5qMGWJqlTUr1RI70D6Tv+EDKjgIkr3zRwA=;
	b=uOkbjY3QnO2/ldWmSo1bLsbtSIWCH4BccctwcQevLSOq7DxH2xYyAlbTNZlxHJRgCGJR
	 osSWunkvnjWsN5FSatjf6V1B/vQObzmwz8+RRDXY8R5AddZlUkuEvhjM48EVY4ylE7n//
	 GP9n90hdRL6hAfNVb6/gVDStdGYhSXbsi1GeL7zUGFA2YCM0o4srEtayNxdU8ve7BQO7d
	 reTldp6H1z7VjZsa8N67sSBhA7X/jAUNOlJckcH04UPeI0BGWBYypXS7uQTOoD2Fk/52U
	 rXfbarTesbgwbuWa0P/6SfxhzKwz6a5xGqyIjz0LAaLVKdVtDPSjkNfRuimvjDCwnBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QOvkLiyH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="X//8Tc2J";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QOvkLiyH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="X//8Tc2J";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E785606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E785606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QOvkLiyH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=X//8Tc2J;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QOvkLiyH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=X//8Tc2J
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4792A1F786;
	Mon, 30 Nov 2026 13:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796045098; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=cTr8n3aqc5qMGWJqlTUr1RI70D6Tv+EDKjgIkr3zRwA=;
	b=QOvkLiyHZZg4yJzoj6aWirOQ6qyXtv05/hE58NTPzWBfFATbKt6+ULhFjNqXQz+UK+tgQe
	vSiVuyFjgSiDXibLA/A6kx37PnFImihELfp0PA2nNQSie1X1fQi3iiGasCuhbdw/i0TFlh
	SijtQ7evwdfRL7xqy5sCorjbs1j38fc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796045098;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=cTr8n3aqc5qMGWJqlTUr1RI70D6Tv+EDKjgIkr3zRwA=;
	b=X//8Tc2JoVivvSzBz13E91q4ddjObOYuyy4eQjM3ShKAa8L9MO8jtLSTVwdf8QER23PsQl
	7Ntll44bYQjN9KDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796045098; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=cTr8n3aqc5qMGWJqlTUr1RI70D6Tv+EDKjgIkr3zRwA=;
	b=QOvkLiyHZZg4yJzoj6aWirOQ6qyXtv05/hE58NTPzWBfFATbKt6+ULhFjNqXQz+UK+tgQe
	vSiVuyFjgSiDXibLA/A6kx37PnFImihELfp0PA2nNQSie1X1fQi3iiGasCuhbdw/i0TFlh
	SijtQ7evwdfRL7xqy5sCorjbs1j38fc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796045098;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=cTr8n3aqc5qMGWJqlTUr1RI70D6Tv+EDKjgIkr3zRwA=;
	b=X//8Tc2JoVivvSzBz13E91q4ddjObOYuyy4eQjM3ShKAa8L9MO8jtLSTVwdf8QER23PsQl
	7Ntll44bYQjN9KDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D18A913408;
	Mon, 30 Nov 2026 13:24:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yNZ1Jyl5DWusTgAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:24:57 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: david@kernel.org,
	Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH 6.12.y 0/6] Backport of "mm: limit pagecache folio refcount"
Date: Mon, 30 Nov 2026 13:24:50 +0000
Message-ID: <20261130132456.391567-1-pfalcato@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,kvack.org:email];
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
it) to v6.18. This wasn't particularly trivial, all patches Kind Of Apply,
except where they don't.

This includes two patches which are dependencies (not present in the v6.18
series).

Also note that this doesn't include the iommufd patch, as it blamed commit
was only introduced in 6.13.

These backports do not include the net fixes, which haven't hit
mainline yet.

I'm probably stopping here. I tried on our (downstream) 6.4 kernel and
nothing applies. I fully expect it to not apply on 6.6 LTS, and other
vintage kernels.

Anyway, please consider for stable.

To: stable@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>

David Hildenbrand (Arm) (4):
  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/mmu_gather: flush pending references early before the folio limit
  mm/gup: limit pagecache folio refcount when grabbing references

Matthew Wilcox (Oracle) (1):
  filemap: Add folio_next_pos()

Max Kellermann (1):
  mm: constify pagemap related test/getter functions

 fs/fuse/dev.c             |  5 ++-
 fs/ocfs2/alloc.c          |  2 +-
 include/asm-generic/tlb.h |  6 +--
 include/linux/mm.h        | 89 +++++++++++++++++++++++++++++++++------
 include/linux/pagemap.h   | 66 +++++++++++++++++------------
 mm/filemap.c              | 29 ++++++++-----
 mm/gup.c                  | 32 +++++++++-----
 mm/huge_memory.c          | 10 +++++
 mm/internal.h             |  4 +-
 mm/memory.c               | 39 ++++++++++++++---
 mm/migrate.c              | 11 +++++
 mm/mmu_gather.c           | 10 +++--
 mm/shmem.c                |  7 ++-
 mm/userfaultfd.c          |  4 ++
 mm/util.c                 | 26 ++++++++++++
 15 files changed, 259 insertions(+), 81 deletions(-)

-- 
2.56.0

