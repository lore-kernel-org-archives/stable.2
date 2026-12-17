Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507204;
	b=Xh/s83tOWgWnjkNB4SAezbnGCXxV+dm9XPqJyHJhvXiqUYhrGZuDF9uyfV0CfSjqIjUC
	 VPSMBpWSvQAym6+zQt8MnGq79sNqzZjGHHAxfGDgUpgZPxRh707W/p7djAJSrUR1hnSkO
	 2pYLNd2shhlvoEOC2UlhybSg/W6oDctqjQXrw+eNuymJ4q2KlwfS04geQ+ivMxIgv5VZx
	 QshQgDvNihnTBnxT+6xaDyyzCkbtlm/35Rzl53stMijH4/AD+ccc8S/7iN6VSeqb8WvtC
	 0S52E8nJKYieH1Z9ufbz796J7bKG4JRLI+Htemv89yWVUHrj77Mp3unpcLy5QXfmdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4IqKiCa0bHbYTc0jZkGrsrWB/f5wmBoCUQTxVpf6ppA=;
	b=sy/kZHMLP9efkKCUUqfKfEynstQBxeyjRkypmMN/F/DjKK1QvVFHOiTGqSwHJKjaTvaA
	 NF2TciEOkfv9sx8/RAGGbkOxzB9l6nAFZHJ+kQ0pq9+GXcBK3PTObWNQXyk/FkfuCCQ5w
	 quQ3uoln/mUmSGD8lijqiyE3wjKUFw4AO83257Gq51b88DDXSVOgdYiGdNGqp12WuLPrV
	 5dzath6T6r3MG1EaV2MVY4x1PmKjFO7Pi60f7ntGlPEKmuvHqHrERTcs+Jc3nzauIn65B
	 qLDojv6T5kjRaLeUxQl7O2NAkAwQWNze8ilYaLPEa/zai9qhv8x5ZGggRc+IKm9KZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFXXaFia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DAE606A329;
	Thu, 17 Dec 2026 11:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFXXaFia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CAEE1F00936;
	Thu, 17 Dec 2026 11:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507204;
	bh=4IqKiCa0bHbYTc0jZkGrsrWB/f5wmBoCUQTxVpf6ppA=;
	h=From:To:Cc:Subject:Date;
	b=JFXXaFiaKCBlcuufBoM5fraMtrgKIdAGNxqRZ35Ns8zyP25TIXDCnFGdxwfHRi3wo
	 NKQpkDP+GjXORb60JuazyzklaJ+pGBh0o1ovQrJRcTzz8RUeCBFJRUTIoWzNbifQ5+
	 9aA6nbz8XUchiBld0qKarExSZSrcZ7pKjyOipDVKSnYlKECWk2Vco6GEFOMrrHS4YM
	 JIcmw53KbtNXDAAJQK7zXfpx2sBqj15H0ZTfydn51aV0ovum5v3wjDF8d4FjDpB8un
	 vvacOPelH2s3xgP3NVZClKW3XOWPVr3FwgQ1QMuJ1hhcZMXb4FGa0BmlWdqssqjyte
	 YzvgfnIelPbeA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	Hengyu Liang <hengyul@cs.unc.edu>
Subject: [PATCH] f2fs: fix to drop stale dentries when dirsync checkpoint fails
Date: Thu, 17 Dec 2026 11:33:19 +0000
Message-ID: <20261217113318.3637829-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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
f2fs_sync_fs()"), unlink, rmdir and rename on a dirsync directory return
the checkpoint error after the directory has been changed. The VFS takes
an error to mean that nothing happened, and skips d_delete(), d_move(),
d_exchange() and S_DEAD, so the dcache no longer matches the directory:
e.g. a failed rename() leaves new_dentry pointing to the overwritten inode
whose link count has already been dropped, and a removed directory can
still get new entries via its cwd/fd.

Keep returning the error, since the caller asked for a durable change and
it is not, but unhash the dentries that no longer match the directory, as
commit d33f89b34aa3 ("f2fs: invalidate dentry cache on failed whiteout
creation") does for the whiteout error path, so that the next lookup
rebuilds them from the directory. Use d_drop() rather than d_invalidate()
so that submounts below a renamed directory survive, and mark a removed
directory S_DEAD as vfs_rmdir() and vfs_rename() would do.

The create family doesn't need this: the dentry has been instantiated
already, and the VFS doesn't undo that on error.

Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
Cc: stable@vger.kernel.org
Reported-by: Hengyu Liang <hengyul@cs.unc.edu>
Closes: https://lore.kernel.org/linux-f2fs-devel/20261030091524.292463-1-hengyul@cs.unc.edu
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/namei.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index aaf5d988e08d..a853ffdeebdf 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -624,6 +624,22 @@ static int __do_unlink(struct inode *dir, struct inode *inode,
 	return err;
 }
 
+/*
+ * The directory has been changed and only the dirsync checkpoint failed.
+ * The VFS takes the error to mean that nothing happened and skips d_move(),
+ * d_exchange(), d_delete() and S_DEAD, so unhash the dentries that no longer
+ * match the directory and let the next lookup rebuild them from it.
+ */
+static void f2fs_drop_stale_dentry(struct dentry *dentry, bool removed)
+{
+	struct inode *inode = d_inode(dentry);
+
+	/* don't allow new entries in a removed directory, as VFS does */
+	if (removed && inode && S_ISDIR(inode->i_mode))
+		inode->i_flags |= S_DEAD;
+	d_drop(dentry);
+}
+
 static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 {
 	int err;
@@ -642,8 +658,11 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 	if (IS_ENABLED(CONFIG_UNICODE) && IS_CASEFOLDED(dir))
 		d_invalidate(dentry);
 
-	if (IS_DIRSYNC(dir))
+	if (IS_DIRSYNC(dir)) {
 		err = f2fs_sync_fs(F2FS_I_SB(dir)->sb, 1);
+		if (err)
+			f2fs_drop_stale_dentry(dentry, true);
+	}
 out:
 	trace_f2fs_unlink_exit(d_inode(dentry), err);
 	return err;
@@ -1152,8 +1171,11 @@ static int f2fs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 
 	if (IS_DIRSYNC(old_dir) || IS_DIRSYNC(new_dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			f2fs_drop_stale_dentry(old_dentry, false);
+			f2fs_drop_stale_dentry(new_dentry, true);
 			return err;
+		}
 	}
 
 	f2fs_update_time(sbi, REQ_TIME);
@@ -1324,8 +1346,11 @@ static int f2fs_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 
 	if (IS_DIRSYNC(old_dir) || IS_DIRSYNC(new_dir)) {
 		err = f2fs_sync_fs(sbi->sb, 1);
-		if (err)
+		if (err) {
+			f2fs_drop_stale_dentry(old_dentry, false);
+			f2fs_drop_stale_dentry(new_dentry, false);
 			return err;
+		}
 	}
 
 	f2fs_update_time(sbi, REQ_TIME);
-- 
2.49.0

