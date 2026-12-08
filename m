Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749723;
	b=xg4GtucdBnP2hj9c5qoL2ZGcUMEOfXxjEX6CEKAP+9lQW6G1Anh8MwG9Lpkf4WB+yLgs
	 V+RNwezQOUXfDuq8t3+HaFAbf3ROiwszJWFJbCzVDQqROXV3ANlTb2OLYIvMmgPc9x5Zy
	 RNxlkj9k9XPNK3tM/+3/IXppCpj0pJDRVnDEk0lKPczwFa8QGnBCq1IX8CYbnLrDKA6TS
	 9d5K4plaWpjV/I/Gn+nEptVZhMhnCbGvevSjgNDPSfvrEjxXIDrI7N0bHuunPHwFg5tKu
	 sCearseTLNa4HuFVThRMJYeC6Y3aRq+qKoYsSKhU1iPEMZR4F29clLJqsaRWM9dN7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=54m5pbeJyUq7EjfSA4tHS/8aEYhDisx4FhUcdz5JLSs=;
	b=zt3rOAdgi7W+3ZHMvpDT5oSHwpPbmZSYcjc55nXWF5WeKsfHY6cB7XocsaK8Aq0s+rGK
	 QqNS/T1WdhnEBhGMHY8h3Jfh8NO+5cS6MoJJFsCk7ktGXmYK2x42xTEPmMu5R9E8w3CbQ
	 shxe0k0QYQZEr4iOMWW3zuCQb4ZTbG2WBdpAOmm9BtXvem5Jhcj3BEz6gIc/gk+W1Lwoz
	 hnM5ScOy5wd62p5Uv8RHosGoEfI7MlA3DhOGPcedP4wi5q65W2jpZOVc3b9Mh8KCCprcx
	 jctSg6JnJ8X13qR4+yiNDhM82xA10DduPpCUcszbHeDQ+50I97CUf8K7hJX8KjhwHkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPJdDF+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CA5606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPJdDF+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73D281F0092B;
	Tue,  8 Dec 2026 17:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749723;
	bh=54m5pbeJyUq7EjfSA4tHS/8aEYhDisx4FhUcdz5JLSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VPJdDF+alE8qJ24AK+MnTJK1xUVLrfgtvHdxrtC67mFe6ft+yk+5a2yanvmrtzk4v
	 QETZOf4yZwoOfpj9DbdRYJaA+Ax7CriFryABACmxJ1NkrexN26dy6980MR1yxPd8i9
	 BkI3eV34+Z884F9elkTrAbSV7/8KBSOGUL/n0An3L07XjxWq2HhuGLcn2TO60IivJ6
	 rKNDKTYN//uIVLMIPBzaIJg6T6LAxqDAkUOiHQFGMZgUXLjkSc20DQ83ZWnPDYZ0R4
	 IQCIBHmPgGeNChEaciAnBL4XWqKeKYK/VYuMLhhu4JSThkztAaT6OVnT9avu4bTEnH
	 AXFE57wcb3QuA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Mason <mason@kernel.org>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Chris Down <chris@chrisdown.name>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mm/migrate: allocate destination folios before locking a batch
Date: Tue,  8 Dec 2026 12:08:41 -0500
Message-ID: <20261208170801.3015136-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120756-magazine-pavement-6a1b@gregkh>
References: <2026120756-magazine-pavement-6a1b@gregkh>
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

[ Upstream commit 51fdc28d34659c9a956ecdcc3554213d0ca34f99 ]

Allocating memory while holding folio locks is problematic, as we
would require a NOFS scope to avoid deadlocks.

Migration locks folios and can end up triggering direct reclaim or
compaction with __GFP_FS. For example, reclaim can evict an inode
through the dcache shrinker, and wait in truncate_inode_pages_final()
for a folio that we hold locked:

    migrate_pages_batch()
      migrate_folio_unmap(A)
        folio_trylock(A)
      migrate_folio_unmap(B)
        get_new_folio()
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

Allocating in a NOFS scope would be one option, but it would have rather
bad side effects, such as direct compaction not migrating file folios
and the OOM killer not being invoked.

So let's fix it by allocating all destination folios of a batch before
locking any source folio. Now, we no longer allocate destination folios
while holding folio locks, which also avoids holding these locks during
direct reclaim or compaction for these allocations: an improvement on
its own.

We keep the destination folio of a folio that we have to retry, instead
of freeing it and allocating a new one. If we would have to allocate
while already holding folio locks, which can happen when retrying a
failed split for longterm pinning, we leave the folio to the synchronous
fallback in migrate_pages_sync() instead, which migrates folios one by
one.

Note that nfs_migrate_folio() still writes back the folio while holding
its lock in MIGRATE_SYNC mode, which allocates memory. This must be
sorted out in NFS code independently.

This has medium urgency.

