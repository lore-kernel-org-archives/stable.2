Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686599;
	b=mknmVwYdruo3aB9u0LNjWg7L6oaUneZBcwxWhKI1g7Pahkscq6epv24MPf2y3wRfABDi
	 8C6xnVvwFMbfdmeRTjZmhksABcPzraehHpxr1q1PE3VU5X0mQ1jfgWdV5maX9Ex8AVaKJ
	 Oax3VFNV5mutA40iNym2xqbMeflE6wsHcO0mfzMJsZasN+9M8KkYpN06UBa3KrShB2654
	 Csl649jMC0W7iH45RXWSh9k/r6DsPPd9gH2UT/GQoT/Vf0qOPAOYPD9OU4xS2fgoG1i0M
	 hmlW7thmpz/J68MFYrlSi4e9sRZvZri94cKmVbdI5Yazu44LwZvSuDqv64ljy8blztw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686599;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xD3KPnwD/sbcG7Mx/2T1z1lZrdZ1SJUyRC4vl59ZfdY=;
	b=dOFqwlG/cPvZH+/2hnETo9pNETeEau9969mNe9+kN5F4WgV0o3qX3SgoN5aM69LBMcJb
	 AslGE+77w/bvpjSRAzHp2IhGWvLP16g/wE+CJjcjHZvZQp8i+n1YU9GENUM6yKVaUwOal
	 p3Rg1LdFpH2x6NvBJvwFgJ8Sa6olm0vyUL5+jLtysBG5m0dzak5IPsfhWvE2AYqN1sra0
	 G5kPdYm4HHswkTlaeDMMSlMCq2faf+ePgS9RbP6lKPyp+btHiGcSGqEdJdWewz67cBWdl
	 +bqbirgorL0GA1XTJTi9Rg/m5oj4cTdkfG3E4Olp+Ay6aXSjzsm27aS50Ut7OAdswxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QC+7TUQp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622F3606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QC+7TUQp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76CA51F000D9;
	Sat, 19 Dec 2026 13:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686599;
	bh=xD3KPnwD/sbcG7Mx/2T1z1lZrdZ1SJUyRC4vl59ZfdY=;
	h=Subject:To:Cc:From:Date;
	b=QC+7TUQpdegAeZATzDhkyAy4uiK6Btaf/f4ArxcSjHGNV8mLhABmNz22GFipeWbkp
	 FqsUzZfD2d54+Oy86wUSNnw6qrot13ZqKXNuLFScHFVEwY7WeS/cVBCPYMl59D3SsF
	 eZR4BwpM9JygBsZvMtClK8N1F/FPk0/VtIOy/aiM=
Subject: FAILED: patch "[PATCH] fsverity: Hold inode lock while building the Merkle tree" failed to apply to 6.18-stable tree
To: ebiggers@kernel.org,aalbersh@kernel.org,hch@lst.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:16:36 +0100
Message-ID: <2026121935-cartridge-refund-9a63@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x dd909128b1cd7866516c8e1874f849d2d441a0bb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121935-cartridge-refund-9a63@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From dd909128b1cd7866516c8e1874f849d2d441a0bb Mon Sep 17 00:00:00 2001
From: Eric Biggers <ebiggers@kernel.org>
Date: Wed, 9 Dec 2026 15:17:45 -0800
Subject: [PATCH] fsverity: Hold inode lock while building the Merkle tree

FS_IOC_ENABLE_VERITY drops i_rwsem while building the Merkle tree,
relying on deny_write_access() to keep the file from changing.

However, that doesn't exclude operations that take i_rwsem without
needing a writable fd.  Some of these are available to the file owner
(or, in the case of F2FS_IOC_SET_PIN_FILE, to anyone who can open the
file) and interfere with enabling verity:

- On ext4, clearing EXT4_EXTENTS_FL on a small file converts it to
  indirect block mapping.  Yet, enabling verity still completes.  The
  next time the inode is loaded, EXT4_ERROR_INODE() is called, which can
  remount the filesystem read-only or panic.

- On f2fs, F2FS_COMPR_FL or F2FS_IOC_SET_PIN_FILE can be set on a file
  that has no blocks allocated yet.  That flips its compression or
  pinning state while the Merkle tree is being written.

Also, ext4 and f2fs write the Merkle tree using buffered writes to the
pagecache.  That isn't safe without i_rwsem; e.g., concurrently changing
EXT4_JOURNAL_DATA_FL can corrupt the journal or the tree.

Fix this by holding i_rwsem from ->begin_enable_verity() through
->end_enable_verity().

Since ->read_iter() takes i_rwsem for read for O_DIRECT on ext4 and
btrfs, read the file data using filemap_read() instead of
__kernel_read().  Note: a side effect is that these internal reads no
longer generate fsnotify access events or count towards I/O stats.

