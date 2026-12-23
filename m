Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022515;
	b=bnxL4eSYDq4KfItVzqooni4zAYggNsIrXfT+V9s+CcYZ1IjnVBwzsXO6agmo685SCcX/
	 Ne/AfJqQ6jLmnshQK1vwvYE0DuXNor/wJjjaIMe8p5+GE2Zknaf4NpC3dsyXWhP+n009U
	 4dKoiu7+AjfEFcJg7cagvi1a03CLKC/tgxdNHN4gYx++4YHvQZ2muhinUXrtDoBL5CG0H
	 IdtjNfcXbTxaCuZfjVeMgLIpDTaly4DHVQdyTjFN3Khuw7ZKn3ql504SfiLOBG4j9P3fa
	 fj9Np/tknLiK+X1nIL9RxQdy23kaFoZtB1cgLwCtN5WYzgXA/xi7GYLigFvdTtbAaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8FJsShhraezk589aJcTJhCRFb0W2c+5pLFp/OuZubig=;
	b=nrl+nRsT3BUSQDJdIAZkUo8fGYhaxTHxlocg9SqxOgE/ign1/xXCGgzkM8oZE+0T4pc9
	 cewwAPRzSdGlxq7rkFZaMajmk9BFE8mQ5mcfWEeoJ5SMccLEkj3QU6Zj0Pue8Gaq1fLaK
	 EL6qdZhdG8r7BayoKL8RIHVDUKC148jqZ/2rZ+ntnzCv1ahjsSI1Mxa2hAYgYeZPh5KlI
	 qyNczmAZ0xCIYfxZy89vfPqQpJJH8XRN9xGpgu3Aup119exoa4Nr1l0q/etXWG1U/QBnP
	 tHEr6CpbKuEzP0XwQllBeTELoIGkTMWspbfQaQkpB6THUsWdMBlYQPshE8Bwy9D47uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kINrN5F7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC7B606A68D;
	Wed, 23 Dec 2026 10:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kINrN5F7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD1C1F000DE;
	Wed, 23 Dec 2026 10:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022515;
	bh=8FJsShhraezk589aJcTJhCRFb0W2c+5pLFp/OuZubig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kINrN5F741C+SDfP0QfJ1Yte6aheIVC/Nf4Z08Pw7CebkI3lu+L20mQonDuQfUVGN
	 +FRfVajSgq7mMaS7/FCuGC4zwhoYeXIQzDcgTse8g70ipK8vSgnTRWdhW+PwVcXhgp
	 BtzUQxBckeKiWKp/MRfwCKj6Wqb/l+vYRuvlWBCfbHuXdRj+QZwU92OtbcRoKU6pGz
	 eVIABbePyR19DfcupD6x3xtSF/2GrTjoMCcoubPjOUOIoPxiEFJRwnH4/I4d9RWhOp
	 MVUuIFMPboSvgSjtLUNC7YEBHUcdb8zDQ5YE5QeW3NqVs0OAOyAPaX4St+3ahlQvB4
	 xDVMwb2KBBYhA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	syzbot+5c81eb8c0a380fa578b5@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH 2/6] f2fs: fix to do sanity check on i_current_depth in sanity_check_inode()
Date: Wed, 23 Dec 2026 18:41:37 +0800
Message-ID: <20261223104141.1472321-2-chao@kernel.org>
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
MAX_DIR_HASH_DEPTH in sanity_check_inode() with -EFSCORRUPTED, and remove
the obsolete max_depth workaround in __f2fs_find_entry() so a read-only
lookup path never dirties an inode.

Reported-by: syzbot+5c81eb8c0a380fa578b5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5c81eb8c0a380fa578b5
Fixes: 205b98221cdf ("f2fs: call mark_inode_dirty_sync for i_field changes")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/dir.c   | 6 ------
 fs/f2fs/inode.c | 8 ++++++++
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/f2fs/dir.c b/fs/f2fs/dir.c
index 243bb5112c8a..717cd39e4f25 100644
--- a/fs/f2fs/dir.c
+++ b/fs/f2fs/dir.c
@@ -399,12 +399,6 @@ struct f2fs_dir_entry *__f2fs_find_entry(struct inode *dir,
 		goto out;
 
 	max_depth = F2FS_I(dir)->i_current_depth;
-	if (unlikely(max_depth > MAX_DIR_HASH_DEPTH)) {
-		f2fs_warn(F2FS_I_SB(dir), "Corrupted max_depth of %llu: %u",
-			  dir->i_ino, max_depth);
-		max_depth = MAX_DIR_HASH_DEPTH;
-		f2fs_i_depth_write(dir, max_depth);
-	}
 
 	for (level = 0; level < max_depth; level++) {
 		de = find_in_level(dir, level, fname, dentry_block, use_hash);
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

