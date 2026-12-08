Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751463;
	b=fkKHOnEzATIupK3BMGKZP6KoEHJOff3n2Q7T+PYO3Rx6EDDfPU3hmulcW7mPHvPZ5qLs
	 I50y645j0KXzuDtDjla7G01Nn2Aklm09iA/npk6LSoGXAdb3rkWh2QU2JhEcyctpFvtB5
	 fRpdv8rx17p3Dh4Eyfnf9bFvcn4KmuL7sQkH4UDHExthcYKijB8ni1w7mlyJU9qOP3hGp
	 Mkl/zLJaKvJVQ/RtOAz5tWXlbENUTiB23Mi6fFIeP+ZjNNywah5ZwN+1jm0KlZhEKwZ6S
	 tNmFgFZwlbkpzJs4jZDiIPqj0q6frUd6RUwrowAO4Yb/y3re6ixIZKtlzT6syLBW4pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OnOJDnYiUAJo4MJhkzEa2eGDKtvYEZLcFBAeBSS/Er4=;
	b=wnke8KnTsk64HK86nXQ407hjkJAOWE9WlnRgAOvlo+ujtz0y74/XeFvwQcQ1zUZOANYs
	 IbJFIgeZyEITOuBQrcrld13ZynAWgl/kwvpGQMvbNRXtgD01JILhCDyGJKF7ck26k50XB
	 nyMiZUQKAr+UGAMS/KQMvKONbycXTa4Sr+p5bgjEVp9a3KkdanrUuUW98V4IA4YB7HbwY
	 L+TjCaJ6uiWnZ5I0jtGeHBkVmjTcW5m7I0ioitX12/JMi/AX2M/c8z4TVOnMQ3CiJx6yv
	 NZ5Bts6AnLN7cPVY3HziI0vsXNtkqbI0LvoHh0xgzwWFAL+zlozV5sjwovSjHwuQxLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYiMQVC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCAE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYiMQVC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38F8A1F0092B;
	Tue,  8 Dec 2026 17:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751463;
	bh=OnOJDnYiUAJo4MJhkzEa2eGDKtvYEZLcFBAeBSS/Er4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eYiMQVC6xmRpQX6dnyZ2kPKeNG/uCWt8s5brZa+xikM2E7PEPONy+U57zBRfW8CUR
	 mr8XAL/AHhsiB/AnVORxhYDT0EiyyKYBgpzxOGok/bvYOna6TFsN3l9iJ+d0StVbxq
	 atPsXKcKauTI5pc6uIqvnivGFlBHKN5InKcaNtQHbg40buCscp/JNzctCCw/bDdKnv
	 68GJPp23GLk3ZDQGlXLoDDvfKbYqLoFTi9JQABcgJmMf/mljij5eZqiUx/hU7RTwMV
	 Jezgahg/vS9LYFn3U0Bs3t0l1i4Sp9nmdpsSnTwHWYZgDvQOZ/Tx2UzCFtZ4n6QcjQ
	 2hkGVhk2i1tVQ==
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
Subject: [PATCH 7.3.y] mm/huge_memory: use NOFS when allocating while splitting folios
Date: Tue,  8 Dec 2026 12:37:40 -0500
Message-ID: <20261208173723.3227875-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120716-cold-expel-e64c@gregkh>
References: <2026120716-cold-expel-e64c@gregkh>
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
[ sashal: Declared nofs_flags immediately before ret in __folio_split() to preserve the existing nr_shmem_dropped, ttu_flags, and end declarations. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index a5385be50128a..9484573a36ccd 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4280,11 +4280,20 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 	int nr_shmem_dropped = 0;
 	enum ttu_flags ttu_flags = 0;
 	pgoff_t end = 0;
+	unsigned int nofs_flags;
 	int ret;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_large(folio), folio);
 
+	/*
+	 * We might allocate memory while holding the folio lock. Direct
+	 * reclaim or compaction could try evicting the inode, isolating and
+	 * locking our folio, or wait for writeback on cgroup v1, to then
+	 * deadlock on folio locks.
+	 */
+	nofs_flags = memalloc_nofs_save();
+
 	if (folio != page_folio(split_at) || folio != page_folio(lock_at)) {
 		ret = -EINVAL;
 		goto out_no_memcg;
@@ -4458,6 +4467,7 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 	if (is_pmd_order(old_order))
 		count_vm_event(!ret ? THP_SPLIT_PAGE : THP_SPLIT_PAGE_FAILED);
 	count_mthp_stat(old_order, !ret ? MTHP_STAT_SPLIT : MTHP_STAT_SPLIT_FAILED);
+	memalloc_nofs_restore(nofs_flags);
 	return ret;
 }
 
-- 
2.53.0

