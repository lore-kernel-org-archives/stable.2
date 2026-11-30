Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045103;
	b=IwRyP4H+dOuIH3dmAeK0jnDauBPY9cdcXzqr+EibngZPBxuFxBpdzIwyQxs/nQHrJdDU
	 8CWf18F8kBE6lUXm9hDmz0bX+wtmVkKYaCSIxNXRayXNB1J0TaA1o4ofXv08wiCwBJmw6
	 s8NKnGJ2PWssNmGQFru5VGb2eZ0eZLfU46LSNOBggokPRoIVKkx9KHj4vP7FSYlAW7vGt
	 6Vob/J40oZF9pBbIptNuItfWZuXPWn7HOk3PIv50nAG9CjhyYACB+/msuw/GGA+RRGoqR
	 RLRTvO5VbaTpZpBEJjmI9VUiFPJB14bpr40IEyhTfbYNxpF26mc+zer2ELP5UtEvC9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045103;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=eZH6NzRjOwx/zd8eLyy/oqQyFZ7jpKxY6NDlKFrbUt0=;
	b=qUj3Y9LKrJBoId1rqaqEGheXOt8Pbi3Zsx1XFhqhPENAnC0wIqn1xXFdzRuFzNVhaHw4
	 htjYk6ipJ1b4mFP3RVdCac7qVW7Wja7MWcUduv4YrSOoZY3UdhpcGpNLL9iO3WTbymORQ
	 zc88Vm+dMgpNgEnAFR35ShWUpJUevviAU7LH79y+bpZtTVfCqhv21JPPoq5PeCJ73BO03
	 bZaSJLTGVzlPjzmGDs1gTwT7DObOjX96wLgqwnw2YoHE4dPlVdd4uilsCADca1T9wF+v/
	 43SlpA7nbSvN9ZuL9oEU73usrUAkQcFTdjsg0QrCX61PHXLZBVcA2c6h3vuMqa4HMWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=A10jr7P7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kQAxneMw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=A10jr7P7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kQAxneMw;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17B6606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=A10jr7P7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kQAxneMw;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=A10jr7P7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kQAxneMw
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3C90F1F7B4;
	Mon, 30 Nov 2026 13:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796045101; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eZH6NzRjOwx/zd8eLyy/oqQyFZ7jpKxY6NDlKFrbUt0=;
	b=A10jr7P7TD6Pe0L1nzKBaQ5gdU18rk12ocSvTG4YeL/GQj/GSeDfNVVyd20PD4JOJ8VyjJ
	l0PR/8Q3U0iJDs2GBQWbnlyKNrwgKzT9ifpdeX8i/aUA2thO/73yW1t9SW1cPHp7gKQHZz
	NGklsD5kXhy7rptMur0S5RjKndCRkqQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796045101;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eZH6NzRjOwx/zd8eLyy/oqQyFZ7jpKxY6NDlKFrbUt0=;
	b=kQAxneMwvt8JzWHYxCGCobrlt53naVc41rrX09VldhUwnyGYap+9duPAhn9lcw8BDhns1x
	gkvP+qLbUEbxiRCQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796045101; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eZH6NzRjOwx/zd8eLyy/oqQyFZ7jpKxY6NDlKFrbUt0=;
	b=A10jr7P7TD6Pe0L1nzKBaQ5gdU18rk12ocSvTG4YeL/GQj/GSeDfNVVyd20PD4JOJ8VyjJ
	l0PR/8Q3U0iJDs2GBQWbnlyKNrwgKzT9ifpdeX8i/aUA2thO/73yW1t9SW1cPHp7gKQHZz
	NGklsD5kXhy7rptMur0S5RjKndCRkqQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796045101;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eZH6NzRjOwx/zd8eLyy/oqQyFZ7jpKxY6NDlKFrbUt0=;
	b=kQAxneMwvt8JzWHYxCGCobrlt53naVc41rrX09VldhUwnyGYap+9duPAhn9lcw8BDhns1x
	gkvP+qLbUEbxiRCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A5AB113408;
	Mon, 30 Nov 2026 13:25:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yNZ1Jyl5DWusTgAAD6G6ig:T6
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:25:00 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: david@kernel.org,
	Chris Mason <mason@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH 6.12.y 5/6] mm/mmu_gather: flush pending references early before the folio limit
Date: Mon, 30 Nov 2026 13:24:55 +0000
Message-ID: <20261130132456.391567-6-pfalcato@suse.de>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130132456.391567-1-pfalcato@suse.de>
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
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-15.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,linux.dev,suse.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	DBL_BLOCKED_OPENRESOLVER(0.00)[msgid.link:url,imap1.dmz-prg2.suse.org:helo,linux.dev:email,suse.de:email];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -15.80
X-Spam-Level: 
X-Spam-Flag: NO

