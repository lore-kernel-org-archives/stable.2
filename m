Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022517;
	b=LZTV0Qa+yefmmlYvHftBCb71St+QQjUi9mXMqGPptV6tE9lakzvWVlqGVieiXLoVFGJQ
	 Sjwoag0x2ADwiTY+RQt8H3GHAurDKS7RZOVZYPNV86i8YGdZXwItRJIudnIsjUQUqkzge
	 nLY1RdIMRANEpmPogNK1bV852A39oa6tZIsnNX1zjW0P4rJrEKaplcTy0EMKT22Cgjn58
	 tQ6RQS9gFf1fjM8kHBDU1OyLPAYvKs9e/y/BEJosh8lbm8fiU6U1ZjjtZ0GPvpLNoT4mT
	 f11Uz5wtBtL7pW1BCoj/XA0sGtqwXLlqEAudnVym3SVPsRO8a13cgop1F2hB1ldZwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gtaRDJ4iW7C+/DlPl+tZjDOZo3a+jV471gm49ZKJtJs=;
	b=DcGvdcRtBnrseEoWbUemN8PfAeT8S2BRUBAm9GRdG96Qm33lXLtY+K6IcU3NAN6vfqfw
	 iJqPDy/efROQBSnJt+ilkgbnpFZ0e4G4n7kjynh4lDhNBzLdmXEKnlRmcp9q4a0haFGR/
	 AtcRjALD4zixUVUsLI1azvyjFQVCViXVWbgOgSwe2S8NseJh8tScK92rnNl3QJ5N9oyyi
	 ptGlPLDCHVwTh58NSEGhKG0DvPB5O8OsZ+GaUj/iu8hnVipa1QycZm8hEki0nvBJIxvKC
	 s5HR/XC63mpGFDi4PHbkC0NWXnjS0MdMzbGy0wEB40pJCb0zDy7Nae88/+8/e/nnvCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VWg3kO6/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3109E606A6A0;
	Wed, 23 Dec 2026 10:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWg3kO6/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05B31F000E7;
	Wed, 23 Dec 2026 10:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022516;
	bh=gtaRDJ4iW7C+/DlPl+tZjDOZo3a+jV471gm49ZKJtJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VWg3kO6/lzGNBhicq5I//uDbiEP4o5VmephdkDmE2+VLCZjmEyE6ukto5qNNYtyHx
	 1gn03ZmE+nYgs9KZYdeVlel4AtZsPZM+JUVxXA2J15eNVuiP1m3068ZDYjZCqdFD2v
	 oyMCw+k36iRrhNPSZ1la34DfeWs+Z/059WoxVtsCV9afsrkTNciln/XDfP4dlfK5d7
	 6KN1e1YboeLGb6MJcrB4ODnJ8fqATO3gvAX9oUfyIRV/3/SD51b/89dfWMQB4yUmaV
	 0XS8MKACE8G+FpJobgi4X2hOrRS84Mbiz3KWdvyXiNKlLeOP3c2VnffoCw1XVMr6mA
	 s3hedDUlD8DcQ==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/6] f2fs: fix to avoid dirtying inode when precaching read extents
Date: Wed, 23 Dec 2026 18:41:38 +0800
Message-ID: <20261223104141.1472321-3-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223104141.1472321-1-chao@kernel.org>
References: <20261223104141.1472321-1-chao@kernel.org>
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
mnt_want_write(), such as F2FS_IOC_PRECACHE_EXTENTS, f2fs_fiemap(),
f2fs_file_mmap(), and swapon. Inside f2fs_map_blocks() under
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
dirty the inode. Introduce f2fs_precache_read_extent_cache_range() which
updates the in-memory extent tree without calling
f2fs_mark_inode_dirty_sync().

