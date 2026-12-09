Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804066;
	b=lE57pQRPAEiKmuYrRGQVH0q/hG4Vz9RjVIGv0XKzBj/f04yMmKKdqDVrOiOnY1M7rDuA
	 7k71R92+2nIyBe22GKLGKpEB2LhMMqqPfM0Ke8jZKkSh3c35W7lh/UQCNpNIuFrJyTE+m
	 EhnkhLKxs5+50/+HtCE5tHKEQKJZJP0wBRMjhx/kaFKcaRU1usJRzemVHmJtb/1roPLN4
	 1p8Cz25elOq9q44i+VPitwrFb3CiRVCdjjmFL94tu5ti8szeT4P4qB+o3Plm+0LYRCu7e
	 zJMFuugPc+XGtgkdy8pKcrhzDPPoxc+zE91YfYiy0OOafaqR+Sx3/dlOHGb1PZOrJsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804066;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=nppD0pVGIBC5VyhVAybnECoGy7INTRifxHTFCcfuVjc=;
	b=2siZI+egwEl5h82ZqBNgCTdbP6a7WffaYIr18PMym6V6Et/rq/WlkC3i6zze+ulOR2W4
	 75NNLMZqO30x6UkR7+yFtaSSGO+nrZXi5uRwwOEaAajE7z4kfBWakZ7vwb6whfnjZjmaG
	 OM4kFpN43N5cWtRrzd/NWVdEEKYvIk0Jq9r+h0VmJtxH7oblIUNha9gcSaSxqsPMNBrR4
	 jLNrsWiuLy1gKKw/WAIYD13qcTRm7OWMIXFPeycirYtm/q/F7hggKvv2EVeWaYJp2vXlO
	 hxfvhDa6lNkvtKC/6Tz9PQMLPAEkOw0n7nq9UrUoL3f/i1BXE5tRHcSF/FX9l2nzcYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghiti.fr;
	spf=pass smtp.mailfrom=ghiti.fr;
	arc=none smtp.remote-ip=217.70.183.201
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A44606A681;
	Wed,  9 Dec 2026 08:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A44606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ghiti.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 5BAE73E80D;
	Wed,  9 Dec 2026 08:14:18 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>,
	stable@vger.kernel.org
Subject: [PATCH v6] mm: zswap: don't evaluate a refault for the writeback folio
Date: Wed,  9 Dec 2026 09:14:10 +0100
Message-ID: <20261209081416.1152860-1-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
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
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTFHlZ36bq1Cz0cuQfWVZkpH+ZGi4As2kArGlbmZTprJgqpvSFPk3J6gTKQHrZQizCb5hKXXudpLlW8LK3FtcBHTri+WY4ohbTdFdmgmu4X6aJ8TD4RajwHPjNOwt9TAcvm+eTGC9KyaGHUwWi1/H0cwCz4VIg/izHnaN0vxEKznwCey4XnNkrfYfpEsJRr6lQjHZ8qZRREYKWcqthpLMaFiI1mtoIS4Tng38ZA7ELSgFK2iJk6Iv7a8Mxf4yOYBDEXi/QFYHvEZOF6Rq4qCDyQsoZKfLa7yRFQDunX6pjNLSbIFnTYex4w9pmHZbd6T6Vn7Y36G4vEOmrVy7AgAPLS+OIB4ZKCzTz7Xm4oyKlLm3dlJBMP5lP2n2jhkKKAjZAHcQkhqWO5Su/qbbzyNpnu6A8u5ctES+lOgRblAXDTB5EHec7mlGp/MgJf0YNni0i2y8GMVPAsoucto3BMaUQ9+u/JMXVUuJZogt+Nh49jrW2cGgOiJof76GG7wEZ9r16iAuM4Efhi3vzgbJFQ9b7b2bsd7PFtMlSUv432O4b2UH03EnCk8kPeZS+qenZ+8aQO0kYE3WmE/OvbVF5RNZNjBkYUvh4LxIljk+UV7G+d2UIoyRS8ZQvCgBX+v6+SQ2nVMY501xxL8c9nsPAsWS6LgxGNiJ2G8G5V/laKF/cVf9Q
X-GND-State: clean

