Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752207;
	b=V61GQkn0FHEYmW7beMl9I8S28Q7mBSr6bazd6/CyXuaQwmzqZm33P3FyNuhxum8K2nnk
	 ClFXZ4X+USClL6N4onFLjww1F7W+7Vesc0F2ATJtcA4dRirJsldmF8+09Yz6qbrRAr5tY
	 Knr6AngP+EEFraUlHc5yF70hKk3EAi1UVSPNy9m32LLlpIEHy05KoCM7msqF/SnE3W9pc
	 nQaF6+juh7eks7D1alvfcTW7HYHPaA7aAI9L2XSRFy2bHULmftarobTNo1UyI0tvvWziO
	 ptVfxgiPBbByL5/m29yl8t2oLFQgH5HeCuweUFVTRM+s0bMfkY1xzTXlqg9dDU3wItQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wKNH1D+hU/5HqD7+PTILVemKgWz13P9hQzcCMQVEl5Q=;
	b=DN1JJjMf1wW3E03exIekLCnOZQuGoMMqq7xFCoa6nEwNSBFpSGK4rW/pBlMygQaiTksy
	 2uQ34zuE0+tZPrjYOMStV6nC0tFs7MembRPCtDJHJDOzFgavz3qStof2PuhOY9MBuybQE
	 nE1zCcT//BokTd3wOVbAR3iZdo1BqaulcBn6eLKklwNJ6jW8LoaxW2V1mYwQfYFVFq696
	 RzAvlKNhuxcNzhbDM5bOcvneBbe+2PlTa5emsKeqWLg6pxkL65NAORSxtRnurbIuXXbhO
	 D4NInJi5WOMuByeTUz3y2s8GPEvZ9unM4EurcrqhEg6GNaiNaOS+ioDNkMLDZzB9GnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwXcVgr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5E0606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwXcVgr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3331F0092B;
	Tue,  8 Dec 2026 17:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752206;
	bh=wKNH1D+hU/5HqD7+PTILVemKgWz13P9hQzcCMQVEl5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lwXcVgr6S6rLiLqm1xNLnW7hIYa91xolcvh7+Y4iPN7xhlyatDWxSfGdeVuRBOl+M
	 /YTAGvn8fx9rsm/VjD6J1nYheDQIxikppx37TOqT2jb6kd+CwoEK/O4EmVo5Lk+b7r
	 wciSvnj2vSZ3SvSDVbE8v0Aq/prFPmq5Q41tp0/DoRP3U8OxYC7uXAx7382eYhw9G6
	 t1Nk4twC3H9g6SpJufINq7WoXppTBNrQ9Y6b/Mq/QhoqWy69D/lqZ86R/LQh8pnjv3
	 iAVPcOatfZMcnKLtuht9/ZVqjBABI0MKPLDX0aaTFdSqYBzCbFk9JZYdysgnh7J1jA
	 6jJSNIzUgWNWw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Mason <mason@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Barry Song <baohua@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm/huge_memory: use NOFS when allocating while splitting folios
Date: Tue,  8 Dec 2026 12:50:03 -0500
Message-ID: <20261208174936.3245010-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120719-boots-cadet-cefd@gregkh>
References: <2026120719-boots-cadet-cefd@gregkh>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit b4f63023d7cc2cd824f982a6f76ceb462b51fed7 ]

Splitting a file folio might allocate memory for the xarray and call
filemap_release_folio(). If either ends up in direct reclaim or
compaction with __GFP_FS, we can deadlock on the folio lock.

For example, when reclaim evicts the inode through the dcache shrinker
it can wait in truncate_inode_pages_final() for the folio that we hold
locked:

    try_split_folio()
      folio_lock(A)
      split_folio_to_list(A)
        xas_split_alloc()
          try_to_free_pages()
            super_cache_scan()
              prune_dcache_sb()
                iput_final()
                  evict()
                    truncate_inode_pages_final()
                      folio_lock(A)

This example requires that nothing else holds a reference on the inode,
and can be triggered most easily with FUSE, which evicts inodes on the
last reference.

We really must not allocate with __GFP_FS while holding a folio lock. As
Willy explains [1], direct compaction can also trigger deadlocks.

Further, xas_split_alloc() charges the XArray nodes to the memcg, and on
cgroup v1, memcg reclaim waits for file folios under writeback if
__GFP_FS is set. That can deadlock if writeback waits for a folio lock
that we hold, for example with ext4.

Let's fix it by splitting folios in a NOFS scope, so callers don't have
to care. A NOFS scope also covers allocations that filesystems make with
their own gfp flags, for example in filemap_release_folio().

On NFS, splitting folios with pending writes or ongoing writes to
fscache might now fail slightly more often, until these writes have
completed. On netfs, only folios that are being written to fscache are
affected. All fairly irrelevant.

This has medium urgency.

Fixes: 6b24ca4a1a8d ("mm: Use multi-index entries in the page cache")
Fixes: eef88fe45ac9 ("s390/uv: Split large folios in gmap_make_secure()")
Fixes: 789763523fb4 ("xarray: honor XA_FLAGS_ACCOUNT in xas_split_alloc()")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Link: https://lore.kernel.org/r/awSgk1VTUsiVQOAT@casper.infradead.org [1]
Link: https://patch.msgid.link/20261124-migrate_reclaim_deadlock-v2-1-03cc147e1e36@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Moved the NOFS scope from __folio_split() to split_huge_page_to_list(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index c9b40d69ff1fd..f31def29a86ea 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2691,6 +2691,7 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
 	struct mem_cgroup *memcg, *old_memcg;
 	struct anon_vma *anon_vma = NULL;
 	struct address_space *mapping = NULL;
+	unsigned int nofs_flags;
 	int extra_pins, ret;
 	pgoff_t end;
 	bool is_hzp;
@@ -2707,6 +2708,14 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
 	if (folio_test_writeback(folio))
 		return -EBUSY;
 
+	/*
+	 * We might allocate memory while holding the folio lock. Direct
+	 * reclaim or compaction could try evicting the inode, isolating and
+	 * locking our folio, or wait for writeback on cgroup v1, to then
+	 * deadlock on folio locks.
+	 */
+	nofs_flags = memalloc_nofs_save();
+
 	/*
 	 * switch to folio's memcg as xarray node allocation can happen and
 	 * needs to charge to it.
@@ -2848,6 +2857,7 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
 	set_active_memcg(old_memcg);
 	xas_destroy(&xas);
 	count_vm_event(!ret ? THP_SPLIT_PAGE : THP_SPLIT_PAGE_FAILED);
+	memalloc_nofs_restore(nofs_flags);
 	return ret;
 }
 
-- 
2.53.0

