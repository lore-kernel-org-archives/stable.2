Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511501;
	b=OZDHXpuN9K5DzFBifNzMSqPCfA5HYJo47shRFn2ldCRiyhjK9q37JIjq2dHPspYZa4B/
	 fHQF5Nrzs1Ow7ZUT8ZkENAWZuSK8w+lB0oJcxrakjfYr91Lc6opDZO4eP3rG+3Y5Cvpa7
	 ue/C6flTjvWH4fBz54absl4A1nPba7qeYVcg9J6KJLM4CbKHY8WmmA07FYhtM7/G6HpSz
	 TTn9sTNi4mxUc476TNooiC7OCEHKFXXrY37euKh9ozNQ1auC188X0SzHCt6CIBwI1UimO
	 F1EBmg3FESwXLZ9AzovYSP4qy+HxEKEVzlHF/vKxJpxTYIBvduqZGf49C1TR5Zk+isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rQzSjvFSbQPYa+rLNjZTaIwNrvnSPzm1UMURJpNnpWM=;
	b=n8ToUWFNbc/Sc2yredVqo2h6qJtv+Pt1TQ9ZV1fcSIUg6l3ByoCfwM3Og+rmu0EFPYZi
	 6M3YZZNP7ByNovLR9zdVAuD9Dfj8kAthpWk34HgI1xeoRLAcJCNO65rwmChxwNRvFQPLc
	 KXQ+WmKQAw2wHG3aWjibzTnLTN1YbK7gBbY52nDpOOkhj7Mw9x8EN8WcqRyD3aG71oVew
	 cgFm0tbXsdMXbnkfeajR9xd0PQTR5npaUO9HOmsIat9l0AOhvq8qdW66EFfqF9JcVyDXo
	 dqkemJ808JrZZo01L4enRH/+WNK2vmDnx2VpB7JhetReVt9us36lUe54CLLcp3FtfXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkVwr+dG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE3B606A691;
	Tue, 29 Dec 2026 02:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkVwr+dG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9941F000DC;
	Tue, 29 Dec 2026 02:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511500;
	bh=rQzSjvFSbQPYa+rLNjZTaIwNrvnSPzm1UMURJpNnpWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EkVwr+dGVvg3obPVIVYFkQzcNFctYJtgwGPFvwVZWSLe3LC0hswLjfqvCIL54hVso
	 xlhaeC29uCY0ub8tmsNRCI+iHZwqJCd1iDuP5LZW7/+/fKiFf/dVjHxoi9Ls5MqFSp
	 mNL4ulXDZCJeyxT/oSyKOSTS3AESitFOxs3o7fso0PexOferwD+4jD2rpzzgTPn1Z6
	 ipRk4kRkWEbyJO3F79dZdiB13i5Y7Gw+kPEVagKpGcEcDqigOmYCRWzK3mpCVHtiUB
	 wJKFubKih2r81AaeKId8D1jbnmTNbs+yx9mTMwkil4Yde2RNT6EBeTFPQz4FnxEjA1
	 7SM/tig+8zZaQ==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/6] f2fs: fix to avoid dirtying inode when precaching read extents
Date: Tue, 29 Dec 2026 02:31:34 +0000
Message-ID: <20261229023131.2696015-9-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229023131.2696015-7-chao@kernel.org>
References: <20261229023131.2696015-7-chao@kernel.org>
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

From: Chao Yu <chao@kernel.org>

f2fs_precache_extents() is called from non-write paths that do not hold
mnt_want_write(): F2FS_IOC_PRECACHE_EXTENTS, f2fs_fiemap() with
FIEMAP_FLAG_CACHE, and f2fs_file_fadvise() with POSIX_FADV_WILLNEED.
Inside f2fs_map_blocks() under
F2FS_GET_BLOCK_PRECACHE, f2fs_update_read_extent_cache_range() updates the
read extent tree and calls f2fs_mark_inode_dirty_sync() whenever the
largest extent changes.