The swap cache allocator evaluates the refault of every folio it
allocates. zswap writeback also allocates through it: the shrinker puts
a buffer folio in the swap cache to write the compressed data out, and
that allocation is then counted as an anon refault (and, if the eviction
looks recent, as an activation) even though nothing faulted the page
back in. On a workload that writes back continuously this inflates
workingset_refault_anon and workingset_activate_anon substantially.

Add __swap_cache_alloc_folio_norefault() for zswap writeback, which
allocates the folio without evaluating its refault, and keep the
evaluation in __swap_cache_alloc_folio() for swap-ins.

zswap writeback has cleared PG_active on its folio since commit
4fce3f3c696d ("mm: zswap: drop cold writeback folios via swap dropbehind").
The refault evaluation could set it, and since the folio never reaches
the LRU, which would otherwise consume the flag, it was then freed with
PG_active still set, which bad_page() catches. Without the refault
evaluation nothing sets it anymore, so drop the clear.

MariaDB sysbench oltp_read_write (10 tables of 1M rows, 8 threads, 512M
buffer pool) in a 256M memcg, zswap with writeback to an NVMe swap
partition, classic LRU, 6 runs per kernel:

                            base               patched
workingset_refault_anon     19.51M +- 0.19M    13.12M +- 0.08M   -32.8%
workingset_activate_anon     4.06M +- 0.11M     1.17M +- 0.02M   -71.1%
workingset_restore_anon      0.88M +- 0.06M     0.09M +- 0.01M   -89.8%
zswpwb                       6.41M +- 0.05M     6.42M +- 0.05M    +0.1%
transactions/s              868 +- 33          878 +- 18          +1.2%

Without the refault evaluation, the buffer no longer picks up the
workingset state of the slot's shadow, so the shadow minted when the
buffer is freed does not carry it anymore. Patch 3 of the previous
version [1] keeps the slot's original shadow across writeback, which
restores that state, so it is not fixed here.

Link: https://lore.kernel.org/linux-mm/20261201175729.790028-4-alex@ghiti.fr/ [1]
Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Cc: stable@vger.kernel.org
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Co-developed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
v5 -> v6:
- Send this fix alone. Instead of moving the refault evaluation out of
  the swap cache allocator into every swap-in caller, add a separate
  allocation function for zswap writeback and leave the swap-in paths
  untouched.
- Drop the folio_clear_active() this makes unnecessary (see changelog).
- Rebase on mm-new.

v5 also kept the slot's original shadow across writeback. That part is
postponed: today the shadow is replaced by a new one when the writeback
folio is freed, so the slot looks recently evicted and loses the
workingset bit of the original eviction.

v5: https://lore.kernel.org/linux-mm/20261201175729.790028-1-alex@ghiti.fr/

 mm/swap.h       |  3 +++
 mm/swap_state.c | 43 ++++++++++++++++++++++++++++++++++++-------
 mm/zswap.c      |  6 ++----
 3 files changed, 41 insertions(+), 11 deletions(-)

diff --git a/mm/swap.h b/mm/swap.h
index d488a69c2809..778c0b2c10bf 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -316,6 +316,9 @@ void swap_cache_del_folio(struct folio *folio);
 struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
 				       unsigned long orders, struct vm_fault *vmf,
 				       struct mempolicy *mpol, pgoff_t ilx);
+struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
+						 struct mempolicy *mpol,
+						 pgoff_t ilx);
 /* Below helpers require the caller to lock and pass in the swap cluster. */
 void __swap_cache_add_folio(struct swap_cluster_info *ci,
 			    struct folio *folio, swp_entry_t entry);
