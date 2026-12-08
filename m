Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720308;
	b=k9DoSTI43BJrc/8Ntnfx29P3ZflP0j2wqU4Bk77khejcF12ksJss3CUyCNj6DZFmqNEW
	 1JiKI47XSg1gXtuCPLKNxwfPTT0hpy9oWl1vZjw3mJ2PTHyaPrpLZVMeBa1uw+EmBVN02
	 oN1i1PgTDLg9fimu9MWZXkO7MSE0Mg/A0XVc+VwGm0HiOZFFKi+tqIaQL1mB+j4mbWdkD
	 nLHIRQ3AqaW96qwXic+pdR1Mo8L1kiBSmjAK6b3o+p359wPQHBgUzQ2QONt3W52ZZGOvN
	 YkURzpmeYWxI801XIMNhmTn3ZIuPXSKhWrxBOXV1LKEH0Y/Sw7HYBaR5c1rKcZKSOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vb6X1DvNa4+SltOne5I1KRsgpq4+JdtCieRiIX3Q9+4=;
	b=Joaf16bSryo66Ta2Zc3denLnN7BkEmgUf685sP5xh8bORdC7+nqwU9/n7V078Z6gR3sP
	 SuJEuDx1KRhhU8cBDNGtws7WvJgXAczgppPNYRMnGBeBi2ENwwOl1bTBFbVHWNHjdXBCY
	 e/lr5S5obQIxXCLRzFKwYoFOcrYtYaTXQISISL/+6UlzQLSrjYbd/PU9IlUh4n7D8wG55
	 jAKBrG2deCwQLu0+hbq1QMSdPRv3pGuSCvaEOuujq8C4ruN/6XG8OutzaOqnBHRXnLo+q
	 3LNBtt702GFZ/LMmkoOGHMkeZ33u1kM7A4SD8wPrfVDc/NyoCAqp0LqGBBwzEHOdC5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6K0OZb4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42342606A333;
	Tue,  8 Dec 2026 08:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6K0OZb4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6CD1F00A15;
	Tue,  8 Dec 2026 08:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720308;
	bh=Vb6X1DvNa4+SltOne5I1KRsgpq4+JdtCieRiIX3Q9+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d6K0OZb4piRqk5ayS96j/yfnR8ljJiZLO7EoVblIQCXfAb2DWzjZzteZJRbQePa/K
	 +q9KuoVPP8aiS1aryMfKZmu4Y675RID7yNyK/1WN61fGnMDQgAQMq6X4sq1mNGM+wC
	 17zQz/9tmvsdc3EAlfMu+k+qGdnYEWWphosm5HZ4GU9hHDR+lieJk2MN0xF3IiIl2N
	 fRoy7Giwj4bqSrGTy7Wim397lZJPRXD+uYiRxcGSu+V+AWMlI8BCy8J9/BrPzMoyWj
	 Yh19gvjSvOTZyWHCf1PNcnJcw7GP7ThSJ3pmvJXvT0q2KDxRz0Gpxe9MZ6d/G8xKWo
	 j5Ufs1F1c5uJA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	Daeho Jeong <daehojeong@google.com>
Subject: [PATCH v2 6/6] f2fs: atomic: fix to disallow shrinking atomic file via truncate
Date: Tue,  8 Dec 2026 08:58:20 +0000
Message-ID: <20261208085814.1779213-12-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
References: <20261208085814.1779213-7-chao@kernel.org>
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
Reviewed-by: Daeho Jeong <daehojeong@google.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- add RVB tag of Daeho.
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