Because these callers do not hold mnt_want_write(), they are not blocked by
sb_prepare_remount_readonly() (s_readonly_remount) during RW -> RO remount:

  Thread A (remount RO)            Thread B (precache on O_RDONLY fd)
  ---------------------            ----------------------------------
  reconfigure_super()
   sb_prepare_remount_readonly()
    // s_readonly_remount = 1
    // SB_RDONLY is NOT set yet
   __f2fs_remount()
    sync_inodes_sb(sb)
    f2fs_sync_fs(sb, 1)
     // writes CP w/ CP_UMOUNT_FLAG
                                   f2fs_ioc_precache_extents()
                                    f2fs_precache_extents()
                                     f2fs_map_blocks(PRECACHE)
                                      f2fs_update_read_extent_cache_range()
                                       __update_extent_tree_range()
                                        // et->largest_updated == true
                                        f2fs_mark_inode_dirty_sync()
                                         // f2fs_readonly(sb) is false
                                         f2fs_inode_dirtied()
   __f2fs_remount() returns 0
   WRITE_ONCE(sb->s_flags, ...|RO)

Without this patch, FI_DIRTY_INODE is left set on a read-only superblock
after remount completes. When the filesystem is later unmounted
(sync_filesystem() is skipped because sb_rdonly(sb) is true) or the inode
is evicted under memory pressure (kswapd / drop_caches),
f2fs_post_evict_inode() hits f2fs_bug_on(sbi, FI_DIRTY_INODE):
- with CONFIG_F2FS_CHECK_FS=y, this triggers a kernel BUG/panic:

  ------------[ cut here ]------------
  kernel BUG at fs/f2fs/inode.c:1010!
  Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
  CPU: 1 UID: 0 PID: 335 Comm: precache_extent Not tainted 7.4.0-rc1+ #46
  RIP: 0010:f2fs_evict_inode+0x14bf/0x1f20
  Call Trace:
   <TASK>
   evict+0x354/0x900
   dispose_list+0xeb/0x1d0
   evict_inodes+0x397/0x600
   generic_shutdown_super+0xc2/0x330
   kill_block_super+0x43/0x130
   kill_f2fs_super+0x2a4/0x450
   </TASK>

- with CONFIG_F2FS_CHECK_FS=n, this triggers WARN_ON(1) and falsely marks
  a healthy filesystem with SBI_NEED_FSCK.

Precaching read extents is a pure in-memory optimization and should not
dirty the inode. However, just skipping f2fs_mark_inode_dirty_sync() is not
enough: once et->largest becomes different from i_ext on disk, GC can
migrate blocks of i_ext w/o dirtying the inode, then, after the inode is
reloaded, the stale i_ext makes the file inaccessible, or returns data of
another file if the old blocks have been reused.

The same issue exists already if extents are precached on a read-only
mount, as f2fs_mark_inode_dirty_sync() does nothing there, and then the
filesystem is remounted as read-write.

So, for precache, don't clear et->largest_updated, then the next update of
the extent tree, which happens before the old blocks can be reused, will
dirty the inode. Also, don't give up extent cache during precache, since
later updates will be skipped once FI_NO_EXTENT is set.

Fixes: c4020b2da4c9 ("f2fs: support F2FS_IOC_PRECACHE_EXTENTS")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- fix data corruption caused by stale largest extent in v1: leave
  largest_updated to the next update to dirty the inode.

 fs/f2fs/data.c         |  4 ++--
 fs/f2fs/extent_cache.c | 20 ++++++++++++--------
 fs/f2fs/f2fs.h         |  3 ++-
 fs/f2fs/file.c         |  4 ++--
 4 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c952c526aa04..97df86e78606 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -2364,7 +2364,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 
 			f2fs_update_read_extent_cache_range(&dn,
 				start_pgofs, map->m_pblk + ofs,
-				map->m_len - ofs);
+				map->m_len - ofs, true);
 		}
 	}
 
@@ -2410,7 +2410,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 			if (map->m_len > ofs)
 				f2fs_update_read_extent_cache_range(&dn,
 					start_pgofs, map->m_pblk + ofs,
-					map->m_len - ofs);
+					map->m_len - ofs, true);
 		}
 		if (map->m_next_extent)
 			*map->m_next_extent = is_hole ? pgofs + 1 : pgofs;
