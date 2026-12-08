Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751888;
	b=BMybGVJ+ye4yY7UChnQN94zmt4hu37hP3kHW2fBdNb/tMoDXcRonzp3Y+2YuyHGwhBYS
	 HS6U+hJ5YeoUwoXz6c4Otsstq8sH6+0TuM4ojwO5ZBJ8siRTShmi5K7+2HX34CB1ALJpV
	 pFdZnCSTxyiqTKUHy3pR/K7o/5GrFwN6tem8bKonEPqc9Jaud/XzzgzwMXr7xqP3G5PxS
	 i3f6VIwo9Qkqwm6b19AKDl0wCOG/Fq1IrVV5bAPtRiieIQU1Mor8Ur86gwyHXyjz1A3iE
	 20AcDN0dEeUguArsfSQV7EdmFZJ8OphIKsSg0s/xoLPp8h8QJZt3U+MH71nAH7HJWbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Bra4nm1cEVIeSMH9GfjPi74p8Bn6jOJOmVujsDMZNUg=;
	b=NhnarlwHDembMblEfx85SXUq7FW7vteugE27/pJzx+7awZBNJ5UaZ+Hpc9wHmZJerEEi
	 Gg6Y3o42/aCNJKK3GmJChY1x6ytUEd9L6a0p3lJjeaULgnRqi4enRZ6P6NNy469Os71UP
	 5A8vDlGKJNth1ZkHYVIS1v8TvZgCpiSW+qq1moU4PzKesNT0XFI+r0+ENfF70dSxqzyZC
	 4P24WZ5elv7zxhlOVEFnmid1v9l9iSWjkSnrgB8ZksJN0C2duOyZJ7E/md+B0wA0850aS
	 3hN+bseDtcMizRpt6UObiWhBGeJVDGHXjCCWBPWo5Ts4D6t1a5SNX1JzZ0Cm+Xmfuyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPaG80E4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36941606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPaG80E4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E601D1F00936;
	Tue,  8 Dec 2026 17:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751888;
	bh=Bra4nm1cEVIeSMH9GfjPi74p8Bn6jOJOmVujsDMZNUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fPaG80E4JiTpSRUzjoU2p4If4IM+Q5Dl7/FAzjBXg1ldNz89sixTfKGVGRUQqHGpD
	 NwUZPMWQyLxQWsVUmZ6xKmhxF7NsKsvBHKukrvomHQP841qoH6SzE/Y167/rUkAnGA
	 jH2bxlJnhXbuV5jVv5Vpi1Qp0+NZFnEXtE4yjkhw0VcXXqVwnzJOFqqS5z5zjKGnWr
	 iR3a5MSx7urkLnN+NvAyZmSuBmXrmF7jDawlcnSHVeunPrAmXILa+cifOr2bVe/jzm
	 Tm24hAyrU4w/8sSxPJDD9P30iMZvbku5xqy/tUj2OeBSo5qqQw+/3loWJjirWGhMWj
	 WeJT/w8pkcHMQ==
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
Subject: [PATCH 6.12.y] mm/huge_memory: use NOFS when allocating while splitting folios
Date: Tue,  8 Dec 2026 12:44:45 -0500
Message-ID: <20261208174419.3238228-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120718-variable-mortician-29c3@gregkh>
References: <2026120718-variable-mortician-29c3@gregkh>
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
[ sashal: Moved the NOFS scope from __folio_split() to split_huge_page_to_list_to_order(), placing it after the early validation returns. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5648ea00d94fa..3b288b1c4c8cc 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3545,6 +3545,7 @@ int split_huge_page_to_list_to_order(struct page *page, struct list_head *list,
 	struct address_space *mapping = NULL;
 	struct anon_vma *anon_vma = NULL;
 	int order = folio_order(folio);
+	unsigned int nofs_flags;
 	int extra_pins, ret;
 	pgoff_t end;
 	bool is_hzp;
@@ -3605,6 +3606,14 @@ int split_huge_page_to_list_to_order(struct page *page, struct list_head *list,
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
@@ -3766,6 +3775,7 @@ int split_huge_page_to_list_to_order(struct page *page, struct list_head *list,
 	if (order == HPAGE_PMD_ORDER)
 		count_vm_event(!ret ? THP_SPLIT_PAGE : THP_SPLIT_PAGE_FAILED);
 	count_mthp_stat(order, !ret ? MTHP_STAT_SPLIT : MTHP_STAT_SPLIT_FAILED);
+	memalloc_nofs_restore(nofs_flags);
 	return ret;
 }
 
-- 
2.53.0

