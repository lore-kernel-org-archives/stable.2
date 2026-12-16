Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407090;
	b=3/oFw4RkUDhvE4AV5YfRUalQTIt48fq5HgWX3xKd5Fp3kMpxLhs7r8kJApGam+CBjx24
	 86wYwDKkzsC9ipGGqVnO6tCuFjhBEQ2WUed0c08cCaUc3hNaQy0jxKhGaU0t/YNn/gSaf
	 NMie4b6UfsB9iBpidN2kaSUI5WfbUlLJrOTrLA+eStHZB4k3U1UMx0ATx9MI45DZZnFwo
	 YPpMhfUF5E5/VT3pbATEjXyXWx6PKh2Geq7rW4KNqffyCRSDpLzLtWwoKYgXT6DlWQ1RC
	 thUTU+Jdjq09MEUFhvnpTZvjjiLPaQEmOVXvw+ZV8S4p0XPKo1/AN/+X0eNxg817OfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407090;
	h=DMARC-Filter:DKIM-Signature:Message-Id:Subject:Date:X-Original-From:
	 X-Mailer:Content-Transfer-Encoding:From:X-Lms-Return-Path:
	 Content-Type:To:Cc:Mime-Version;
	bh=cc7rXbXLs7cb+riRirmbODD7CRWARKlY1nj7F7FEod8=;
	b=c8u5H0nZTSBaCTmdVm5ap9djCcngvSb7xewo+RgoXte1FUztHy7x4HN5RcFtNUQ+6R/6
	 T1fJiES5IRau/DY7Qe9n2f6s5ApZU4SiWV4o/iffdivI6AjRyyrDZ07kXLxAdAY2WvRTQ
	 UI19JkpTThBvhh3RChTLxfvHo78LOPCMZajWrWFtCCCbFf1xoe0JaSNvxBjCcjd3lFper
	 D2rW2a60LMNxIDu6bkjA/Au1jswxLmVjad6r+TLogWYQaJsQz2aI3uNawZECqcHrN+/Td
	 CDtYJh40yP5Bi1fwi51KAbLWGTCsEq6AEz3fZUxjIFMzp03znavtq9bxpajeiEnTLCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=omGLe+TN;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83394606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83394606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=omGLe+TN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797407083; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=cc7rXbXLs7cb+riRirmbODD7CRWARKlY1nj7F7FEod8=;
 b=omGLe+TNRhQ+U9rMKjRCEY3KQ66gOhnQ2BN3cHi9VWE6BQS/QXSpUpv7r90hL0uq8tNypz
 GUPot6DDnsedxzfRra4rk0CEzrqeg9vu/L5+LenD7NHWJWULqWtdcd/qYXQAdk4+9Gg0te
 E17Zr8aS7mLFTNPNg5Q7Ct/029EFXnz9GdYHyJCtYalbeCKoQSwzoHVUVsQYnW9bHvXZbf
 E9ZVUvvKU2MAbUS7hlhFnNA7v/QLaYp8MTBiHDPSX0fLWy6VSFkfx+bTCumyGr+7M5bCGV
 vP75MDFTxXucyoHgkQzINJfAqo02CYy77qlGQ3JxnX32bHAex55erYYhfmYyhA==
Message-Id: <20261216074427.62608-1-jiacheng.98@bytedance.com>
Subject: [PATCH] mm/truncate: fix EOF truncation at the maximum page index
Date: Wed, 16 Dec 2026 15:44:27 +0800
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: 7bit
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
X-Lms-Return-Path: <lba+26b224169+44876c+vger.kernel.org+jiacheng.98@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: <linux-mm@kvack.org>
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, 
	"Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Bart Van Assche linux-fsdevel @ vger . kernel . org" <bvanassche@acm.org>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

truncate_inode_pages_range() fails to remove a folio at index
ULONG_MAX when truncating a mapping to EOF.  This can leave a stale
folio in the mapping after truncate_inode_pages_final() has returned.

For an EOF range, the function represents the end of the range as
(pgoff_t)-1.  Both XArray lookups nevertheless pass end - 1 as their
inclusive upper bound, excluding the maximum page index.

For example, on 64-bit systems with a GFS2 block size equal to
PAGE_SIZE, a corrupt metadata block number of U64_MAX can create a
folio at index ULONG_MAX before the read fails.  EOF truncation
leaves that folio in the glock mapping and can trigger GLOCK_BUG_ON()
on the final glock put.