From: "David Hildenbrand (Arm)" <david@kernel.org>

commit 317bd7d28b248fd4d4e14614d7c30b17a36ef4d7 upstream.

When a task zaps mappings (e.g., MADV_DONTNEED), it can drop the PT lock
and defer dropping the folio references. In the meantime, page faults
can refault pagecache folios, creating more references for the same
folios. These deferred references can build up over multiple VMAs.

Let's just request a flush after enqueueing folios whose refcount reached
a certain threshold. Start flushing well before new references are refused,
regardless of the caller's privileges.

When returning "true" from __tlb_remove_folio_pages_size(), PTE zapping
will flush the TLB before dropping the PT lock, but drop the references
afterwards. Refaults can still race with that, but flushing early reduces
the risk of letting others hit the limit.

This is a temporary measure until we have something better.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-3-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[pfalcato: massage comment]
Signed-off-by: Pedro Falcato <pfalcato@suse.de>
---
 include/asm-generic/tlb.h |  6 +++---
 include/linux/mm.h        |  1 +
 mm/memory.c               |  4 ++--
 mm/mmu_gather.c           | 10 ++++++----
 4 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index c046a09b0b48..b4f690a62305 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -73,9 +73,9 @@
  *  - __tlb_remove_folio_pages()
  *
  *    __tlb_remove_page_size() is the basic primitive that queues a page for
- *    freeing. __tlb_remove_page() assumes PAGE_SIZE. Both will return a
- *    boolean indicating if the queue is (now) full and a call to
- *    tlb_flush_mmu() is required.
+ *    freeing. __tlb_remove_page() assumes PAGE_SIZE. They return true when
+ *    a call to tlb_flush_mmu() is required, either because the queue is full
+ *    or a folio is near its refcount limit.
  *
  *    tlb_remove_page() and tlb_remove_page_size() imply the call to
  *    tlb_flush_mmu() when required and has no return value.
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 6341c9433dfb..e8c676fe8451 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1460,6 +1460,7 @@ static inline bool put_devmap_managed_folio_refs(struct folio *folio, int refs)
 /* Leave separate reserves for administrators and concurrent reference gains. */
 #define FOLIO_REF_COUNT_LIMIT		(INT_MAX - (1U << 26))
 #define FOLIO_REF_COUNT_ADMIN_LIMIT	(INT_MAX - (1U << 25))
+#define FOLIO_REF_COUNT_FLUSH_LIMIT	(INT_MAX - (1U << 27))
 
 bool folio_ref_count_over_limit_slowpath(const struct folio *folio,
 		unsigned int ref_count);
diff --git a/mm/memory.c b/mm/memory.c
index 484088946106..a6a127c5a825 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1704,8 +1704,8 @@ static unsigned long zap_pte_range(struct mmu_gather *tlb,
 	pte_unmap_unlock(start_pte, ptl);
 
 	/*
-	 * If we forced a TLB flush (either due to running out of
-	 * batch buffers or because we needed to flush dirty TLB
+	 * If we forced a TLB flush (either to release batched
+	 * references or because we needed to flush dirty TLB
 	 * entries before releasing the ptl), free the batched
 	 * memory too. Come back again if we didn't do everything.
 	 */
diff --git a/mm/mmu_gather.c b/mm/mmu_gather.c
index 04469b481b93..fc705de6a3bb 100644
--- a/mm/mmu_gather.c
+++ b/mm/mmu_gather.c
@@ -178,10 +178,7 @@ static bool __tlb_remove_folio_pages_size(struct mmu_gather *tlb,
 #endif
 
 	batch = tlb->active;
-	/*
-	 * Add the page and check if we are full. If so
-	 * force a flush.
-	 */
+	/* Add the pages before deciding whether we need to flush. */
 	if (likely(nr_pages == 1)) {
 		batch->encoded_pages[batch->nr++] = encode_page(page, flags);
 	} else {
@@ -189,6 +186,11 @@ static bool __tlb_remove_folio_pages_size(struct mmu_gather *tlb,
 		batch->encoded_pages[batch->nr++] = encode_page(page, flags);
 		batch->encoded_pages[batch->nr++] = encode_nr_pages(nr_pages);
 	}
+	/* Flush pending references well before new references are refused. */
+	if (unlikely((unsigned int)folio_ref_count(page_folio(page)) >=
+		     FOLIO_REF_COUNT_FLUSH_LIMIT))
+		return true;
+
 	/*
 	 * Make sure that we can always add another "page" + "nr_pages",
 	 * requiring two entries instead of only a single one.
-- 
2.56.0

