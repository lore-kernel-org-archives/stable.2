Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649804;
	b=z+Yy6ViDunaJNaHdT0YSIh7bxqWwVNDfc7uwxTR+rGxR4+0WTWDsDCPXNaRqT3bqtK50
	 32D2NGt6UOXHw0zU9I0+cKjKX4L1hup5zyomHEPIUcoErbxpCJrhNKa70hp09yU2UzbsN
	 5m48lLfPAxkaXzLIZLg/MNL+7yEg0Qm99e7U/6Yh8O6omgCTJzyb91MKm/qN8zzIRpCX2
	 H6mGJjVfrObaXNjgoK6kfN/FhuP/lHT4ztJ+MwuslNTBnp+fk4w3IJUbWz/fvxZZfysBU
	 HhS8IWWWs2wWjN0R5WLJAObFOup3hpY7MkF9kfbA+GayPqQXnUhPcYDKjmRX8H2Fb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649804;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q0M+dYzNiZD7ODlmND3S7shvKnMpT2oXpBewlpcru6U=;
	b=YUE5ndggPr1IIMcP4JDxWcshVikgmaaekhUFp40PkLQoJvjG5QPcUW1ITUsUx2vcqyDF
	 Ip94DZLrHrmTqZeNC0SeD36GysQdyW1rzSVubEwzEzMMZnZNK3RcpUCxhghXA3lz+tLlZ
	 Hfyjf8mOQn+SB24ZiOvu7tCBP93VXJJb3WZG4RgAYtqciFo4zg3KTocTrUGtKZYyuYVfD
	 elWSGdoYNkpI9ecs+OfG3dyXpxf4nsu+HhaTSbPBrBBW90XRKuYKa5zx4Mt0UFNoPsKSO
	 cBFjjSdjGXzGb1rXW66bk1iqRKRzMRnQhvYC7SDBwYzdIx/wX1SAkzLdILvvzOVASvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g+kDPX9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEA1606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g+kDPX9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD4841F0093B;
	Mon,  7 Dec 2026 13:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649804;
	bh=q0M+dYzNiZD7ODlmND3S7shvKnMpT2oXpBewlpcru6U=;
	h=Subject:To:Cc:From:Date;
	b=g+kDPX9gbJLOeop3ovVGQ9DWxyf/J9FYmkYo8f63eOwfq+Ly6IJsZyzDcb8Pu6qFQ
	 RdA2z1a3Eryct1mt1CUXc9Jg+JLpp5FxIiNkWZKGDBVY0NbJ2j/ioXDSuXzWckqmCy
	 qKy23KGAWs/f89jOtcBXsQMS68frN8c7NkNN5ZzU=
Subject: FAILED: patch "[PATCH] mm/huge_memory: use NOFS when allocating while splitting" failed to apply to 6.18-stable tree
To: david@kernel.org,azpijr@gmail.com,baohua@kernel.org,baolin.wang@linux.alibaba.com,chris@chrisdown.name,gourry@gourry.net,ljs@kernel.org,mason@kernel.org,ziy@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:23:17 +0900
Message-ID: <2026120717-angrily-possibly-ab62@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x b4f63023d7cc2cd824f982a6f76ceb462b51fed7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120717-angrily-possibly-ab62@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b4f63023d7cc2cd824f982a6f76ceb462b51fed7 Mon Sep 17 00:00:00 2001
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 24 Nov 2026 08:56:43 +0100
Subject: [PATCH] mm/huge_memory: use NOFS when allocating while splitting
 folios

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

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index a6da3d9bb9a1..d065b26a94df 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4425,11 +4425,20 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 	const bool is_swapcache = folio_test_swapcache(folio);
 	int old_order = folio_order(folio);
 	struct folio *new_folio, *next;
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
 		goto out;
@@ -4478,6 +4487,7 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 	if (is_pmd_order(old_order))
 		count_vm_event(!ret ? THP_SPLIT_PAGE : THP_SPLIT_PAGE_FAILED);
 	count_mthp_stat(old_order, !ret ? MTHP_STAT_SPLIT : MTHP_STAT_SPLIT_FAILED);
+	memalloc_nofs_restore(nofs_flags);
 	return ret;
 }
 

