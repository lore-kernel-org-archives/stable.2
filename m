Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703764;
	b=N5ADje1qEHdHUIc6FS71s/KrRb5SC6+XoTpDhNYwbCWdpMN9/HM1hPCTCyt5vQKPoQuI
	 sgoPYsT+dUhZ+31rvzATL7jUeNOZgB8GKiVr64Qa6mlyHII7IAbzRMnVtZMCskGd7hikk
	 /08QUKBALCERpoJhZm5pvICuBcIqKKCbRPdmijOFd0EhQ48zubZD3rCewPqaA8ZGwsAux
	 K+i2SzgluVArPmFAKgyKoMrWCnh6TBWqWOpA4pYUMi8M8ktLzEn+wx8jXFNitKzjyu5+T
	 BqFADHWKepSpTBu20yQ9zOhB+9XSMFOtssD4le7LEnLJGNNCgorq6PDc71qmq+c19aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wCnXi8rn/g+T0n4hQDAKkCaJT7j8wVyljK7JDV7S850=;
	b=WCyvgoqSPQeT0e8XELFZYu5nIy9SOLFNfKAfbde9R6QxIZ/Dob/eTHYst8fr7xmfXAsr
	 OcrFlDsjLMLM6idsZsdtSkaSrWjFUpOAGRY/p4IUfqho/RfbVaCbigQVHAibtnoFBCXjA
	 c1973wQ+fn4U8wUcs44tPPdRRZCArcKDMJY4tx8vOlVUtnYIjaX9h9suhR/7CSIvNWJFG
	 rYBQUtOekAJ2GLS8IkPyaf9WHMaPfjUkS/tB/2VZd+3f3NsTXIcwEh2QUS+qEopatRryb
	 HnbN+Sv2aaLNrZb42ysd+Jq7GkaFgYsfBqz1R8zKAu77MI8qC1UwWWLAQGYVYvGN3Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+I2Wsby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB03B606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+I2Wsby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062B41F000D9;
	Sat, 19 Dec 2026 18:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703764;
	bh=wCnXi8rn/g+T0n4hQDAKkCaJT7j8wVyljK7JDV7S850=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U+I2WsbycnDaA3hoJy1Q0V0tNHH50IQX5eQhdSgaZL2EouYl/W4VDKwkIPG588aLR
	 X6l8hKJ2fuV4wKJKiV1DkEnTUbnBjGrATXms7xS2287jJrNdSe6qnvgn/bsFhWbpz1
	 YPrBUSzpHQPECKcR3J3bEotoKkb2xG2vSZKWlsqJa6MP+nHV7aqzIygbDvJVvwqIi9
	 cu3FbboLspfpYtL4ba1OPfsDawyZU4rMU9GG8IH/ADs0fVXJUC/YEiiUw5p+aUi8qI
	 4gkFJuVoMZTDBcxbtI7/Xzk13jcH1jlh0psxWpOMYZ2tKrk9ERKKGztuqqXdO4rsun
	 jXdh584aXvW0g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] fsverity: Hold inode lock while building the Merkle tree
Date: Sat, 19 Dec 2026 13:09:22 -0500
Message-ID: <20261219180848.768423-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121939-undertow-curator-e894@gregkh>
References: <2026121939-undertow-curator-e894@gregkh>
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

From: Eric Biggers <ebiggers@kernel.org>

