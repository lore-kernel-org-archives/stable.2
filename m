Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751625;
	b=BHynNRLtO3SOJ0fslUXU2usz3bCmNF3mmGbAgSR5XRp0n1KDovMk7VtAJ5BJl23HOnkc
	 QkJLwKJ566o2N3PIDIq6VnKOEUbhiAlP4n6/+kru8bWW/QTCFTnIVrsfeqKxVCPgCBXKY
	 XuXUgPHl8INLNQ3esH7eD1pK5tbZ/23OBvKEQruhU2Ts05O5KLFzHHcgrfGWkuI0xUqJp
	 okpPH8jCFop4CHqK9fgT32Znstq3tmNG6/bP8MC7tuy80DJ/NIiZKJtkwxoJBBxDweFwY
	 yecOVGX3gDBRFFTQ+8tmfMBrTtRv6a8KB9t7qk5VHSs6l4tOBE/GtDyYGxxw/zoaqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bjoc0yChdaOYAUoZUf9RAnlFsx7c+WSeKJtBtIA/EYk=;
	b=Sv1XIV3AmWAQPfRCzxbyjEhWzqmstH17k1AXFnfmuVUokeNLzWjYsOFLrx+fTS+m/X4Y
	 JtSsyFyuEsg/s83BWJ/KlffNQpn+QaQbaojeCAWamMzN7Qi9HLZCJGNEU2Nc4e8Q73+sM
	 00i/TI2jSVHQ+z7rsAh3AiKfcgKdO8DNLoAWrti7AKIkWbqAf9pFQaePTeD40gdskwgdn
	 C1OY3RcnDs3QtFjwhqSCj1XZMlsOj0nbd/oC9g0Dx952t1sfSP6LuT+ZYufjr3fVcPnTm
	 P0psNT66f3xbC5rVIz1Ud3PzS8RlvNIYJKc1XSjP+Uqb2YPXmVy7c/9MG53bOhebzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WubPrVlR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B43606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WubPrVlR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253CA1F0092B;
	Tue,  8 Dec 2026 17:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751625;
	bh=bjoc0yChdaOYAUoZUf9RAnlFsx7c+WSeKJtBtIA/EYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WubPrVlRLkyx/cbrZXkvoU6QR0Q34bnQwaNk2ezaQBTrKy81OAed2TdsrmgY0rhUg
	 EfHjw2cmxuGDQwi6Q5JsLzS2oQpphopBddhBijyDX1z287lqvKoT3rF/Nno+UXGGPU
	 01Zea+8/mgobD3ubpvySwPKQiVJ7OqIaaHAhJhf2weYZ8QfOkvgxMgv+GUaL/o2Qeu
	 uPWExCqgwyKLXHFHfodkw4FRKsmC74cg7NYR/0uL3eoQlanTwBj/0hAJgCFLqdawoB
	 rSkpE1Qnz2RvrqQOR3+jkToc1azvEftbB0MRD4fGoug95pYj8DJMnUdz9ICPDDL2rT
	 MXPd+s4SZSlCw==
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
Subject: [PATCH 6.18.y] mm/huge_memory: use NOFS when allocating while splitting folios
Date: Tue,  8 Dec 2026 12:40:22 -0500
Message-ID: <20261208173958.3234956-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120717-angrily-possibly-ab62@gregkh>
References: <2026120717-angrily-possibly-ab62@gregkh>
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
[ sashal: Adjusted context in __folio_split() to match the out_no_memcg error path and the direct comparison with HPAGE_PMD_ORDER. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 28c65d5309f35..0b236f6441e64 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3855,11 +3855,20 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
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
@@ -4160,6 +4169,7 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 	if (old_order == HPAGE_PMD_ORDER)
 		count_vm_event(!ret ? THP_SPLIT_PAGE : THP_SPLIT_PAGE_FAILED);
 	count_mthp_stat(old_order, !ret ? MTHP_STAT_SPLIT : MTHP_STAT_SPLIT_FAILED);
+	memalloc_nofs_restore(nofs_flags);
 	return ret;
 }
 
-- 
2.53.0

