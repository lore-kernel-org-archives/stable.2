Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673544;
	b=Okha4XpyrTA2TEnVYKRereQAx3+JWn5Sn2mNpm76Qsv0y3lSMNyNkr2ChLWQUP1wmmbm
	 ZNVUwMUvJkL9Hw4qtf1nQqXsFzP71e3AWz5izYQGJkMzHIRtCP3abZNvJoj8ydFgpW47/
	 kIUlLTn4hjqsPrqM7/SyXRscOdRcLsf8JeS5zX2XnXiEKC5aLR+nSrJ2PqoeUOwpjAJXu
	 smw3CJWmwkQM9Xpb6APbXwMZQnVwsyBhOnJGEYHgvj8R16ZCxZnZPB0PASGIHMZgEbtxI
	 3pNb30Af5GWygm+6y/zdUrx0yvVCu20C/rnV+J6w7ATWQ9Z5UDVn92hs3L9fKkAD/SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673544;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hv4WTY7LaIFTKwHMhSlDwI3mW/YFxxUwFTlImyLY6QU=;
	b=vWVQDZ7a6rsMw9Br3dVTcALbMBkdGi5468p25dQ/FQGazsuDrqx9z5rLX9oET4dsooxk
	 be1Xa+71JrZzP8u2Ov5QSPqSq+6HzXNpU3kq7pj8YYPMRD6M+Kom9QzoKBGF/KPNhdxdZ
	 NxmOb6ETkC9HOdbgz8SiZDK2qo7OfknKFWJ4IHPHXG1txK3YhWbGbP1qOWPtUEhGPO//r
	 VVEwAXSSGh3PmGKCW0XEGuN97KckC1cTyq574lL8GiuXpYrb6Rv4vX5xeCuxaCXCRdea8
	 TOeAkj0I4Fxe8CQzIh7Id28a0aZN+K10uOfN0iMndQ50RG5FV5ymfbVEd6xVWg6QFVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mg8DWIM6;
	arc=none smtp.remote-ip=91.218.175.118
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F49606A336
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F49606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mg8DWIM6
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RDX+NswDIa/C+7b8gwCBmnvkTF4IUDsEPIbqdbQ4mDo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673541; v=1; x=1797278341;
 b=mg8DWIM6CFOvasP+ZyXN0ZCJNj9y35aIRtRF2bRFE7jXbJqk2HBQp+UBMTQlS8BDf4+zTugq
 SIcGAxUiA4X01Hpl8JBR5RKRdYIj3ka49MXx7B/LDd89ounS5sypfiKV4IlHGxJy7meo7RRAQj1
 T+zxzhPrnm0ZIQK74nWcxghc=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 53f51ee39f3ce987;
	Mon, 07 Dec 2026 19:59:00 +0000
X-Mizu-Trace-ID: 53f51ee39f3ce987
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] mm/filemap: clear PG_dropbehind only on clean folios
Date: Mon,  7 Dec 2026 11:58:05 -0800
Message-ID: <20261207195856.2262491-2-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207195856.2262491-1-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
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

Lookups without FGP_DONTCACHE clear PG_dropbehind, without the folio
lock unless FGP_LOCK is passed, and decrement WB_DONTCACHE_DIRTY if the
folio is dirty. filemap_end_dropbehind() clears it holding only the
folio lock. But dirtiers set PG_dirty before taking the i_pages lock to
account the folio, some without the folio lock, so for a dirty folio it
can't be told whether it has been counted yet. The counter drifts, and
RWF_DONTCACHE writes then ask the flusher for the wrong number of pages.

Clear the flag only on clean folios, holding the folio lock and the
i_pages lock, and leave the counter alone. A racing dirtier has then
either set PG_dirty first, and the flag stays, or accounts the folio
after the flag is gone.

Lookups without FGP_LOCK leave the flag alone on a folio they can't
lock. A buffered write or a fault on a folio still dirty from an
RWF_DONTCACHE write no longer keeps it cached: unless still mapped, it
is dropped after writeback, as it already is when only read with read().

With RWF_DONTCACHE writes, plain writes and faults on the same files
for five minutes, WB_DONTCACHE_DIRTY was left at -20 to -282 pages
after sync and umount on ext4 with data=journal and on XFS. With this
change it was 0.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/filemap.c | 57 +++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 41 insertions(+), 16 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index b529d7511cbd10..2e8ad06bb271fd 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1635,6 +1635,42 @@ int folio_wait_private_2_killable(struct folio *folio)
 }
 EXPORT_SYMBOL(folio_wait_private_2_killable);
 
+/*
+ * PG_dropbehind may only change on a locked folio that is clean under the
+ * i_pages lock. Dirtiers set PG_dirty before taking that lock to count the
+ * folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be counted yet.
+ */
+static bool filemap_clear_dropbehind(struct address_space *mapping,
+				     struct folio *folio)
+{
+	unsigned long flags;
+	bool cleared = false;
+
+	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
+
+	xa_lock_irqsave(&mapping->i_pages, flags);
+	if (!folio_test_dirty(folio))
+		cleared = folio_test_clear_dropbehind(folio);
+	xa_unlock_irqrestore(&mapping->i_pages, flags);
+	return cleared;
+}
+
+/* A lookup without FGP_DONTCACHE keeps a clean folio cached */
+static void filemap_lookup_clear_dropbehind(struct address_space *mapping,
+					    struct folio *folio, fgf_t fgp_flags)
+{
+	bool locked = fgp_flags & FGP_LOCK;
+
+	if ((fgp_flags & FGP_DONTCACHE) || !folio_test_dropbehind(folio) ||
+	    folio_test_dirty(folio))
+		return;
+	if (!locked && !folio_trylock(folio))
+		return;
+	filemap_clear_dropbehind(mapping, folio);
+	if (!locked)
+		folio_unlock(folio);
+}
+
 static void filemap_end_dropbehind(struct folio *folio)
 {
 	struct address_space *mapping = folio->mapping;
@@ -1643,9 +1679,11 @@ static void filemap_end_dropbehind(struct folio *folio)
 
 	if (folio_test_writeback(folio) || folio_test_dirty(folio))
 		return;
-	if (!folio_test_clear_dropbehind(folio))
+	if (!mapping) {
+		folio_clear_dropbehind(folio);
 		return;
-	if (mapping && !folio_mapped(folio))
+	}
+	if (filemap_clear_dropbehind(mapping, folio) && !folio_mapped(folio))
 		folio_unmap_invalidate(mapping, folio, 0);
 }
 
@@ -2105,20 +2143,7 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 
 	if (!folio)
 		return ERR_PTR(-ENOENT);
-	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
-		if (folio_test_dirty(folio) &&
-		    mapping_can_writeback(mapping)) {
-			struct inode *inode = mapping->host;
-			struct bdi_writeback *wb;
-			struct wb_lock_cookie cookie = {};
-			long nr = folio_nr_pages(folio);
-
-			wb = unlocked_inode_to_wb_begin(inode, &cookie);
-			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
-			unlocked_inode_to_wb_end(inode, &cookie);
-		}
-	}
+	filemap_lookup_clear_dropbehind(mapping, folio, fgp_flags);
 	return folio;
 }
 EXPORT_SYMBOL(__filemap_get_folio_mpol);
-- 
2.53.1-Meta