diff --git a/fs/f2fs/extent_cache.c b/fs/f2fs/extent_cache.c
index 5a944428aca0..e021665ca4d1 100644
--- a/fs/f2fs/extent_cache.c
+++ b/fs/f2fs/extent_cache.c
@@ -661,7 +661,8 @@ static unsigned int __destroy_extent_node(struct inode *inode,
 }
 
 static void __update_extent_tree_range(struct inode *inode,
-			struct extent_info *tei, enum extent_type type)
+			struct extent_info *tei, enum extent_type type,
+			bool precache)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	struct extent_tree *et = F2FS_I(inode)->extent_tree[type];
@@ -800,7 +801,7 @@ static void __update_extent_tree_range(struct inode *inode,
 					insert_p, insert_parent, leftmost);
 
 		/* give up extent_cache, if split and small updates happen */
-		if (dei.len >= 1 &&
+		if (!precache && dei.len >= 1 &&
 				prev.len < F2FS_MIN_EXTENT_LEN &&
 				et->largest.len < F2FS_MIN_EXTENT_LEN) {
 			et->largest.len = 0;
@@ -809,7 +810,8 @@ static void __update_extent_tree_range(struct inode *inode,
 		}
 	}
 
-	if (et->largest_updated) {
+	/* for precache, leave largest_updated to next update to dirty inode */
+	if (et->largest_updated && !precache) {
 		et->largest_updated = false;
 		updated = true;
 	}
@@ -970,7 +972,7 @@ static void __update_extent_cache(struct dnode_of_data *dn, enum extent_type typ
 		if (__get_new_block_age(dn->inode, &ei, dn->data_blkaddr))
 			return;
 	}
-	__update_extent_tree_range(dn->inode, &ei, type);
+	__update_extent_tree_range(dn->inode, &ei, type, false);
 }
 
 static unsigned int __shrink_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink,
@@ -1079,7 +1081,8 @@ void f2fs_update_read_extent_cache(struct dnode_of_data *dn)
 }
 
 void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
-				pgoff_t fofs, block_t blkaddr, unsigned int len)
+				pgoff_t fofs, block_t blkaddr, unsigned int len,
+				bool precache)
 {
 	struct extent_info ei = {
 		.fofs = fofs,
@@ -1090,7 +1093,7 @@ void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_READ))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_READ);
+	__update_extent_tree_range(dn->inode, &ei, EX_READ, precache);
 }
 
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
@@ -1128,7 +1131,7 @@ void f2fs_update_age_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_BLOCK_AGE))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE);
+	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE, false);
 }
 
 unsigned int f2fs_shrink_age_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
@@ -1156,8 +1159,9 @@ static void __drop_extent_tree(struct inode *inode, enum extent_type type)
 	write_lock(&et->lock);
 	if (type == EX_READ) {
 		set_inode_flag(inode, FI_NO_EXTENT);
-		if (et->largest.len) {
+		if (et->largest.len || et->largest_updated) {
 			et->largest.len = 0;
+			et->largest_updated = false;
 			updated = true;
 		}
 	}
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index cdc603ff8c0a..b662144ed4fd 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4921,7 +4921,8 @@ bool f2fs_lookup_read_extent_cache_block(struct inode *inode, pgoff_t index,
 			block_t *blkaddr);
 void f2fs_update_read_extent_cache(struct dnode_of_data *dn);
 void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
-			pgoff_t fofs, block_t blkaddr, unsigned int len);
+			pgoff_t fofs, block_t blkaddr, unsigned int len,
+				bool precache);
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi,
 			int nr_shrink);
 
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..770ffceb532e 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -887,7 +887,7 @@ void f2fs_truncate_data_blocks_range(struct dnode_of_data *dn, int count)
 		 */
 		fofs = f2fs_start_bidx_of_node(ofs_of_node(sbi, dn->node_entry),
 							dn->inode) + ofs;
-		f2fs_update_read_extent_cache_range(dn, fofs, 0, len);
+		f2fs_update_read_extent_cache_range(dn, fofs, 0, len, false);
 		f2fs_update_age_extent_cache_range(dn, fofs, len);
 		dec_valid_block_count(sbi, dn->inode, nr_free);
 	}
@@ -1967,7 +1967,7 @@ static int f2fs_do_zero_range(struct dnode_of_data *dn, pgoff_t start,
 
 	if (index > start) {
 		f2fs_update_read_extent_cache_range(dn, start, 0,
-							index - start);
+							index - start, false);
 		f2fs_update_age_extent_cache_range(dn, start, index - start);
 	}
 
-- 
2.49.0

