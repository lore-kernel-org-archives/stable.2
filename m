Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511502;
	b=lt9yAOBloDoyi4EYvi6U5h+ykdBWJjqrQ/aBUNySqCLy3eU3S+dwNxgQJ5squyO5DUfZ
	 qQXgumdNDtlODmUp+o2m9CA23ciBfdT8W2MBdWbepchIcRWD3I9riCaJI7aT/RELcPS3x
	 1F4XsVNSVUY6h1AkIS2AjSDWVbsDWTCL5biVvEUvK3Y1/hOx+RaCtwZinIy1Sw6RA4bzu
	 VxcZC5v/FJLnLp7CRs3lsMvhzb3oRY9baEHtOhunwEjZ/BV8V2UaUKHoBE920vKRSWWqD
	 8FCs8F2NMo1mqaCjIgnbC5AZ2f4oJGajC4tX8z7Wl5byxiEuITdsuZ89rp7YanEM0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AeCpOKtU2md2325V4/nVUc+mJyAOXfL8DdCNiDJ8T4k=;
	b=MVExtX7C+Ik0RlynCYnp8IoRsSleDWqdqvnZhYVPYOHOBPY84+vdMkPfmECJ3OxhVXY9
	 I1HwNjXPJ7YjZb+U6R3bBziytxdxDx1J0k0kYbHe05rvkF0dp3w3PHn5FnSPC+0flGBEL
	 9jcMnoCtpGq4hD06BpaFW8cGBnU5BRRQVY52BOrkSjSyyFAc2B8AZlIzwr9nrTrEBXikh
	 x/wy4Oo9N3uMRoKw3vxbn1NXhwj3+qzphFoI0uYoEGlgvrOddt7mrjt4rfD12IZU6cIpQ
	 2XE0aSsMhM7iizJYD+OUrGAQ9oKAX7UgB+UsQGd7ge1bGN1yAKqWKrcCkZ44wp3V8lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIZL376a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8AD606A699;
	Tue, 29 Dec 2026 02:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIZL376a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8191F000DA;
	Tue, 29 Dec 2026 02:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511502;
	bh=AeCpOKtU2md2325V4/nVUc+mJyAOXfL8DdCNiDJ8T4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MIZL376aAr2qpsqSDRlgTuYgjd5Ib3YrOLSsizXl9Q7Fqmp+FgsMZgQ9EtZBH7cV4
	 Ui9529hWwpock51BZWMutM3EW6DsyVaAe0yyrW8cDdmQ9GgLeaoGqg4jqxhy5Ag0KH
	 Ie81Mq7ydWCbwmVvB4pf7Ihxtra8vsPPjxvyZEXk0S1zX9UQMYI9K8h51OGMMDK/nB
	 kASwPe5eNC34W95vd2D6IR0vcOxjv6ZtfeGQV7Hqb6D9vfHaPmBP4JzDgVa9jHuzOy
	 ErS90mhiOV5IpBQ3A9u86D3S7m7/jJU5ZbuKJ8es60LK9Nz9DIpqC+jI2+or3v64ff
	 rg2nogn8MyC0A==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 4/6] f2fs: fix to protect try_to_fix_pino() against remount-ro and fsfreeze
Date: Tue, 29 Dec 2026 02:31:35 +0000
Message-ID: <20261229023131.2696015-10-chao@kernel.org>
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

Check whether pino needs to be fixed before that, as touch_atime() does w/
atime_needs_update(), otherwise, any fsync() which triggers a checkpoint can
fail a concurrent remount-ro w/ -EBUSY needlessly.

Skipping try_to_fix_pino() is completely safe: it only misses one
opportunity to update i_pino and clear FADVISE_LOST_PINO_BIT. Because
FADVISE_LOST_PINO_BIT remains set, any subsequent fsync() on this file
while the filesystem is writable will still safely trigger a checkpoint
(CP_WRONG_PINO) and clear the flag via try_to_fix_pino().

Fixes: 354a3399dc6f ("f2fs: recover wrong pino after checkpoint during fsync")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- return early if there is no need to fix pino, update Fixes tag.

 fs/f2fs/file.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 770ffceb532e..4e7790c38bdd 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -385,11 +385,21 @@ static bool need_inode_page_update(struct f2fs_sb_info *sbi, nid_t ino)
 	return ret;
 }
 
-static void try_to_fix_pino(struct inode *inode)
+static void try_to_fix_pino(struct file *file)
 {
+	struct inode *inode = file->f_mapping->host;
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	nid_t pino;
 
+	/* avoid failing remount-ro w/ -EBUSY if there is nothing to fix */
+	if (!file_wrong_pino(inode) || inode->i_nlink != 1)
+		return;
+
+	if (!sb_start_write_trylock(inode->i_sb))
+		return;
+	if (mnt_get_write_access(file->f_path.mnt))
+		goto out_sb;
+
 	f2fs_down_write(&fi->i_sem);
 	if (file_wrong_pino(inode) && inode->i_nlink == 1 &&
 			get_parent_ino(inode, &pino)) {
@@ -397,6 +407,10 @@ static void try_to_fix_pino(struct inode *inode)
 		file_got_pino(inode);
 	}
 	f2fs_up_write(&fi->i_sem);
+
+	mnt_put_write_access(file->f_path.mnt);
+out_sb:
+	sb_end_write(inode->i_sb);
 }
 
 static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
@@ -483,7 +497,7 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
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

