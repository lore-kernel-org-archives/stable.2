Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547249;
	b=2yngatbwJffc/LxlNsHfN/rJu8t0M3SOKtbNs284eE+IGIpHLiNj/nz0MddFJVKgiiNq
	 FF+d5u8Yt/g2aIdkLiNt9kKw7bziyRGAcfXsISQOPGaO+svN+epCiht6GCaZVvRIfKamT
	 +hh+xGDQlpJw8obsp9n9x8m34R2LjI9ytOUWT0NNXbJbkZiJRGL4H76RxSrMMNGE0FLd3
	 UcRCdmAt4+qR96a1wAHgueEv69qMt2lk8Xkf/FyACIee05xnJVfM7xJMJ7/ycrQVKgq4T
	 /6nwwn7psdCoDP/agsjIOHEAoR9doTWS8y8soH9iB27nT0ccN6q9zLezyAZ8QIgUgYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vVKClbOXjW+5Tw//TcVTdCrwubmQukTYmklpr+wX96s=;
	b=L+OvTbN8JT4ZNaz8R09G0uycMf1aGdoWLzop9rADHqnzE6i1l6Tj8RP99gN1KyQGT+Pl
	 Jc7rN2cvqqiCdb9gLbafC995Wp4ydsTH48kkGlDp0q63NTH2OdpssUZXGIo8nZ9QfRH9T
	 +v9qqFlAbQEc+lDmILSKx2B/p3YcSFBEpsxkUs7i3mVKjBAw+iCZmNRNgbnfWns7TpyKi
	 iUoxBDgmo7lKcM3mm/0ryEb7ncRbY/JU4VkolbYh3EBJEavm7zM1zTyQrby68vIKVrQq+
	 9ktmrmXIZu2QDoo/h7iV/bQuM5oRumb/KKUeUbeNXbLBdGZVHE+UXq3ux7RBOvcOPCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJVPwt5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC46606A685;
	Tue, 29 Dec 2026 12:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJVPwt5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257121F000DB;
	Tue, 29 Dec 2026 12:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547249;
	bh=vVKClbOXjW+5Tw//TcVTdCrwubmQukTYmklpr+wX96s=;
	h=From:To:Cc:Subject:Date;
	b=EJVPwt5VF8H2KqtNU+tKxpwaRrve9LXLAOAcBI+VjbUiraKte7fk7JDB8V1DKIIbc
	 luoM/QrDATQUNPpkg61z8SfHf6CY1Ztpw1PvxsWw/lMwdF6ORHRR85sc/wSYi3rWNW
	 OXrbUkmkCYAcB/Y8MtXD076Mhf8STPs567MxhYBOqlNTqCswbfyhLCua56z9BwnBEt
	 pLto2ZMrJ0jPoiTZF6BNHizBx/bzDWZKUkRsnRQ3/QjcMFjs7WfmyW2xT5Psfw5gDc
	 ox5yJl4tmmJ1U0XU3PTU7IQYrnMDvqWNkxbzZx+ehzgBFeizVov5b8L8r9CJASyLXx
	 Trk3pNkXs5/1w==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	Hengyu Liang <hengyul@cs.unc.edu>
