Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511499;
	b=VXF3hjyKgf/VDv/9AJgdIS4NBcbI7aWgTljKCa7c5F6KbkKmpv2q3NI6TBbBv3SmsgO1
	 F2egOhs8fZjRJvfONm6REglYzV+igRavD1d4m5ABWlHyVExSzttwyZYoC8GdtRj5BUNH/
	 fRJCiFVRw6I+FUeKOoSTbWXriwm88Uzw3Fvawf3gwJioIN2XHNzhJwykvXa7Fam8iY2yD
	 I0lDf/DIdWdHTEyAlWyGWCkQU2CUnOQ/tasP77ZAt3EXotosw0GnRhmuxGVJZuQS+wH2h
	 cXZVG941V12/1Z5vZ6sVbfTAehjXR6q35DrHQXBS1q1VjHIjz++afMpp9xzSNMijhSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rPsczjuTZG+YZXFH9gccE4SyvS2eiTp/lykRaSzTQ4k=;
	b=NJ5aPKGbI8Wy/EQDYOTHqYwlGJB2/AxklDfrVyhg8SoDafM6J6m1X+FNM9SaF4iMlWYX
	 7HcdlBHWAGAeRzBT2/Va3/JBPdj1hxerD/fjMl2/EgbxccaRCR02Y6aVN6ioZNlQF54my
	 KyopLrhcGMyJlBqorLeU8zeVwjZKN6Q9mbBvEyFVMgc1iPKANdxnINIBALhIF92PCbgXq
	 tw0frkqkP9I+S7ebHaZKdkgCRjO3uEdqXIqmwXmx4CtPgcP9NMKB1fqfT5/AA8XpvB5rI
	 YaFPhT0s3nlA6atEvR4wKPEg9rl8MXAbreC1BtDGgoasnSVHlYrXyBS7HivBg+xbDDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJSjkAnE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C446C606A68B;
	Tue, 29 Dec 2026 02:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJSjkAnE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BF71F000DD;
	Tue, 29 Dec 2026 02:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511499;
	bh=rPsczjuTZG+YZXFH9gccE4SyvS2eiTp/lykRaSzTQ4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZJSjkAnECbk4C4/3TXJZGATFvI0D432GtnzWqH9LOh+M/d7NSrnWTkAtYc3pPKWlR
	 ANtcJhAZ/V/swG36PRpKBeSNUb8Lig/WbPADOX9cyNii//f8AN1eBXPF9uuc98mweD
	 y/dqVommXQ3ekSROiCoiv0gDsFd1bH9Hm8lyAMQ5KwGy9n4JCQjkb0O94gX+iMUr7T
	 QgyhNouGoOeKdaDMSoZMYbNk5pBG98ga6uiIt+WTeRSUiBCzA0G0qbMaOfsBKb9Eyi
	 T9FW7/xB3b7t7bGyT/kftY9kzrtt+cHzLyUDe4TQEhMUqWlf25z1HcVPBi8OZDGaAp
	 q/AjhPANhaSnw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	syzbot+5c81eb8c0a380fa578b5@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 2/6] f2fs: fix to do sanity check on i_current_depth in sanity_check_inode()
Date: Tue, 29 Dec 2026 02:31:33 +0000
Message-ID: <20261229023131.2696015-8-chao@kernel.org>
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

syzbot reported a kernel BUG in f2fs_evict_inode():

  ------------[ cut here ]------------
  kernel BUG at fs/f2fs/inode.c:1002!
  Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
  CPU: 1 UID: 0 PID: 330 Comm: repro_clean Not tainted 7.4.0-rc1+ #2 PREEMPT(full)
  RIP: 0010:f2fs_evict_inode+0x14bf/0x1f20
  Call Trace:
   <TASK>
   evict+0x354/0x900
   dispose_list+0xeb/0x1d0
   evict_inodes+0x397/0x600
   generic_shutdown_super+0xc2/0x330
   kill_block_super+0x43/0x130
   kill_f2fs_super+0x2a4/0x450
   deactivate_locked_super+0x9c/0xf0
   cleanup_mnt+0x9f/0x130
   task_work_run+0x116/0x200
   exit_to_user_mode_loop+0x1e7/0x5a0
   do_syscall_64+0x2e8/0x660
   </TASK>

On a crafted image whose directory inode has i_current_depth exceeding
MAX_DIR_HASH_DEPTH (e.g. 4294967295 on root inode 3), sanity_check_inode()
does not validate i_current_depth, so the inode is loaded as valid.
Later, a read-only path lookup (__f2fs_find_entry()) sees max_depth >
MAX_DIR_HASH_DEPTH and calls f2fs_i_depth_write() ->
f2fs_mark_inode_dirty_sync(), which dirties the inode without holding
mnt_want_write().