Fixes: 5dfab109d519 ("migrate_pages: batch _unmap and _move")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Link: https://patch.msgid.link/20261124-migrate_reclaim_deadlock-v2-2-03cc147e1e36@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Moved the existing last-reference check and its success accounting from migrate_folio_unmap() into the batch preparation loop. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/migrate.c | 146 +++++++++++++++++++++++++++++++++------------------
 1 file changed, 94 insertions(+), 52 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 5a2f07def93ba..0e7fe84ad313d 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1195,12 +1195,9 @@ static void migrate_folio_done(struct folio *src,
 }
 
 /* Obtain the lock on page, remove all ptes. */
-static int migrate_folio_unmap(new_folio_t get_new_folio,
-		free_folio_t put_new_folio, unsigned long private,
-		struct folio *src, struct folio **dstp, enum migrate_mode mode,
-		enum migrate_reason reason, struct list_head *ret)
+static int migrate_folio_unmap(struct folio *src, struct folio *dst,
+		enum migrate_mode mode, struct list_head *ret)
 {
-	struct folio *dst;
 	int rc = -EAGAIN;
 	int old_page_state = 0;
 	struct anon_vma *anon_vma = NULL;
@@ -1208,23 +1205,6 @@ static int migrate_folio_unmap(new_folio_t get_new_folio,
 	bool locked = false;
 	bool dst_locked = false;
 
-	if (folio_ref_count(src) == 1) {
-		/* Folio was freed from under us. So we are done. */
-		folio_clear_active(src);
-		folio_clear_unevictable(src);
-		/* free_pages_prepare() will clear PG_isolated. */
-		list_del(&src->lru);
-		migrate_folio_done(src, reason);
-		return MIGRATEPAGE_SUCCESS;
-	}
-
-	dst = get_new_folio(src, private);
-	if (!dst)
-		return -ENOMEM;
-	*dstp = dst;
-
-	dst->private = NULL;
-
 	if (!folio_trylock(src)) {
 		if (mode == MIGRATE_ASYNC)
 			goto out;
@@ -1350,7 +1330,8 @@ static int migrate_folio_unmap(new_folio_t get_new_folio,
 
 	migrate_folio_undo_src(src, old_page_state & PAGE_WAS_MAPPED,
 			       anon_vma, locked, ret);
-	migrate_folio_undo_dst(dst, dst_locked, put_new_folio, private);
+	if (dst_locked)
+		folio_unlock(dst);
 
 	return rc;
 }
@@ -1743,8 +1724,10 @@ static int migrate_pages_batch(struct list_head *from,
 	int pass = 0;
 	bool is_thp = false;
 	bool is_large = false;
-	struct folio *folio, *folio2, *dst = NULL, *dst2;
+	struct folio *folio, *folio2, *dst, *dst2;
 	int rc, rc_saved = 0, nr_pages;
+	LIST_HEAD(pending_folios);
+	LIST_HEAD(new_folios);
 	LIST_HEAD(unmap_folios);
 	LIST_HEAD(dst_folios);
 	bool nosplit = (reason == MR_NUMA_MISPLACED);
@@ -1757,6 +1740,12 @@ static int migrate_pages_batch(struct list_head *from,
 		thp_retry = 0;
 		nr_retry_pages = 0;
 
+		/*
+		 * Prepare the source folios, and allocate the destination
+		 * folios before locking any source folio. We must be careful
+		 * when allocating memory while holding folio locks, so just
+		 * avoid it.
+		 */
 		list_for_each_entry_safe(folio, folio2, from, lru) {
 			is_large = folio_test_large(folio);
 			is_thp = is_large && folio_test_pmd_mappable(folio);
@@ -1822,23 +1811,36 @@ static int migrate_pages_batch(struct list_head *from,
 				continue;
 			}
 
-			rc = migrate_folio_unmap(get_new_folio, put_new_folio,
-					private, folio, &dst, mode, reason,
-					ret_folios);
+			if (folio_ref_count(folio) == 1) {
+				/* Folio was freed from under us. So we are done. */
+				folio_clear_active(folio);
+				folio_clear_unevictable(folio);
+				/* free_pages_prepare() will clear PG_isolated. */
+				list_del(&folio->lru);
+				migrate_folio_done(folio, reason);
+				stats->nr_succeeded += nr_pages;
+				stats->nr_thp_succeeded += is_thp;
+				continue;
+			}
+
 			/*
-			 * The rules are:
-			 *	Success: folio will be freed
-			 *	Unmap: folio will be put on unmap_folios list,
-			 *	       dst folio put on dst_folios list
-			 *	-EAGAIN: stay on the from list
-			 *	-ENOMEM: stay on the from list
-			 *	Other errno: put on ret_folios list
+			 * Don't allocate while holding folio locks, but leave
+			 * the folio to the one-by-one fallback in
+			 * migrate_pages_sync().
 			 */
-			switch(rc) {
-			case -ENOMEM:
+			if (!list_empty(&unmap_folios)) {
+				retry++;
+				thp_retry += is_thp;
+				nr_retry_pages += nr_pages;
+				continue;
+			}
+
+			dst = get_new_folio(folio, private);
+			if (!dst) {
 				/*
 				 * When memory is low, don't bother to try to migrate
-				 * other folios, move unmapped folios, then exit.
+				 * other folios, migrate the folios that we have
+				 * destination folios for, then exit.
 				 */
 				nr_failed++;
 				stats->nr_thp_failed += is_thp;
@@ -1849,7 +1851,7 @@ static int migrate_pages_batch(struct list_head *from,
 					if (!ret) {
 						stats->nr_thp_split += is_thp;
 						stats->nr_split++;
-						break;
+						continue;
 					} else if (reason == MR_LONGTERM_PIN &&
 						   ret == -EAGAIN) {
 						/*
@@ -1862,30 +1864,50 @@ static int migrate_pages_batch(struct list_head *from,
 						/* Undo duplicated failure counting. */
 						nr_failed--;
 						stats->nr_thp_failed -= is_thp;
-						break;
+						continue;
 					}
 				}
 
-				stats->nr_failed_pages += nr_pages + nr_retry_pages;
-				/* nr_failed isn't updated for not used */
-				stats->nr_thp_failed += thp_retry;
-				rc_saved = rc;
-				if (list_empty(&unmap_folios))
-					goto out;
-				else
-					goto move;
+				stats->nr_failed_pages += nr_pages;
+				rc_saved = -ENOMEM;
+				break;
+			}
+			/* Remember the source folio until we unmap it. */
+			dst->private = folio;
+			list_move_tail(&folio->lru, &pending_folios);
+			list_add_tail(&dst->lru, &new_folios);
+		}
+
+		/*
+		 * Lock and unmap the source folios. Each destination folio
+		 * remembers its source folio in ->private, so walk the
+		 * destination folios.
+		 */
+		list_for_each_entry_safe(dst, dst2, &new_folios, lru) {
+			folio = dst->private;
+			is_thp = folio_test_large(folio) && folio_test_pmd_mappable(folio);
+			nr_pages = folio_nr_pages(folio);
+
+			cond_resched_tasks_rcu_qs();
+
+			rc = migrate_folio_unmap(folio, dst, mode, ret_folios);
+			/*
+			 * The rules are:
+			 *	Unmap: folio will be put on unmap_folios list,
+			 *	       dst folio put on dst_folios list
+			 *	-EAGAIN: stay on the pending_folios list,
+			 *		 keep dst
+			 *	Other errno: put on ret_folios list, free dst
+			 */
+			switch (rc) {
 			case -EAGAIN:
 				retry++;
 				thp_retry += is_thp;
 				nr_retry_pages += nr_pages;
 				break;
-			case MIGRATEPAGE_SUCCESS:
-				stats->nr_succeeded += nr_pages;
-				stats->nr_thp_succeeded += is_thp;
-				break;
 			case MIGRATEPAGE_UNMAP:
 				list_move_tail(&folio->lru, &unmap_folios);
-				list_add_tail(&dst->lru, &dst_folios);
+				list_move_tail(&dst->lru, &dst_folios);
 				break;
 			default:
 				/*
@@ -1894,12 +1916,25 @@ static int migrate_pages_batch(struct list_head *from,
 				 * removed from migration folio list and not
 				 * retried in the next outer loop.
 				 */
+				list_del(&dst->lru);
+				dst->private = NULL;
+				migrate_folio_undo_dst(dst, false, put_new_folio, private);
 				nr_failed++;
 				stats->nr_thp_failed += is_thp;
 				stats->nr_failed_pages += nr_pages;
 				break;
 			}
 		}
+
+		if (rc_saved) {
+			stats->nr_failed_pages += nr_retry_pages;
+			/* We return rc_saved, so don't update nr_failed. */
+			stats->nr_thp_failed += thp_retry;
+			rc = rc_saved;
+			if (list_empty(&unmap_folios))
+				goto out;
+			goto move;
+		}
 	}
 	nr_failed += retry;
 	stats->nr_thp_failed += thp_retry;
@@ -1973,6 +2008,13 @@ static int migrate_pages_batch(struct list_head *from,
 		dst2 = list_next_entry(dst, lru);
 	}
 
+	list_for_each_entry_safe(dst, dst2, &new_folios, lru) {
+		list_del(&dst->lru);
+		dst->private = NULL;
+		migrate_folio_undo_dst(dst, false, put_new_folio, private);
+	}
+	list_splice(&pending_folios, from);
+
 	return rc;
 }
 
-- 
2.53.0