Subject: [PATCH v2] f2fs: fix to drop stale dentries when dirsync checkpoint fails
Date: Tue, 29 Dec 2026 12:27:06 +0000
Message-ID: <20261229122705.1615894-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Since commit dafb84f092a6 ("f2fs: fix to propagate error from
f2fs_sync_fs()"), link, unlink, rmdir and rename on a dirsync directory
return the checkpoint error after the directory has been changed. The VFS
takes an error to mean that nothing happened, and skips d_delete(),
d_move(), d_exchange(), S_DEAD, shrink_dcache_parent(), dont_mount(),
detach_mounts() and clearing I_LINKABLE, so the VFS state no longer
matches the directory: e.g. a failed rename() leaves new_dentry pointing
to the overwritten inode whose link count has already been dropped, a
removed directory can still get new entries via its cwd/fd, and linking
an O_TMPFILE leaves I_LINKABLE set so a later-unlinked inode can be
re-linked.

Keep returning the error, since the caller asked for a durable change and
it is not, but update the VFS state to match the completed directory
change while the VFS still holds the directory and child locks:

- For f2fs_link(), clear I_LINKABLE on the linked inode if set, matching
  vfs_link().
- For removed or overwritten entries (unlink, rmdir, and overwritten
  new_dentry in f2fs_rename()), mark a removed directory S_DEAD, call
  dont_mount(), and invalidate the dentry with d_invalidate() so cached
  negative children are shrunk and mounts in other mount namespaces are
  lazily detached without clearing dentry->d_inode before VFS unlocks it.
- For f2fs_rename() and f2fs_cross_rename(), call d_move() and
  d_exchange() so moved directories update d_parent and preserve any
  submounts, avoiding stale cross-parent aliases (-ESTALE in
  __d_unalias() and broken lock_two_directories() ancestor checks).

The create family doesn't need this: the dentry has been instantiated
already, and the VFS doesn't undo that on error.

Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
Cc: stable@vger.kernel.org
Reported-by: Hengyu Liang <hengyul@cs.unc.edu>
Closes: https://lore.kernel.org/linux-f2fs-devel/20261030091524.292463-1-hengyul@cs.unc.edu
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- Use d_move() / d_exchange() instead of d_drop() for moved dentries in
  f2fs_rename() and f2fs_cross_rename() to keep d_parent in sync and
  preserve submounts.
- Use dont_mount() and d_invalidate() instead of d_drop() for removed or
  overwritten dentries to shrink cached children and detach mounts in
  other mount namespaces.
- Clear I_LINKABLE in f2fs_link() when f2fs_sync_fs() fails.
 fs/f2fs/namei.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 1c0911fffc77..4a8170c7572b 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -461,8 +461,14 @@ static int f2fs_link(struct dentry *old_dentry, struct inode *dir,
 
 	if (IS_DIRSYNC(dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			if (inode_state_read_once(inode) & I_LINKABLE) {
+				spin_lock(&inode->i_lock);
+				inode_state_clear(inode, I_LINKABLE);
+				spin_unlock(&inode->i_lock);
+			}
 			return err;
+		}
 	}
 	return 0;
 out:
@@ -624,6 +630,26 @@ static int __do_unlink(struct inode *dir, struct inode *inode,
 	return err;
 }
 
+/*
+ * The directory entry has been removed and only the dirsync checkpoint failed.
+ * The VFS takes the error to mean that nothing happened and skips S_DEAD,
+ * shrink_dcache_parent(), dont_mount(), detach_mounts() and d_delete(), so
+ * mark a removed directory S_DEAD and invalidate the dentry here.
+ */
+static void f2fs_drop_removed_dentry(struct dentry *dentry)
+{
+	struct inode *inode = d_inode(dentry);
+
+	if (!inode)
+		return;
+
+	/* don't allow new entries in a removed directory, as VFS does */
+	if (S_ISDIR(inode->i_mode))
+		inode->i_flags |= S_DEAD;
+	dont_mount(dentry);
+	d_invalidate(dentry);
+}
+
 static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 {
 	int err;
@@ -642,8 +668,11 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 	if (IS_ENABLED(CONFIG_UNICODE) && IS_CASEFOLDED(dir))
 		d_invalidate(dentry);
 
-	if (IS_DIRSYNC(dir))
+	if (IS_DIRSYNC(dir)) {
 		err = f2fs_sync_fs(F2FS_I_SB(dir)->sb, 1);
+		if (err)
+			f2fs_drop_removed_dentry(dentry);
+	}
 out:
 	trace_f2fs_unlink_exit(d_inode(dentry), err);
 	return err;
@@ -1154,8 +1183,11 @@ static int f2fs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 
 	if (IS_DIRSYNC(old_dir) || IS_DIRSYNC(new_dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			f2fs_drop_removed_dentry(new_dentry);
+			d_move(old_dentry, new_dentry);
 			return err;
+		}
 	}
 
 	f2fs_update_time(sbi, REQ_TIME);
@@ -1326,8 +1358,10 @@ static int f2fs_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 
 	if (IS_DIRSYNC(old_dir) || IS_DIRSYNC(new_dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			d_exchange(old_dentry, new_dentry);
 			return err;
+		}
 	}
 
 	f2fs_update_time(sbi, REQ_TIME);
-- 
2.49.0