This reverses the original decision not to hold i_rwsem during the
build.  chmod, chown, unlink, O_DIRECT reads, etc. on the file will now
wait -- possibly long enough to trigger hung task warnings on very large
files.  That risk is accepted: correctness requires the lock, and
enabling verity is rare and normally done on files not otherwise in use.

A concurrent FS_IOC_ENABLE_VERITY on the same file no longer fails with
EBUSY, but rather waits on the lock (killably) then fails with EEXIST
(or continues on, if the first call failed).  This breaks xfstest
generic/572, which tests the EBUSY case and will need to be updated; it
isn't known to break any real users.  The now-unreachable EBUSY checks
in the filesystems will be removed by later commits.

Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Link: https://patch.msgid.link/20261209231745.53819-1-ebiggers@kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index e5d38439bf58..0c6b58f66f38 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -153,7 +153,12 @@ FS_IOC_ENABLE_VERITY causes the filesystem to build a Merkle tree for
 the file and persist it to a filesystem-specific location associated
 with the file, then mark the file as a verity file.  This ioctl may
 take a long time to execute on large files, and it is interruptible by
-fatal signals.
+fatal signals.  The inode lock is held for the duration, so other
+operations on the file that need it (e.g. chmod, chown, unlink, and
+direct I/O reads) will wait until the ioctl finishes.  This includes a
+concurrent FS_IOC_ENABLE_VERITY on the same file, which waits and then
+fails with EEXIST if the first one succeeded.  (Older kernels instead
+fail immediately with EBUSY in this case.)
 
 FS_IOC_ENABLE_VERITY checks for write access to the inode.  However,
 it must be executed on an O_RDONLY file descriptor and no processes
