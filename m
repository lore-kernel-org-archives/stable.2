Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347420;
	b=NoCITABvK/cpboU3jWgIP+rWiqVdODRub1nf2HsUr6WGLIRtpp0dyE1upNCxA41aavp1
	 l7Tw230eeWya9PtTO0PPDJFq35n1yzeV2ASdahqXyj5kLZq5qzSJcb9fDwHSvXLnegsl6
	 zywS+LW4qVRA+Z0TGDNpH2oXZ70f0gQLZoQBGvbKpEDZpcZqC8ZMhgqMeUNOfuvlBL1lk
	 hK9oxnW4ttRydydI2ipmAjPsMWtno/KqwFzmzZNwxvT+EU/lumE5jbAlaR/I10NLIFnTP
	 CDFriloC6zFO+nuA10FtCpdc9wIFKmNdEKw+/QiswSHeO00IkJcdnz2mOk0j7SoePpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Bu1rf3u/+Ll40J6Ai5CWCbnH+qPxC+ncTlIOTohI9wg=;
	b=pT5TtfbOBy4PcjK/lKVAaovXYfvbcSUDIj6SUtBmZKWAdvRPXYs13NQ/dU3M9vcygxpQ
	 o8JIwSJ+a6eVOphS3/dpyXsvFn1uDtKR51o0zXx7coSp4oh2HnnQa7G8n5lXuIu/r+tv8
	 VSMx2mpDTWMCVKGaImME6/lLPp0PPKVWB1kyZVn55QhLLyj6va53UDYAay89h3QtB0JGt
	 zThZyGyqQ85xZY0XQ3XdELD8TNRU0uHD8G23yUjtARnfri+OF0B0ZWBNg7UZjxjAb/EBq
	 gDukUrKkRXiSl+ylptiAignaS8r0+lwG5IV8jl4cOSxijNnTcK2J+XfXU8EkUakwd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1AZwr3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A2D606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1AZwr3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168461F00936;
	Tue, 15 Dec 2026 15:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347419;
	bh=Bu1rf3u/+Ll40J6Ai5CWCbnH+qPxC+ncTlIOTohI9wg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I1AZwr3EMiAA6Ec6pLJ+CQQRge9XZZdwlQ+7HzVfGCnIW0etdv82v5bVU19j0AADu
	 yF3mgLaTa6DNXJEarju83fQCZl5XH9bVKvEKUffrufPHbawCijqDk81eSwO+EyFJWZ
	 8YIQVTJ7zsh/vDfNcA1I2a5kN6cxI1dJpKGnBDxLR1XELFIUYFpkijesEZOIu2dkmV
	 UayAT7eKoknmOuNu1d6xK0uXRsdO+cQi+5196WmNc3USyLcwPb/WHKWuwr8EwRISEB
	 MgQsMcQkna4BtDo39NNTsbn/M0KcKtMC6A0os8GBBbEQwxLUZSRQsRUdLraFxuwWAZ
	 7yTQih3BrUH0A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Daejun Park <daejun7.park@samsung.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ext4: track zeroed out blocks of unwritten extents for fast commit
Date: Tue, 15 Dec 2026 10:10:18 -0500
Message-ID: <20261215150247.3239873-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121516-vanilla-amendable-ba53@gregkh>
References: <2026121516-vanilla-amendable-ba53@gregkh>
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

From: Daejun Park <daejun7.park@samsung.com>

[ Upstream commit cd169c27f0ab7fb274c2ebedf23b0e56d66e4fa0 ]

When ext4_ext_convert_to_initialized() converts part of an unwritten
extent, it may zero out the blocks before and after that range (a side
only if it fits together with the range in s_extent_max_zeroout_kb,
32 KiB by default, and the extent ends within i_disksize or the write)
and convert them to written together with it, instead of splitting them
off. ext4_split_extent() zeroes out the rest of the extent and converts
all of it when a split fails with -ENOSPC, -EDQUOT or -ENOMEM. In both
cases ext4_map_blocks() reports only the mapped range to fast commit, so
the other converted blocks are not tracked.

A later write to one of those blocks overwrites a written block in
place. That changes no mapping and is not tracked either, so the next
fsync is a fast commit that logs the inode but no range for the block.
After a crash, replay starts from the last full commit, where the block
is still part of an unwritten extent, and the fsynced data reads back
as zeroes. Fast commit tracks one [min, max] range per inode, so this
shows only when no other block beyond the zeroed ones was tracked in
the same commit, which makes it easy to miss.

The first conversion runs when writes allocate through ext4_map_blocks()
with EXT4_GET_BLOCKS_CREATE, for example with -o nodelalloc,
-o dioread_lock or DAX. On a 4 KiB block file system made with
-O fast_commit and mounted with -o nodelalloc,commit=60:

  fallocate -l 32k f; sync      # blocks 0-7 unwritten
  write block 0; fsync f        # zeroes out 1-7, tracks only 0
  write block 2; fsync f        # in place, nothing tracked
  crash (kill the VM), mount    # fast commit replay
  block 2 reads back as zeroes

Track the range in ext4_issue_zeroout(), where the zeroes are written,
once the zeroout has succeeded. It takes the handle for that, and so
does ext4_ext_zeroout(). The EXT4_GET_BLOCKS_CONVERT_UNWRITTEN zeroout
in ext4_split_extent_zeroout() and the EXT4_GET_BLOCKS_ZERO one in
ext4_map_create_blocks() zero out the mapped range, which
ext4_map_blocks() tracks anyway.
ext4_alloc_file_blocks() zeroes out without a handle and passes NULL:
ext4_convert_unwritten_extents() right after it tracks the blocks it
converts through ext4_map_blocks(), and blocks that were already
written keep their mapping. The callers with a handle hold i_data_sem,
as fast commit tracking already does when ext4_ext_dirty() changes an
extent kept in the inode (through ext4_mark_inode_dirty()).

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Cc: stable@vger.kernel.org
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261008-ext4-fc-zeroout-v2-2-55cab1e24fa3@samsung.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
[ sashal: Adapted zeroout range tracking to the existing block-based fscrypt_zeroout_range() API. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/ext4.h    |  5 +++--
 fs/ext4/extents.c | 27 +++++++++++++++++----------
 fs/ext4/inode.c   | 22 +++++++++++++++-------
 3 files changed, 35 insertions(+), 19 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index 74633d9c27849..b9c135fc80e34 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3132,8 +3132,9 @@ extern int ext4_get_projid(struct inode *inode, kprojid_t *projid);
 extern void ext4_da_release_space(struct inode *inode, int to_free);
 extern void ext4_da_update_reserve_space(struct inode *inode,
 					int used, int quota_claim);
-extern int ext4_issue_zeroout(struct inode *inode, ext4_lblk_t lblk,
-			      ext4_fsblk_t pblk, ext4_lblk_t len);
+extern int ext4_issue_zeroout(handle_t *handle, struct inode *inode,
+			      ext4_lblk_t lblk, ext4_fsblk_t pblk,
+			      ext4_lblk_t len);
 
 static inline bool is_special_ino(struct super_block *sb, unsigned long ino)
 {
diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 3d08489438978..60f75fa4d7355 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3174,15 +3174,16 @@ static void ext4_zeroout_es(struct inode *inode, struct ext4_extent *ex)
 }
 
 /* FIXME!! we need to try to merge to left or right after zero-out  */
-static int ext4_ext_zeroout(struct inode *inode, struct ext4_extent *ex)
+static int ext4_ext_zeroout(handle_t *handle, struct inode *inode,
+			    struct ext4_extent *ex)
 {
 	ext4_fsblk_t ee_pblock;
 	unsigned int ee_len;
 
 	ee_len    = ext4_ext_get_actual_len(ex);
 	ee_pblock = ext4_ext_pblock(ex);
-	return ext4_issue_zeroout(inode, le32_to_cpu(ex->ee_block), ee_pblock,
-				  ee_len);
+	return ext4_issue_zeroout(handle, inode, le32_to_cpu(ex->ee_block),
+				  ee_pblock, ee_len);
 }
 
 /*
@@ -3313,14 +3314,14 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	if (EXT4_EXT_MAY_ZEROOUT & split_flag) {
 		if (split_flag & (EXT4_EXT_DATA_VALID1|EXT4_EXT_DATA_VALID2)) {
 			if (split_flag & EXT4_EXT_DATA_VALID1) {
-				err = ext4_ext_zeroout(inode, ex2);
+				err = ext4_ext_zeroout(handle, inode, ex2);
 				zero_ex.ee_block = ex2->ee_block;
 				zero_ex.ee_len = cpu_to_le16(
 						ext4_ext_get_actual_len(ex2));
 				ext4_ext_store_pblock(&zero_ex,
 						      ext4_ext_pblock(ex2));
 			} else {
-				err = ext4_ext_zeroout(inode, ex);
+				err = ext4_ext_zeroout(handle, inode, ex);
 				zero_ex.ee_block = ex->ee_block;
 				zero_ex.ee_len = cpu_to_le16(
 						ext4_ext_get_actual_len(ex));
@@ -3328,7 +3329,7 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 						      ext4_ext_pblock(ex));
 			}
 		} else {
-			err = ext4_ext_zeroout(inode, &orig_ex);
+			err = ext4_ext_zeroout(handle, inode, &orig_ex);
 			zero_ex.ee_block = orig_ex.ee_block;
 			zero_ex.ee_len = cpu_to_le16(
 						ext4_ext_get_actual_len(&orig_ex));
@@ -3694,7 +3695,7 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 			ext4_ext_store_pblock(&zero_ex1,
 				ext4_ext_pblock(ex) + split_map.m_lblk +
 				split_map.m_len - ee_block);
-			err = ext4_ext_zeroout(inode, &zero_ex1);
+			err = ext4_ext_zeroout(handle, inode, &zero_ex1);
 			if (err) {
 				zero_ex1.ee_len = 0;
 				goto fallback;
@@ -3710,7 +3711,7 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 							ee_block);
 				ext4_ext_store_pblock(&zero_ex2,
 						      ext4_ext_pblock(ex));
-				err = ext4_ext_zeroout(inode, &zero_ex2);
+				err = ext4_ext_zeroout(handle, inode, &zero_ex2);
 				if (err) {
 					zero_ex2.ee_len = 0;
 					goto fallback;
@@ -4659,8 +4660,14 @@ static int ext4_alloc_file_blocks(struct file *file, ext4_lblk_t offset,
 
 		if (alloc_zero &&
 		    (map.m_flags & (EXT4_MAP_MAPPED | EXT4_MAP_UNWRITTEN))) {
-			ret2 = ext4_issue_zeroout(inode, map.m_lblk, map.m_pblk,
-						  map.m_len);
+			/*
+			 * Zeroed out without a handle, see the comment
+			 * on EXT4_GET_BLOCKS_ZERO above. The conversion
+			 * below tracks the blocks it converts for fast
+			 * commit, and written blocks keep their mapping.
+			 */
+			ret2 = ext4_issue_zeroout(NULL, inode, map.m_lblk,
+						  map.m_pblk, map.m_len);
 			if (likely(!ret2))
 				ret2 = ext4_convert_unwritten_extents(NULL,
 					inode, (loff_t)map.m_lblk << blkbits,
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index ba3b543e78f6c..05b9d292cc971 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -408,18 +408,26 @@ static int __check_block_validity(struct inode *inode, const char *func,
 	return 0;
 }
 
-int ext4_issue_zeroout(struct inode *inode, ext4_lblk_t lblk, ext4_fsblk_t pblk,
-		       ext4_lblk_t len)
+/*
+ * The zeroes written here are file data. With a @handle the range is tracked
+ * for fast commit, because some callers zero out blocks outside the range that
+ * ext4_map_blocks() tracks and convert them to written. A caller without a
+ * handle must make sure that the conversion tracks the range.
+ */
+int ext4_issue_zeroout(handle_t *handle, struct inode *inode, ext4_lblk_t lblk,
+		       ext4_fsblk_t pblk, ext4_lblk_t len)
 {
 	int ret;
 
 	if (IS_ENCRYPTED(inode) && S_ISREG(inode->i_mode))
-		return fscrypt_zeroout_range(inode, lblk, pblk, len);
-
-	ret = sb_issue_zeroout(inode->i_sb, pblk, len, GFP_NOFS);
+		ret = fscrypt_zeroout_range(inode, lblk, pblk, len);
+	else
+		ret = sb_issue_zeroout(inode->i_sb, pblk, len, GFP_NOFS);
 	if (ret > 0)
 		ret = 0;
 
+	if (!ret && handle)
+		ext4_fc_track_range(handle, inode, lblk, lblk + len - 1);
 	return ret;
 }
 
@@ -650,8 +658,8 @@ static int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
 	 */
 	if (flags & EXT4_GET_BLOCKS_ZERO &&
 	    map->m_flags & EXT4_MAP_MAPPED && map->m_flags & EXT4_MAP_NEW) {
-		err = ext4_issue_zeroout(inode, map->m_lblk, map->m_pblk,
-					 map->m_len);
+		err = ext4_issue_zeroout(handle, inode, map->m_lblk,
+					 map->m_pblk, map->m_len);
 		if (err)
 			return err;
 	}
-- 
2.53.0