This races with RW -> RO remount:

  Thread A (remount RO)                  Thread B (path lookup on dir)
  ---------------------                  -----------------------------
  reconfigure_super()
   sb_prepare_remount_readonly(sb)
    // sets sb->s_readonly_remount = 1
    // SB_RDONLY is NOT set yet
   __f2fs_remount()
    sync_inodes_sb(sb)
    f2fs_sync_fs(sb, 1)
     // writes CP w/ CP_UMOUNT_FLAG
                                         f2fs_lookup()
                                          __f2fs_find_entry()
                                           max_depth > MAX_DIR_HASH_DEPTH
                                           f2fs_i_depth_write()
                                            f2fs_mark_inode_dirty_sync()
                                             // f2fs_readonly(sb) is false
                                             f2fs_inode_dirtied()
   __f2fs_remount() returns 0
   WRITE_ONCE(sb->s_flags, ...|SB_RDONLY)

When the read-only filesystem is later unmounted (or the inode is
reclaimed), sync_filesystem() is skipped because sb_rdonly(sb) is true,
and f2fs_post_evict_inode() hits f2fs_bug_on(sbi, FI_DIRTY_INODE).

Fix this by rejecting directory inodes with i_current_depth >
MAX_DIR_HASH_DEPTH in sanity_check_inode() with -EFSCORRUPTED, and don't
update i_current_depth in __f2fs_find_entry(), so a read-only lookup path
never dirties an inode.

i_current_depth shares a union with i_gc_failures, so on a crafted image it
can still be changed after sanity_check_inode(), e.g. by recover_inode() or
by GC on a directory tagged w/ F2FS_PIN_FILE. Keep limiting the local
max_depth in __f2fs_find_entry(), and check current_depth w/ ">=" in
f2fs_add_regular_entry().

Reported-by: syzbot+5c81eb8c0a380fa578b5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5c81eb8c0a380fa578b5
Fixes: 1f6fa26199bb ("f2fs: remove f2fs_bug_on in terms of max_depth")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- keep limiting max_depth locally in __f2fs_find_entry(), update Fixes tag.

 fs/f2fs/dir.c   | 12 ++++--------
 fs/f2fs/inode.c |  8 ++++++++
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/fs/f2fs/dir.c b/fs/f2fs/dir.c
index 243bb5112c8a..7868701c751a 100644
--- a/fs/f2fs/dir.c
+++ b/fs/f2fs/dir.c
@@ -398,13 +398,9 @@ struct f2fs_dir_entry *__f2fs_find_entry(struct inode *dir,
 	if (nblocks == 0)
 		goto out;
 
-	max_depth = F2FS_I(dir)->i_current_depth;
-	if (unlikely(max_depth > MAX_DIR_HASH_DEPTH)) {
-		f2fs_warn(F2FS_I_SB(dir), "Corrupted max_depth of %llu: %u",
-			  dir->i_ino, max_depth);
-		max_depth = MAX_DIR_HASH_DEPTH;
-		f2fs_i_depth_write(dir, max_depth);
-	}
+	/* do not trust i_current_depth, it shares space w/ i_gc_failures */
+	max_depth = min_t(unsigned int, F2FS_I(dir)->i_current_depth,
+						MAX_DIR_HASH_DEPTH);
 
 	for (level = 0; level < max_depth; level++) {
 		de = find_in_level(dir, level, fname, dentry_block, use_hash);
@@ -746,7 +742,7 @@ int f2fs_add_regular_entry(struct inode *dir, const struct f2fs_filename *fname,
 	if (time_to_inject(F2FS_I_SB(dir), FAULT_DIR_DEPTH))
 		return -ENOSPC;
 
-	if (unlikely(current_depth == MAX_DIR_HASH_DEPTH))
+	if (unlikely(current_depth >= MAX_DIR_HASH_DEPTH))
 		return -ENOSPC;
 
 	/* Increase the depth, if required */
diff --git a/fs/f2fs/inode.c b/fs/f2fs/inode.c
index ec34da863202..5eb6495e04a5 100644
--- a/fs/f2fs/inode.c
+++ b/fs/f2fs/inode.c
@@ -307,6 +307,14 @@ static bool sanity_check_inode(struct inode *inode,
 		return false;
 	}
 
+	if (S_ISDIR(inode->i_mode) &&
+	    unlikely(fi->i_current_depth > MAX_DIR_HASH_DEPTH)) {
+		f2fs_warn(sbi, "%s: directory inode (ino=%llx) has corrupted i_current_depth: %u, max: %u",
+			  __func__, inode->i_ino, fi->i_current_depth,
+			  MAX_DIR_HASH_DEPTH);
+		return false;
+	}
+
 	if (f2fs_has_extra_attr(inode)) {
 		if (!f2fs_sb_has_extra_attr(sbi)) {
 			f2fs_warn(sbi, "%s: inode (ino=%llx) is with extra_attr, but extra_attr feature is off",
-- 
2.49.0

