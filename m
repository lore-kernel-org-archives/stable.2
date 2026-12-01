Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123338;
	b=qv/nasB3SqRw7Y+KCNGYZ7F1n42PzA37tBNHdU5bGpYNE7cqvEXhidKq95Ecg6cy5uBM
	 V5xvzQinFC1WwSQ8ixQvWULfBBfsq3k9JxL3WFMXPks2YP6euKMMh3imZ7i7Ba27mj9A5
	 oYI3xgEoMdQsw0nsMMD5zv17bKDXxm74oRHFWZC10X2i+ukT9Viiw6yaloK3rJQ1JyJRr
	 W3liyaYriQyIfQsoOdnBlSQt9uwsY2lRKxcup0s8ChVMTjW4IvofGwARKaCQITyDTaPYR
	 1rfKXK1+/maXa/3ybeFy2skRylCOoUmTMPRRgMflskl1yojE+dn7LXSEo1DUk4F6xDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=STTVNH8j8GVHQ6CK4Up0uefpVa3ap/twHcgKtODMDug=;
	b=MLiD9qfothkFYtk2rklEGTfEsJMxqq5r1ku4okVh+oyx6kqwdm7jwQPAdms/HDUqe68U
	 jd4XFxV9yW2Nq6wydHFOFHwpRZHeynXE0xq7dV9CPQD51Wu/uJhYHJEMhvg6P48Wm27Rs
	 6cdkS6HLrJIFVFEcq5EnZuKIgzWP7o7gmNS6rXKOGHrlqZtQBD23KmQyTVgwzb2QQBNeL
	 V/28wDYDPr3QxuPB3apYE4jlzY3eeB064gc2n0Ekln31iH3eYxCCko+DlKyL7GIyn7hAT
	 OxDg2K6E/ChMGTFghtE70AJvkbkvkSLBwG/iDQgSt53qHYDE+ouQYtV7NAcHNV3OoAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrrHOHzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1B3606A684;
	Tue,  1 Dec 2026 11:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrrHOHzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57D911F0089C;
	Tue,  1 Dec 2026 11:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123337;
	bh=STTVNH8j8GVHQ6CK4Up0uefpVa3ap/twHcgKtODMDug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YrrHOHzX5fBQwqgESrtxAUAXvhjqZPq8exbOt98V9mtEC/4zdjM6nKQmoqO2jOfV/
	 ljH4cCxe4KxX3Qmh+eyp9PeidZBWpS8krx2iBsUTpaUm4tKOpxq9bk0PuLOMS6oy+b
	 HCZbDMl6trA7T2zz5ll5WqIFzBhpavSU3Pl84aNm46V3x7GzPbIaHEpIwqqzamn6sN
	 v1WdsDUAGa4CAx8IC6XeRu465/dafzmLMCdF6/rJ9lVAN/lMEMTHFJ+zS+gYpm2gp2
	 YAlcUupbnE9ChEEYxgz2EXW26giyoC1bGyXV7RYYLb4Fi4JYkXYx4DA6L09eo/OU0V
	 Ql2fPNNIaASrA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	Daeho Jeong <daehojeong@google.com>
Subject: [PATCH 6/6] f2fs: atomic: fix to disallow shrinking atomic file via truncate
Date: Tue,  1 Dec 2026 11:08:48 +0000
Message-ID: <20261201110842.1825797-12-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201110842.1825797-7-chao@kernel.org>
References: <20261201110842.1825797-7-chao@kernel.org>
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

In f2fs_setattr(), truncating an atomic file to a smaller or the same size
calls f2fs_truncate() on the original inode, which can't be rolled back by
aborting the atomic write:

1. It zeroes and dirties the partial last block via the original inode,
   while the folio may hold uncommitted data and have lost its atomic flag
   after it was written back to the COW inode, and it frees committed
   blocks beyond the new size:

   write 10000 bytes of 0x41, fsync       committed data
   ioctl(F2FS_IOC_START_ATOMIC_WRITE)
   pwrite(904 bytes of 0x55, 4096)        uncommitted data
   sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
   ftruncate(5000)
   sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
   ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)

   After the abort, the original file has 904 bytes of aborted 0x55, and
   one 4KB block of zeroes, w/ 4KB or 16KB blocks.

2. In atomic replace mode, i_size only covers the new data, so even
   truncating to the current i_size frees committed data:

   write 512KB, fsync                     committed blocks 0..127
   ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size = 0
   pwrite(0, 100000)                      written to COW inode
   ftruncate(100000)                      frees committed blocks 25..127
   ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)

   After the abort, 103 of 128 blocks of the original file are zeroes,
   w/ 4KB blocks.

SQLite, the major user of atomic write, never shrinks the database file
in an atomic write, it only shrinks it after commit. So let's return
-EOPNOTSUPP for shrinking an atomic file, as commit 06dfe4a7eb69 ("f2fs:
disallow mmap write and data-modifying fallocate on atomic files") does
for FALLOC_FL_PUNCH_HOLE and FALLOC_FL_COLLAPSE_RANGE, and skip
f2fs_truncate() when truncating it to its current size. Extending an
atomic file is still allowed. Then ftruncate() returns -EOPNOTSUPP in 1.,
and the original data is intact in both cases.

Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@vger.kernel.org
Cc: Daeho Jeong <daehojeong@google.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 5ad772a41f9b..fcf326e3d19b 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 				F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_SEC(sbi))))
 				return -EINVAL;
 		}
+
+		/*
+		 * Shrinking an atomic file would change the original inode,
+		 * which can't be rolled back by abort, as for fallocate().
+		 */
+		if (f2fs_is_atomic_file(inode) &&
+		    attr->ia_size < i_size_read(inode))
+			return -EOPNOTSUPP;
 	}
 
 	if (is_quota_modification(idmap, inode, attr)) {
@@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		}
 		truncate_setsize(inode, attr->ia_size);
 
-		if (attr->ia_size <= old_size)
+		/*
+		 * Nothing to truncate for an atomic file w/ the same size, and
+		 * f2fs_truncate() would change the original inode.
+		 */
+		if (attr->ia_size < old_size ||
+		    (attr->ia_size == old_size && !f2fs_is_atomic_file(inode)))
 			err = f2fs_truncate(inode);
 		/*
 		 * do not trim all blocks after i_size if target size is
-- 
2.49.0