Fixes: c4020b2da4c9 ("f2fs: support F2FS_IOC_PRECACHE_EXTENTS")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/data.c         |  4 ++--
 fs/f2fs/extent_cache.c | 28 +++++++++++++++++++++-------
 fs/f2fs/f2fs.h         |  2 ++
 3 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c952c526aa04..948119f12b02 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -2362,7 +2362,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 		if (map->m_flags & F2FS_MAP_MAPPED) {
 			unsigned int ofs = start_pgofs - map->m_lblk;
 
-			f2fs_update_read_extent_cache_range(&dn,
+			f2fs_precache_read_extent_cache_range(&dn,
 				start_pgofs, map->m_pblk + ofs,
 				map->m_len - ofs);
 		}
@@ -2408,7 +2408,7 @@ int f2fs_map_blocks(struct inode *inode, struct f2fs_map_blocks *map, int flag)
 			unsigned int ofs = start_pgofs - map->m_lblk;
 
 			if (map->m_len > ofs)
-				f2fs_update_read_extent_cache_range(&dn,
+				f2fs_precache_read_extent_cache_range(&dn,
 					start_pgofs, map->m_pblk + ofs,
 					map->m_len - ofs);
 		}
diff --git a/fs/f2fs/extent_cache.c b/fs/f2fs/extent_cache.c
index 5a944428aca0..e77ce27992f8 100644
--- a/fs/f2fs/extent_cache.c
+++ b/fs/f2fs/extent_cache.c
@@ -661,7 +661,8 @@ static unsigned int __destroy_extent_node(struct inode *inode,
 }
 
 static void __update_extent_tree_range(struct inode *inode,
-			struct extent_info *tei, enum extent_type type)
+			struct extent_info *tei, enum extent_type type,
+			bool dirty_inode)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	struct extent_tree *et = F2FS_I(inode)->extent_tree[type];
@@ -829,7 +830,7 @@ static void __update_extent_tree_range(struct inode *inode,
 	if (is_inode_flag_set(inode, FI_NO_EXTENT))
 		__destroy_extent_node(inode, EX_READ);
 
-	if (updated)
+	if (updated && dirty_inode)
 		f2fs_mark_inode_dirty_sync(inode, true);
 }
 
@@ -970,7 +971,7 @@ static void __update_extent_cache(struct dnode_of_data *dn, enum extent_type typ
 		if (__get_new_block_age(dn->inode, &ei, dn->data_blkaddr))
 			return;
 	}
-	__update_extent_tree_range(dn->inode, &ei, type);
+	__update_extent_tree_range(dn->inode, &ei, type, true);
 }
 
 static unsigned int __shrink_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink,
@@ -1078,8 +1079,9 @@ void f2fs_update_read_extent_cache(struct dnode_of_data *dn)
 	return __update_extent_cache(dn, EX_READ);
 }
 
-void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
-				pgoff_t fofs, block_t blkaddr, unsigned int len)
+static void __update_read_extent_cache_range(struct dnode_of_data *dn,
+				pgoff_t fofs, block_t blkaddr, unsigned int len,
+				bool dirty_inode)
 {
 	struct extent_info ei = {
 		.fofs = fofs,
@@ -1090,7 +1092,19 @@ void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_READ))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_READ);
+	__update_extent_tree_range(dn->inode, &ei, EX_READ, dirty_inode);
+}
+
+void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
+				pgoff_t fofs, block_t blkaddr, unsigned int len)
+{
+	__update_read_extent_cache_range(dn, fofs, blkaddr, len, true);
+}
+
+void f2fs_precache_read_extent_cache_range(struct dnode_of_data *dn,
+				pgoff_t fofs, block_t blkaddr, unsigned int len)
+{
+	__update_read_extent_cache_range(dn, fofs, blkaddr, len, false);
 }
 
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
@@ -1128,7 +1142,7 @@ void f2fs_update_age_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_BLOCK_AGE))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE);
+	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE, true);
 }
 
 unsigned int f2fs_shrink_age_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index cdc603ff8c0a..93455b0415eb 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4922,6 +4922,8 @@ bool f2fs_lookup_read_extent_cache_block(struct inode *inode, pgoff_t index,
 void f2fs_update_read_extent_cache(struct dnode_of_data *dn);
 void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 			pgoff_t fofs, block_t blkaddr, unsigned int len);
+void f2fs_precache_read_extent_cache_range(struct dnode_of_data *dn,
+			pgoff_t fofs, block_t blkaddr, unsigned int len);
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi,
 			int nr_shrink);
 
-- 
2.49.0