[ Upstream commit dd909128b1cd7866516c8e1874f849d2d441a0bb ]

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
[ sashal: replaced unavailable inode_lock_killable() with down_write_killable(&inode->i_rwsem) ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/filesystems/fsverity.rst |  8 ++-
 fs/verity/enable.c                     | 77 ++++++++++++++------------
 include/linux/fsverity.h               |  9 ++-
 3 files changed, 53 insertions(+), 41 deletions(-)

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index dab77d92e5903..a62fd23abdf54 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -143,7 +143,12 @@ FS_IOC_ENABLE_VERITY causes the filesystem to build a Merkle tree for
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
@@ -162,7 +167,6 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the builtin signature is malformed
-- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EFBIG``: the file is too large to enable verity on
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index c284f46d1b535..9d2d427fc5852 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -11,6 +11,7 @@
 #include <linux/mount.h>
 #include <linux/sched/signal.h>
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 
 struct block_buffer {
 	u32 filled;
@@ -28,8 +29,8 @@ static int hash_one_block(struct inode *inode,
 
 	/*
 	 * Safety check to prevent a buffer overflow in case of a filesystem bug
-	 * that allows the file size to change despite deny_write_access(), or a
-	 * bug in the Merkle tree logic itself
+	 * that allows the file size to change despite deny_write_access() and
+	 * i_rwsem being held, or a bug in the Merkle tree logic itself
 	 */
 	if (WARN_ON_ONCE(next->is_root_hash && next->filled != 0))
 		return -EINVAL;
@@ -109,13 +110,28 @@ static int build_merkle_tree(struct file *filp,
 
 	/* Hash each data block, also hashing the tree blocks as they fill up */
 	for (offset = 0; offset < data_size; offset += params->block_size) {
+		struct kvec iov;
+		struct kiocb kiocb;
+		struct iov_iter iter;
 		ssize_t bytes_read;
-		loff_t pos = offset;
 
 		buffers[-1].filled = min_t(u64, params->block_size,
 					   data_size - offset);
-		bytes_read = __kernel_read(filp, buffers[-1].data,
-					   buffers[-1].filled, &pos);
+
+		/*
+		 * Read file data directly from the pagecache.  ->read_iter()
+		 * can't be used, since i_rwsem is already held for write and
+		 * some ->read_iter() implementations (e.g. O_DIRECT on ext4
+		 * and btrfs) take it for read.  Clear ki_flags so that
+		 * IOCB_DIRECT etc. aren't inherited from filp.
+		 */
+		iov.iov_base = buffers[-1].data;
+		iov.iov_len = buffers[-1].filled;
+		init_sync_kiocb(&kiocb, filp);
+		kiocb.ki_flags = 0;
+		kiocb.ki_pos = offset;
+		iov_iter_kvec(&iter, ITER_DEST, &iov, 1, iov.iov_len);
+		bytes_read = filemap_read(&kiocb, &iter, 0);
 		if (bytes_read < 0) {
 			err = bytes_read;
 			fsverity_err(inode, "Error %d reading file data", err);
@@ -228,27 +244,25 @@ static int enable_verity(struct file *filp,
 		goto out;
 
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
+	err = down_write_killable(&inode->i_rwsem);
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
@@ -269,13 +283,8 @@ static int enable_verity(struct file *filp,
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
@@ -283,9 +292,9 @@ static int enable_verity(struct file *filp,
 	} else if (WARN_ON_ONCE(!IS_VERITY(inode))) {
 		err = -EINVAL;
 		fsverity_free_info(vi);
-	} else {
-		/* Successfully enabled verity */
-
+	}
+	inode_unlock(inode);
+	if (!err) {
 		/*
 		 * Readers can start using ->i_verity_info immediately, so it
 		 * can't be rolled back once set.  So don't set it until just
@@ -299,8 +308,8 @@ static int enable_verity(struct file *filp,
 	return err;
 
 rollback:
-	inode_lock(inode);
 	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
+out_unlock:
 	inode_unlock(inode);
 	goto out;
 }
@@ -351,8 +360,8 @@ int fsverity_ioctl_enable(struct file *filp, const void __user *uarg)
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
index 139a6f5c62171..54f16aae44356 100644
--- a/include/linux/fsverity.h
+++ b/include/linux/fsverity.h
@@ -35,8 +35,7 @@ struct fsverity_operations {
 	 * @filp: a readonly file descriptor for the file
 	 *
 	 * The filesystem must do any needed filesystem-specific preparations
-	 * for enabling verity, e.g. evicting inline data.  It also must return
-	 * -EBUSY if verity is already being enabled on the given file.
+	 * for enabling verity, e.g. evicting inline data.
 	 *
 	 * i_rwsem is held for write.
 	 *
@@ -59,8 +58,8 @@ struct fsverity_operations {
 	 * inode, e.g. setting a bit in the on-disk inode.  The filesystem is
 	 * also responsible for setting the S_VERITY flag in the VFS inode.
 	 *
-	 * i_rwsem is held for write, but it may have been dropped between
-	 * ->begin_enable_verity() and ->end_enable_verity().
+	 * i_rwsem is held for write continuously from ->begin_enable_verity()
+	 * through ->end_enable_verity().
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */
@@ -114,7 +113,7 @@ struct fsverity_operations {
 	 * @size: the Merkle tree block size (in bytes)
 	 *
 	 * This is only called between ->begin_enable_verity() and
-	 * ->end_enable_verity().
+	 * ->end_enable_verity(), with i_rwsem held for write.
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */
-- 
2.53.0

