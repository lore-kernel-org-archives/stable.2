Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022518;
	b=g9rZ655m8eqU7PZcRo8tPKQVoI1nPcDCtzUdxz6HIdHYL0fF7hJON7npXu08g77SxmLG
	 yu/HvFOE7m9SJMzjo1exQyQkCsJSBrupBp/5SzmTLwwyJAYSnLxR7ds0CpynlAtqEzsnK
	 V5Lo14vpMkC974+Cgqkp6ZF++N0PC6UIlUQRuYN+DNWxd1JQQ6bTHnbZKI3FZT1RInhqd
	 msPoVITibDrADONh50LHDGcyopfaqtg7MnHjbdrHmuwPBDcuDlrVTHM69JAJO+tMQDcA9
	 PU3SZLfka2Cvq/jXz+mcMZ6sUKyZeo6VUqx9NYPJfj5YVfS5vMWrgSU1ZP6EQQHbAXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q5m9wAuywGFe2IX34JSGSBLgoWXcmQ+TqaDQ0mGT20I=;
	b=cKVv9CjyhyVOa/kr4E56iHUvD8uFzZ5TKhpu3QmZef/Ih8oCP5syBEPLOIulooIFZKMH
	 2u8XLnjb2BN4BGyLh+vSMOEc+FUPYStB5US7gxWxfVQlqwcX5AsQdopgqACsllBvg8dEs
	 ABZFhFHUwYGmSjAt/Mk4mUEOM8GzMEK9zBKLVmmn1CQHHArDMRj0d67yYunz61xScQSNF
	 Z3iDJfFWTQTXB1SpC46WfAMGIFLP6ld5p4nIOv42diDYpHe2hjiVT0z0QeF8pVKGjV7t5
	 l+qjeZMlLs2raF46mABO5lULpI9RPi/0Ib6C1UpEKXNHAAsgyL/BWYD9EMozlpEpbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyOX7W9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BE560A2608;
	Wed, 23 Dec 2026 10:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyOX7W9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CFE1F008B4;
	Wed, 23 Dec 2026 10:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022518;
	bh=q5m9wAuywGFe2IX34JSGSBLgoWXcmQ+TqaDQ0mGT20I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hyOX7W9vozvx7tUL2eWe2sYj6ZvqpT1eaVr7AMOQS5xyl4AYu1bHfCVGdi/m0AraO
	 OhbEbVsI7cbrfdJYAnMPt4HF3o1i8fxDv5qUkhIVnhXHS0DDRIFLtUm35WB4OAcCSj
	 B5J4ozIGT46wMUXICL8jSrMvbInWu3mHZoY0tcEywx8dLtw+oeOGXRB08r4fneHFrG
	 1CJ2sA36AYK72DIGVvZKCN22Mc6vddYmfcTX4PYViuSwufTU2KihGX9a9cL15tEE+5
	 Iin2mVnvP+lFlGHImTHn35dz/R+vrxoHyVxqARQUc1aimRCeLGHVrFlBZwyk/hk+XN
	 uiZv9KjKkEIkg==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 4/6] f2fs: fix to protect try_to_fix_pino() against remount-ro and fsfreeze
Date: Wed, 23 Dec 2026 18:41:39 +0800
Message-ID: <20261223104141.1472321-4-chao@kernel.org>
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

f2fs_do_sync_file() calls try_to_fix_pino() after f2fs_sync_fs() when a
checkpoint was triggered, and try_to_fix_pino() modifies i_pino and calls
f2fs_mark_inode_dirty_sync() without write protection from VFS, then
f2fs_do_sync_file() returns immediately via goto out without flushing the
newly dirtied inode.

Because sys_fsync() can be invoked on an O_RDONLY file descriptor without
holding mnt_want_write(), sb_prepare_remount_readonly() does not block it
during RW -> RO remount:

  Thread A (remount RO)            Thread B (fsync on O_RDONLY fd)
  ---------------------            -------------------------------
  reconfigure_super()
   sb_prepare_remount_readonly()
    // s_readonly_remount = 1
    // SB_RDONLY is NOT set yet
   __f2fs_remount()
    sync_inodes_sb(sb)
    f2fs_sync_fs(sb, 1)
     // writes CP w/ CP_UMOUNT_FLAG
                                   f2fs_sync_file()
                                    f2fs_do_sync_file()
                                     // f2fs_readonly(sb) is false
                                     f2fs_sync_fs(sb, 1)
                                     try_to_fix_pino()
                                      f2fs_i_pino_write()
                                       f2fs_mark_inode_dirty_sync()
                                        // f2fs_readonly(sb) is false
                                        f2fs_inode_dirtied()
                                     goto out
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
  CPU: 0 UID: 0 PID: 330 Comm: fsync_pino_remo Not tainted 7.4.0-rc1+ #46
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

Similarly, fsync() is not blocked by fsfreeze:
- if it dirties an inode after sync_filesystem() in freeze_super(),
  f2fs_freeze() sees SBI_IS_DIRTY and FIFREEZE fails with -EINVAL;
- if it runs on a frozen filesystem, the inode dirtied by one fsync()
  makes the checkpoint of the next fsync() write to the frozen device.

We cannot use mnt_want_write_file() directly here because
f2fs_do_sync_file() is also called from O_SYNC writes (vfs_write() ->
file_start_write() -> generic_write_sync()), where sb_start_write() is
already held and nesting another sb_start_write() would deadlock with
fsfreeze.

Follow VFS touch_atime() and guard try_to_fix_pino() with
sb_start_write_trylock() and mnt_get_write_access(), skipping the
best-effort pino update when the filesystem is freezing, read-only, or
remounting read-only.

Skipping try_to_fix_pino() is completely safe: it only misses one
opportunity to update i_pino and clear FADVISE_LOST_PINO_BIT. Because
FADVISE_LOST_PINO_BIT remains set, any subsequent fsync() on this file
while the filesystem is writable will still safely trigger a checkpoint
(CP_WRONG_PINO) and clear the flag via try_to_fix_pino().

Fixes: 51455b19384d ("f2fs: cleanup path to need cp at fsync")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..62930ffea7eb 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -385,11 +385,17 @@ static bool need_inode_page_update(struct f2fs_sb_info *sbi, nid_t ino)
 	return ret;
 }
 
-static void try_to_fix_pino(struct inode *inode)
+static void try_to_fix_pino(struct file *file)
 {
+	struct inode *inode = file->f_mapping->host;
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	nid_t pino;
 
+	if (!sb_start_write_trylock(inode->i_sb))
+		return;
+	if (mnt_get_write_access(file->f_path.mnt))
+		goto out_sb;
+
 	f2fs_down_write(&fi->i_sem);
 	if (file_wrong_pino(inode) && inode->i_nlink == 1 &&
 			get_parent_ino(inode, &pino)) {
@@ -397,6 +403,10 @@ static void try_to_fix_pino(struct inode *inode)
 		file_got_pino(inode);
 	}
 	f2fs_up_write(&fi->i_sem);
+
+	mnt_put_write_access(file->f_path.mnt);
+out_sb:
+	sb_end_write(inode->i_sb);
 }
 
 static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
@@ -483,7 +493,7 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 		 * We've secured consistency through sync_fs. Following pino
 		 * will be used only for fsynced inodes after checkpoint.
 		 */
-		try_to_fix_pino(inode);
+		try_to_fix_pino(file);
 		clear_inode_flag(inode, FI_APPEND_WRITE);
 		clear_inode_flag(inode, FI_UPDATE_WRITE);
 		goto out;
-- 
2.49.0