diff --git a/mm/swap_state.c b/mm/swap_state.c
index da65d75ceead..5ccd93946132 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -432,7 +432,8 @@ void __swap_cache_replace_folio(struct swap_cluster_info *ci,
 static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 					swp_entry_t targ_entry, gfp_t gfp,
 					unsigned int order, struct vm_fault *vmf,
-					struct mempolicy *mpol, pgoff_t ilx)
+					struct mempolicy *mpol, pgoff_t ilx,
+					void **shadowp)
 {
 	int err;
 	swp_entry_t entry;
@@ -506,12 +507,12 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 
 	/* memsw uncharges swap when folio is added to swap cache */
 	memcg1_swapin(folio);
-	if (shadow)
-		workingset_refault(folio, shadow);
 
 	node_stat_mod_folio(folio, NR_FILE_PAGES, nr_pages);
 	lruvec_stat_mod_folio(folio, NR_SWAPCACHE, nr_pages);
 
+	if (shadowp)
+		*shadowp = shadow;
 	return folio;
 }
 
@@ -524,9 +525,9 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
  * @mpol: NUMA memory allocation policy to be applied
  * @ilx: NUMA interleave index, for use only when MPOL_INTERLEAVE
  *
- * Allocate a folio in the swap cache for one swap slot, typically before
- * doing IO (e.g. swap in or zswap writeback). The swap slot indicated by
- * @targ_entry must have a non-zero swap count (swapped out).
+ * Allocate a folio in the swap cache to swap in one swap slot, and evaluate
+ * its refault. The swap slot indicated by @targ_entry must have a non-zero
+ * swap count (swapped out).
  *
  * The returned folio is locked and is NOT on the LRU. The caller must either
  * add it to the LRU with folio_add_lru() so page reclaim can find it, or free
@@ -543,6 +544,7 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 	int order, err;
 	struct folio *ret;
 	struct swap_cluster_info *ci;
+	void *shadow;
 
 	ci = __swap_entry_to_cluster(targ_entry);
 	order = highest_order(orders);
@@ -553,7 +555,7 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 
 	do {
 		ret = __swap_cache_alloc(ci, targ_entry, gfp, order,
-					 vmf, mpol, ilx);
+					 vmf, mpol, ilx, &shadow);
 		if (!IS_ERR(ret))
 			break;
 		err = PTR_ERR(ret);
@@ -563,9 +565,36 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 		order = next_order(&orders, order);
 	} while (orders);
 
+	if (!IS_ERR(ret) && shadow)
+		workingset_refault(ret, shadow);
+
 	return ret;
 }
 
+/**
+ * __swap_cache_alloc_folio_norefault - Allocate a folio in the swap cache
+ * without evaluating its refault.
+ * @entry: swap entry of the slot
+ * @gfp: memory allocation flags
+ * @mpol: NUMA memory allocation policy to be applied
+ * @ilx: NUMA interleave index, for use only when MPOL_INTERLEAVE
+ *
+ * Like __swap_cache_alloc_folio() for an order-0 folio, but for a folio that
+ * is not a swap-in, such as the buffer zswap writeback writes the slot's data
+ * out from: its refault is not evaluated.
+ *
+ * Context: Caller must protect the swap device with reference count or locks.
+ * Return: Returns the folio if allocation succeeded and folio is in the swap
+ * cache. Returns error code if failed due to race, OOM or invalid arguments.
+ */
+struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
+						 struct mempolicy *mpol,
+						 pgoff_t ilx)
+{
+	return __swap_cache_alloc(__swap_entry_to_cluster(entry), entry, gfp, 0,
+				  NULL, mpol, ilx, NULL);
+}
+
 /**
  * swap_writeback_dropbehind_folio - drop a dropbehind swap cache folio
  * @folio: the off-LRU folio whose writeback has completed
diff --git a/mm/zswap.c b/mm/zswap.c
index 6a66b898ab47..fc3f189ed8d4 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1094,8 +1094,8 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 		return -ENOENT;
 
 	mpol = get_task_policy(current);
-	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
-					 NO_INTERLEAVE_INDEX);
+	folio = __swap_cache_alloc_folio_norefault(swpentry, GFP_KERNEL, mpol,
+						   NO_INTERLEAVE_INDEX);
 	put_swap_device(si);
 
 	/*
@@ -1108,8 +1108,6 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	if (IS_ERR(folio))
 		return PTR_ERR(folio);
 
-	folio_clear_active(folio);
-
 	/*
 	 * folio is locked, and the swapcache is now secured against
 	 * concurrent swapping to and from the slot, and concurrent
-- 
2.53.1-Meta