@@ -172,7 +177,6 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the builtin signature is malformed
-- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EFBIG``: the file is too large to enable verity on
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index fe8493280b77..364a1d61bc7a 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -11,6 +11,7 @@
 #include <linux/mount.h>
 #include <linux/sched/signal.h>
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 
 struct block_buffer {
 	u32 filled;
@@ -26,8 +27,8 @@ static int hash_one_block(const struct merkle_tree_params *params,
 
 	/*
 	 * Safety check to prevent a buffer overflow in case of a filesystem bug
-	 * that allows the file size to change despite deny_write_access(), or a
-	 * bug in the Merkle tree logic itself
+	 * that allows the file size to change despite deny_write_access() and
+	 * i_rwsem being held, or a bug in the Merkle tree logic itself
 	 */
 	if (WARN_ON_ONCE(next->is_root_hash && next->filled != 0))
 		return -EINVAL;
@@ -59,6 +60,30 @@ static int write_merkle_tree_block(struct file *file, const u8 *buf,
 	return err;
 }
 
+/*
+ * Read file data directly from the pagecache.  ->read_iter() can't be used,
+ * since i_rwsem is already held for write and some ->read_iter()
+ * implementations (e.g. O_DIRECT on ext4 and btrfs) take it for read.  Clear
+ * ki_flags so that IOCB_DIRECT etc. aren't inherited from @filp; this is always
+ * a pagecache read.
+ */
+static ssize_t read_data_block(struct file *filp, void *buf, size_t count,
+			       loff_t pos)
+{
+	struct kvec iov = {
+		.iov_base = buf,
+		.iov_len = count,
+	};
+	struct kiocb kiocb;
+	struct iov_iter iter;
+
+	init_sync_kiocb(&kiocb, filp);
+	kiocb.ki_flags = 0;
+	kiocb.ki_pos = pos;
+	iov_iter_kvec(&iter, ITER_DEST, &iov, 1, count);
+	return filemap_read(&kiocb, &iter, 0);
+}
+
 /*
  * Build the Merkle tree for the given file using the given parameters, and
  * return the root hash in @root_hash.
@@ -108,12 +133,11 @@ static int build_merkle_tree(struct file *filp,
 	/* Hash each data block, also hashing the tree blocks as they fill up */
 	for (offset = 0; offset < data_size; offset += params->block_size) {
 		ssize_t bytes_read;
-		loff_t pos = offset;
 
 		buffers[-1].filled = min_t(u64, params->block_size,
 					   data_size - offset);
-		bytes_read = __kernel_read(filp, buffers[-1].data,
-					   buffers[-1].filled, &pos);
+		bytes_read = read_data_block(filp, buffers[-1].data,
+					     buffers[-1].filled, offset);
 		if (bytes_read < 0) {
 			err = bytes_read;
 			fsverity_err(inode, "Error %d reading file data", err);
@@ -228,27 +252,25 @@ static int enable_verity(struct file *filp,
 	trace_fsverity_enable(inode, &params);
 
 	/*
-	 * Start enabling verity on this file, serialized by the inode lock.
-	 * Fail if verity is already enabled or is already being enabled.
+	 * Hold the inode lock continuously from ->begin_enable_verity() through
+	 * ->end_enable_verity().  This serializes concurrent enables, and it
+	 * excludes operations that deny_write_access() doesn't, i.e. ones that
+	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
+	 * It's also required because ->write_merkle_tree_block() may do
+	 * buffered writes to the pagecache.
 	 */
-	inode_lock(inode);
-	if (IS_VERITY(inode))
-		err = -EEXIST;
-	else
-		err = vops->begin_enable_verity(filp);
-	inode_unlock(inode);
+	err = inode_lock_killable(inode);
 	if (err)
 		goto out;
+	if (IS_VERITY(inode)) {
+		err = -EEXIST;
+		goto out_unlock;
+	}
+	err = vops->begin_enable_verity(filp);
+	if (err)
+		goto out_unlock;
 
-	/*
-	 * Build the Merkle tree.  Don't hold the inode lock during this, since
-	 * on huge files this may take a very long time and we don't want to
-	 * force unrelated syscalls like chown() to block forever.  We don't
-	 * need the inode lock here because deny_write_access() already prevents
-	 * the file from being written to or truncated, and we still serialize
-	 * ->begin_enable_verity() and ->end_enable_verity() using the inode
-	 * lock and only allow one process to be here at a time on a given file.
-	 */
+	/* Build the Merkle tree. */
 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
 	err = build_merkle_tree(filp, &params, desc->root_hash);
 	if (err) {
@@ -285,13 +307,8 @@ static int enable_verity(struct file *filp,
 		goto rollback;
 	}
 
-	/*
-	 * Tell the filesystem to finish enabling verity on the file.
-	 * Serialized with ->begin_enable_verity() by the inode lock.
-	 */
-	inode_lock(inode);
+	/* Tell the filesystem to finish enabling verity on the file. */
 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
-	inode_unlock(inode);
 	if (err) {
 		fsverity_err(inode, "%ps() failed with err %d",
 			     vops->end_enable_verity, err);
@@ -300,7 +317,9 @@ static int enable_verity(struct file *filp,
 	} else if (WARN_ON_ONCE(!IS_VERITY(inode))) {
 		fsverity_remove_info(vi);
 		err = -EINVAL;
-	} else {
+	}
+	inode_unlock(inode);
+	if (!err) {
 		/*
 		 * Now that verity is enabled, report the signature (if any) to
 		 * LSMs.  We tolerate that a process racing with this ioctl can
@@ -315,8 +334,8 @@ static int enable_verity(struct file *filp,
 	return err;
 
 rollback:
-	inode_lock(inode);
 	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
+out_unlock:
 	inode_unlock(inode);
 	goto out;
 }
@@ -367,8 +386,8 @@ int fsverity_ioctl_enable(struct file *filp, const void __user *uarg)
 	if (err)
 		return err;
 	/*
-	 * __kernel_read() is used while building the Merkle tree.  So, we can't
-	 * allow file descriptors that were opened for ioctl access only, using
+	 * We need to read the file data while building the Merkle tree, so
+	 * reject file descriptors that were opened for ioctl access only using
 	 * the special nonstandard access mode 3.  O_RDONLY only, please!
 	 */
 	if (!(filp->f_mode & FMODE_READ))
diff --git a/include/linux/fsverity.h b/include/linux/fsverity.h
index 61fe96ccdff6..087a9855a64a 100644
--- a/include/linux/fsverity.h
+++ b/include/linux/fsverity.h
@@ -36,8 +36,7 @@ struct fsverity_operations {
 	 * @filp: a readonly file descriptor for the file
 	 *
 	 * The filesystem must do any needed filesystem-specific preparations
-	 * for enabling verity, e.g. evicting inline data.  It also must return
-	 * -EBUSY if verity is already being enabled on the given file.
+	 * for enabling verity, e.g. evicting inline data.
 	 *
 	 * i_rwsem is held for write.
 	 *
@@ -62,8 +61,8 @@ struct fsverity_operations {
 	 * the on-disk inode.  Finally, on success (only when rollback is no
 	 * longer possible!) it must set S_VERITY in the VFS inode.
 	 *
-	 * i_rwsem is held for write, but it may have been dropped between
-	 * ->begin_enable_verity() and ->end_enable_verity().
+	 * i_rwsem is held for write continuously from ->begin_enable_verity()
+	 * through ->end_enable_verity().
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */
@@ -130,7 +129,7 @@ struct fsverity_operations {
 	 * @digest_size: size of zero_digest, in bytes
 	 *
 	 * This is only called between ->begin_enable_verity() and
-	 * ->end_enable_verity().
+	 * ->end_enable_verity(), with i_rwsem held for write.
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */

