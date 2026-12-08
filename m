Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750080;
	b=bh3JvM4J/1IkCbp4AmcOE9d6t6XkQi9KV1MiOAdW7+dNzy2agrfqStGRSvr7CMA7avXN
	 +9CMKBD64zxSVN7YgRkkQTLLe2S8Bi1s4nAZwIZwNd+RffpO9QJG7d/BFg5Ko8LuaX34H
	 6pH6FhQ3/bSTHdVUcf3KTJHFwpCImCzKmR9DCZ5hI9O+ZcOFO5fw45E1z08KT+rxrGDuV
	 t1y/NmFNOtyVw+eT0Gy434nfo49bq5zRRdGArJjLAbyWSwbapYFa8yKftKElxuWLol4V9
	 UHyN9mB3nIZLTmSZmDXiUN15meaqCa5K+STkaJNBqVOznDuAvguUdqCgw55YpqeaZgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ph8cD3k2Sp2HgftVnouR1UAQ7FGjYeZxCtaXXRe8Q1E=;
	b=RJvxhhVXjF1MpEo/mkSzgYUjkDpXjtMCrxBtcJ56EznInJnUUc/GYBnXL9bf6w/2Kapq
	 swKjsisPtyYHsjmEPm9sPPo7JrFQVG2wPW7BoZBuptbKF0UxaKw04gY9WtNhMH+uij2ac
	 ChAuqJRo4T5S9Siesv6CyDoT4tiNHgwx2idRJ4j/rI/+/1GvNFotgxC22ETgrk/G0rEIl
	 fQ48aRiZ01oSMl/OM6nYUJU0Lgzr4cifQbxK6b7ltrO3ozvLX5qb3QHVZfcrp0wcx60pu
	 1Tt3JGzvK2OWgfyDDkSnAj0AJjaj6CIRcJgP6J2eASn2RJ4xkJyJ/I+SNpBm+PJutxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gd8tsNxI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2142E606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gd8tsNxI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26881F0092B;
	Tue,  8 Dec 2026 17:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750080;
	bh=ph8cD3k2Sp2HgftVnouR1UAQ7FGjYeZxCtaXXRe8Q1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gd8tsNxIYf1tlQphrLKj4PvQBb3u34c0mFgSqRAnvrgik6m/ba9Y0s884MAE6R6/2
	 yQR+6Y/wkxiJWM10aXoenqDBf2BNIu6C0GoKZWE+MMaKY4X0nAxQkpWkijIAishqwq
	 BcrAquC+0OoNL5+kIfhkMTHQGmSt6YhfBlUl6BJKwYiQTzibtWVrsmrylhUeTx+6Ko
	 V+9R6FzvzpS1JeZijFo2aRmvA/rprJeE71duUPMIK8qhMJeQptY44EcvQRUbYKvJQX
	 o0jYqKs7VTMHEI9cfF201ffqyeiui1ggGdcgOOJL1gzDFTSxdostrcY59BM0KhItDD
	 5ae9NgVts+O1A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@redhat.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <zhengqi.arch@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/3] mm: vmscan: remove folio_test_private() check in pageout()
Date: Tue,  8 Dec 2026 12:14:35 -0500
Message-ID: <20261208171428.3083170-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120724-zips-flakily-7425@gregkh>
References: <2026120724-zips-flakily-7425@gregkh>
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

From: Baolin Wang <baolin.wang@linux.alibaba.com>

[ Upstream commit d94d9293a1ecde99514026950ded294dd5562e30 ]

Patch series "some cleanups for pageout()", v2.

Since we no longer attempt to write back filesystem folios in pageout(),
and only tmpfs/shmem folios and anonymous swapcache folios can be written
back, we can remove the redundant folio_test_private() related logic to
simplify the logic of pageout(), as tmpfs/shmem and swapcache folios do
not use the PG_private flag.

This patch (of 2):

The folio_test_private() check in pageout() was introduced by commit
ce91b575332b ("orphaned pagecache memleak fix") in 2005 (checked from a
history tree[1]).  As the commit message mentioned, it was to address the
issue where reiserfs pagecache may be truncated while still pinned.  To
further explain, the truncation removes the page->mapping, but the page is
still listed in the VM queues because it still has buffers.

In 2008, commit a2b345642f530 ("Fix dirty page accounting leak with ext3
data=journal") seems to be dealing with a similar issue, where the page
becomes dirty after truncation, and it provides a very useful call stack:

truncate_complete_page()
      cancel_dirty_page() // PG_dirty cleared, decr. dirty pages
      do_invalidatepage()
        ext3_invalidatepage()
          journal_invalidatepage()
            journal_unmap_buffer()
              __dispose_buffer()
                __journal_unfile_buffer()
                  __journal_temp_unlink_buffer()
                    mark_buffer_dirty(); // PG_dirty set, incr. dirty pages

In this commit a2b345642f530, we forcefully clear the page's dirty flag
during truncation (in truncate_complete_page()).

Now it seems this was just a peculiar usage specific to reiserfs.  Maybe
reiserfs had some extra refcount on these pages, which caused them to pass
the is_page_cache_freeable() check.

With the fix provided by commit a2b345642f530 and reiserfs being removed
in 2024 by commit fb6f20ecb121 ("reiserfs: The last commit"), such a case
is unlikely to occur again.  So let's remove the redundant
folio_test_private() checks and related buffer_head release logic, and
just leave a warning here to catch such a bug.

[akpm@linux-foundation.org: redo comment, per David]
  Link: https://lkml.kernel.org/r/17d1b293-e393-4989-a357-7eea74b3c805@redhat.com
[baolin.wang@linux.alibaba.com: remove comment and WARNing, per Hugh and others]
  Link: https://lkml.kernel.org/r/392a9ca3-31ac-4447-bd44-3c656d63e4ca@linux.alibaba.com
Link: https://lkml.kernel.org/r/cover.1758166683.git.baolin.wang@linux.alibaba.com
Link: https://lkml.kernel.org/r/9ef0e560dc83650bc538eb5dcd1594e112c1369f.1758166683.git.baolin.wang@linux.alibaba.com
Link: https://git.kernel.org/pub/scm/linux/kernel/git/tglx/history.git [1]
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Acked-by: David Hildenbrand <david@redhat.com>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Hugh Dickins <hughd@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <zhengqi.arch@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 4436e171b0a4 ("mm: vmscan: allow writeout of swapcache folios without anon mappings")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 8556318ff721d..35f028b9fa762 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -694,23 +694,8 @@ static pageout_t pageout(struct folio *folio, struct address_space *mapping,
 	 * swap_backing_dev_info is bust: it doesn't reflect the
 	 * congestion state of the swapdevs.  Easy to fix, if needed.
 	 */
-	if (!is_page_cache_freeable(folio))
+	if (!is_page_cache_freeable(folio) || !mapping)
 		return PAGE_KEEP;
-	if (!mapping) {
-		/*
-		 * Some data journaling orphaned folios can have
-		 * folio->mapping == NULL while being dirty with clean buffers.
-		 */
-		if (folio_test_private(folio)) {
-			if (try_to_free_buffers(folio)) {
-				folio_clear_dirty(folio);
-				pr_info("%s: orphaned folio\n", __func__);
-				return PAGE_CLEAN;
-			}
-		}
-		return PAGE_KEEP;
-	}
-
 	if (!shmem_mapping(mapping) && !folio_test_anon(folio))
 		return PAGE_ACTIVATE;
 	if (!folio_clear_dirty_for_io(folio))
-- 
2.53.0

