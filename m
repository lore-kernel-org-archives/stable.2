Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752384;
	b=Xl0afdO5Nk4QCEhHrONk+WjvOzFsUWpmKfdvkqu5oQ/+fZzqJcrJdI5YsqgsUKrn0Gir
	 xof6S3+q1IPzqnXkvxfC68G2EeBqnVGyufduEuN09jexCL4QHCa6iV/LAqZop2u8CXcqk
	 MGLp/rA68w7Z+TEE/4do3PBVHREt1aF3I7vcCVhcX2ohB68uvsOZ64Knl7QXNNf0+kR2o
	 H/qdpYpfhYkcOWXlXX/BViVkoUAK+rIFuvO5Ce/dhgbGOT0t0E0EUekDxqbeaONQKSg2V
	 uc7/wb4NOV+CJcmcVjXJjxR5wMTeEjYLwl+CBqSmFb+hV81H2pCvYPKo2hyAJ5U62Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U2qE6Z8R2f/trl1NIsja4fEkDD8Luw9dZ7065oa5vIA=;
	b=Nv9CDvkzl9x1GQQRPbR1llCBea2o9iCdJebOT133+l0kAie945XVAeJFeHPCxDDPUfib
	 z/5G+YiQGx95b5YU7PtDY4kWvJkD34SnCpmUbRPpl0O6oWCtoGIjop2Kj35t3FaBlu0IK
	 k3Wdnh8A3r6f7yV1DmoJWjEb/mJCFUi6dRa7u8nblUCI5N9KlGN2+zSjYn7yhLvS/UO1W
	 kxdEaUfwM2voGBiC8BezseWpB6QU6gyKHhMaYQA6p3QN7upY7dJbhShkUOhS+ov5+cpWr
	 zmRoN226LJKxBaCIh9Bv55GIfzOKHi/k18/RzasPlDa5W5Ppm5t74AA5kn6cTenx6vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBlD0BbL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B27606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBlD0BbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 303CD1F0092B;
	Tue,  8 Dec 2026 17:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752384;
	bh=U2qE6Z8R2f/trl1NIsja4fEkDD8Luw9dZ7065oa5vIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nBlD0BbLSubRmfw2MEtFLTmVedQxpctMqnYZWtHrsAHfOYCvrnkeD1eYMu6/lbKLN
	 +k19i7qAw+MSvrk7mHD1BiB6XMXXBj1fyfkfdACeeHkDCPSeaC5rUGzE6VpkAVYUAY
	 z4Xix8xs5KaLRMFcpB7qC7HTUPqS6oeIAMttbBUwi5Oq+0mOT/dc3sx5YrTE0Pfg5q
	 NpWguvHx5963XeUFEJjVGLxVBCy0RhrtoA0noxJOoYrbj32dJv3I4udnCgFlEZDav4
	 ftSGmOuciX9ZmkMEWiEzb1FybGZ5l87vp+pqLhFTsdm9fFT1GVOC2MXf5iZVlcukeT
	 9sGrxzZdneqpw==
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
Subject: [PATCH 6.1.y] mm/huge_memory: use NOFS when allocating while splitting folios
Date: Tue,  8 Dec 2026 12:53:01 -0500
Message-ID: <20261208175236.3250356-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120720-luckily-partition-aa1c@gregkh>
References: <2026120720-luckily-partition-aa1c@gregkh>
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
[ sashal: Moved the NOFS scope from __folio_split() to split_huge_page_to_list(), after the writeback check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 08ea68bcf7461..8d94fc8d9e567 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2698,6 +2698,7 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
 	struct mem_cgroup *memcg, *old_memcg;
 	struct anon_vma *anon_vma = NULL;
 	struct address_space *mapping = NULL;
+	unsigned int nofs_flags;
 	int extra_pins, ret;
 	pgoff_t end;
 	bool is_hzp;
@@ -2714,6 +2715,14 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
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
@@ -2854,6 +2863,7 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
 	set_active_memcg(old_memcg);
 	xas_destroy(&xas);
 	count_vm_event(!ret ? THP_SPLIT_PAGE : THP_SPLIT_PAGE_FAILED);
+	memalloc_nofs_restore(nofs_flags);
 	return ret;
 }
 
-- 
2.53.0

