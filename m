Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845654;
	b=FaT6c0CmSRPcUW3gUQMN3F3c2LkqDzFAe63ucNIc+kp1i36udyzmJtzFt9B5U1vee5eA
	 qEz+oZcT20yZ3MBhWzbqtLB1GURDYdVYfLo94o6+C/t1mG2p4HSy1NNAccKDqA85rQacs
	 agiEUxFxWoupUbP2t385Wv0bTPb7IY2pI7Zy8fWpzX4hrbiRTUR4tdPJsSSzIdBSwEb1j
	 I+MZlD7gWwGmd9f2MkyCY93Ml1HnZYWnpH6p77yQUd464U9Cscs/gcr5WSjZGZbkAZjMj
	 SNr5xsbxqMEIeZ9N7c6Sv4MWDkR0nWopveYIU8bmCP7oezNryf8tjJP+rCFQrOp+apA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8AcUq9kjmbezyOTYL5QovTiixUqS7gMK4Ihr2iEmle0=;
	b=C2v6nyruxx4S61BK/4bJLUH8dnzG6Lhpfm+hwOFq4d29n1mD5tIje8Afi4IM/yf7dZWr
	 M/TIwVIcCXlJHaEZAPapMOFS9uOAcP4bAw9LPzjF4DcLBCPo2R6GZ2aw5mXcFSRHj5FVp
	 xGL7LHQ79NEg6BSi5tMZxibcd5ZyTDMKeT11aY5ufZd1KmmYHdJm/nqD0ynOLKgCUoRmi
	 oX6wsn0U+3YmI/BUb9YhsYN8EFeb7ff+PthPnBqz42wKni8G0rXF2OzaPrQktnCKkhl06
	 8qeqIUsf3Qy2hjqpT/MA9JQfDXwC1uQeop8pSUrnRawISfsN3Zyfhx//7F8zFaCajQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgtgZBrl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB5A606A31A;
	Wed,  9 Dec 2026 19:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgtgZBrl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345C11F0092B;
	Wed,  9 Dec 2026 19:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845653;
	bh=8AcUq9kjmbezyOTYL5QovTiixUqS7gMK4Ihr2iEmle0=;
	h=From:To:Cc:Subject:Date;
	b=hgtgZBrlAOlbE60JgoyLC2Gg7OF3+hHdGjTEqrUw43ZOFR9oMVY5PuTFqKHpN8OAi
	 e3kvUO/XjnPYrW2pyXGDvy0V0hK/+N46+7BjYzKRuwW0F+9hPXpeSVBdKeYIrHH8lo
	 /IKQO70kop886B/yyXlixpc6c5Pg4RhZ3xqPOePLXAeKi4Ui430nWB06L4ATWmoPjM
	 DE9ploamJAWs5ns2FOxfGQ+BqIBws4s7Z1PwsFMVVBvryeVBIjU9BIokV1yMgUksam
	 hsf1KhF+au/y+1kM2PrpCy6I5LaLZGnq2vaHX6b3BMITVt4574kEFFVivE3jGrfnSu
	 NN7zApSoVs++Q==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org,
	Chris Mason <mason@kernel.org>
Subject: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
Date: Wed,  9 Dec 2026 19:47:16 +0000
Message-ID: <20261209194716.661271-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Zswap writeback allocates a folio in the swap cache, decompresses the
previously stored page into it, and then writes it out to the backing
swap device. The allocated folio is charged to the memory cgroup that
the page was originally swapped out from.

As the folio allocation uses GFP_KERNEL, the allocation can trigger the
OOM killer if reclaim fails. This could lead to an idle cgroup getting
an OOM kill somewhat randomly due to a task in a different cgroup
invoking zswap writeback. This is possible in the limit-based writeback
worker as well as non-reclaim shrinker paths like drop_caches, which
unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
force the cgroup charge.

Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
writeback path, similar to readahead_gfp_mask(), to avoid invoking the
OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk on
-ENOMEM.

zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
entry was already invalidated, which would unnecessarily halt the LRU
walk. Return -ENOENT instead.

Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiation")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Suggested-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8e..75635319314a9 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 		return -ENOENT;
 
 	mpol = get_task_policy(current);
-	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
-					 NO_INTERLEAVE_INDEX);
+
+	/*
+	 * Avoid OOM kills, reclaim will fall back to other memcgs or using disk
+	 * swap if possible. Otherwise, an idle cgroup at its limit can be
+	 * randomly OOM killed from writeback.
+	 */
+	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN,
+					 BIT(0), NULL, mpol, NO_INTERLEAVE_INDEX);
 	put_swap_device(si);
 
 	/*
@@ -1121,7 +1127,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	 */
 	tree = swap_zswap_tree(swpentry);
 	if (entry != xa_load(tree, offset)) {
-		ret = -ENOMEM;
+		ret = -ENOENT;
 		goto err;
 	}
 
@@ -1233,9 +1239,9 @@ static enum lru_status shrink_memcg_cb(struct list_head *item, struct list_lru_o
 	 *
 	 *    Temporary failures, where the same entry should be tried
 	 *    again immediately, almost never happen for this shrinker.
-	 *    We don't do any trylocking; -ENOMEM comes closest,
-	 *    but that's extremely rare and doesn't happen spuriously
-	 *    either. Don't bother distinguishing this case.
+	 *    We don't do any trylocking; -ENOMEM comes closest (e.g. when a
+	 *    memcg is at its limit), in which case retrying immediately is
+	 *    unlikely to help and the walk is stopped.
 	 */
 	list_move_tail(item, &l->list);
 
@@ -1262,10 +1268,15 @@ static enum lru_status shrink_memcg_cb(struct list_head *item, struct list_lru_o
 		 * Encountering a page already in swap cache is a sign that we are shrinking
 		 * into the warmer region. We should terminate shrinking (if we're in the dynamic
 		 * shrinker context).
+		 *
+		 * Also stop hammering if the allocation is failing (e.g. hit
+		 * memcg limit).
 		 */
 		if (writeback_result == -EEXIST && ctl->encountered_page_in_swapcache) {
 			ret = LRU_STOP;
 			*ctl->encountered_page_in_swapcache = true;
+		} else if (writeback_result == -ENOMEM) {
+			ret = LRU_STOP;
 		}
 	} else {
 		zswap_written_back_pages++;
-- 
2.56.1.987.g2ec0ab4260-goog