Use an inclusive upper bound for EOF while keeping finite ranges
exclusive.  Recompute the bound after partial-folio handling, which
may shorten the range.  Stop the first pass when the lookup index
wraps, and restart the second pass at the requested range start so a
folio replacement racing with truncation is not skipped.

Fixes: 5a7203947a1d ("mm: teach truncate_inode_pages_range() to handle non page aligned ranges")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
For background on this issue, see the link below:
https://lore.kernel.org/all/e1bce40f-b8bf-4791-a906-a7f2cbfceb9a@acm.org/
And thanks for Bart Van Assche's analysis.

 mm/truncate.c | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/mm/truncate.c b/mm/truncate.c
index b58ba940be474000b657cd9f3a48d911b01b34c1..78d23bf0a6e4a6664cf7f34208c103a59addd9f5 100644
--- a/mm/truncate.c
+++ b/mm/truncate.c
@@ -367,10 +367,12 @@ void truncate_inode_pages_range(struct address_space *mapping,
 				loff_t lstart, uoff_t lend)
 {
 	pgoff_t		start;		/* inclusive */
-	pgoff_t		end;		/* exclusive */
+	pgoff_t		end;		/* exclusive, unless end_is_last */
+	pgoff_t		last;		/* inclusive */
 	struct folio_batch fbatch;
 	pgoff_t		indices[FOLIO_BATCH_SIZE];
 	pgoff_t		index;
+	bool		end_is_last = lend == (uoff_t)-1;
 	int		i;
 	struct folio	*folio;
 	bool		same_folio;
@@ -382,23 +384,25 @@ void truncate_inode_pages_range(struct address_space *mapping,
 	 * 'start' and 'end' always covers the range of pages to be fully
 	 * truncated. Partial pages are covered with 'partial_start' at the
 	 * start of the range and 'partial_end' at the end of the range.
-	 * Note that 'end' is exclusive while 'lend' is inclusive.
+	 * Note that 'end' is exclusive, except for EOF where it is the last
+	 * possible pgoff_t.
 	 */
 	start = (lstart + PAGE_SIZE - 1) >> PAGE_SHIFT;
-	if (lend == -1)
+	if (end_is_last)
 		/*
 		 * lend == -1 indicates end-of-file so we have to set 'end'
 		 * to the highest possible pgoff_t and since the type is
 		 * unsigned we're using -1.
 		 */
-		end = -1;
+		end = (pgoff_t)-1;
 	else
 		end = (lend + 1) >> PAGE_SHIFT;
 
+	last = end_is_last ? end : end - 1;
 	folio_batch_init(&fbatch);
 	index = start;
-	while (index < end && find_lock_entries(mapping, &index, end - 1,
-			&fbatch, indices)) {
+	while ((index < end || end_is_last) &&
+	       find_lock_entries(mapping, &index, last, &fbatch, indices)) {
 		truncate_folio_batch_exceptionals(mapping, &fbatch, indices);
 		for (i = 0; i < folio_batch_count(&fbatch); i++)
 			truncate_cleanup_folio(fbatch.folios[i]);
@@ -407,6 +411,8 @@ void truncate_inode_pages_range(struct address_space *mapping,
 			folio_unlock(fbatch.folios[i]);
 		folio_batch_release(&fbatch);
 		cond_resched();
+		if (end_is_last && index == 0)
+			break;
 	}
 
 	same_folio = (lstart >> PAGE_SHIFT) == (lend >> PAGE_SHIFT);
@@ -434,11 +440,13 @@ void truncate_inode_pages_range(struct address_space *mapping,
 		}
 	}
 
+	/* Partial-folio handling may have changed end back to exclusive. */
+	end_is_last = end_is_last && end == (pgoff_t)-1;
+	last = end_is_last ? end : end - 1;
 	index = start;
-	while (index < end) {
+	while (index < end || end_is_last) {
 		cond_resched();
-		if (!find_get_entries(mapping, &index, end - 1, &fbatch,
-				indices)) {
+		if (!find_get_entries(mapping, &index, last, &fbatch, indices)) {
 			/* If all gone from start onwards, we're done */
 			if (index == start)
 				break;
@@ -463,6 +471,10 @@ void truncate_inode_pages_range(struct address_space *mapping,
 		}
 		truncate_folio_batch_exceptionals(mapping, &fbatch, indices);
 		folio_batch_release(&fbatch);
+		if (end_is_last && index == 0) {
+			/* Restart after wrapping past the maximum page index. */
+			index = start;
+		}
 	}
 }
 EXPORT_SYMBOL(truncate_inode_pages_range);

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.39.5 (Apple Git-154)
