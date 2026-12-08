Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720307;
	b=MFLiYmdezM5H015PTilunqkgZ0P3pvKi9/+ChpS/0toTLB4b9t7xdhkOpFy2sM34DBvX
	 bwKlSLA8cyyNxtlgwt7TdmBmCDK7zZGLoiL3tJBXqmLOffPeelCSd5+YGI7b5gc0Ju5L7
	 vnLxUMCbY106gqCD7zaFejYtaEybfNzfs+U9XVeXH4kWNOOy5fvNZ6SZXDp35SOJnff2M
	 n8f+7ADV0eKof4k7EdGN1zuhyln9V/HjO2SFQqj/9w3jVyqNsHSoFhmdZhMqB5DHOp1Nw
	 6RD7/wDa4+wqpXWI8OZ5JbutyIuaMrXf6Cc8t1JiSUbNFPUhLDzSHM40CevOk3+h7sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bjl54rZI3ctmqgmWa3P/vFxSmqetjE8HfpSkzxmXUEY=;
	b=rBOC76644SvF5UsflBVCavhUqbgGO3lFi7qzrlbyXcGEjWXHOmwXafu7Ayc1u6Cfo7ul
	 DZolR0bEqTcke1SvY40hP8+0FSjHL6vRR2pGUhcMReTNichQCQb9oEhyh7IXky66OPrju
	 /F4XK+h1t++xHrzJJ/ekle6zVGF0wOJBjkEKyH7TgJfJhKp9VaJ34scNr/8/XUGRyyG+i
	 plmE3bIAK95LPLucEgTSpCz211BREYBjjrvsA0l4QgAQu8o+ZbqMl7Y9lSQZf9Oj0JOCL
	 z+NyiuH0JLmLYnRDRMBt1555P9lJ7FFEOPYHca4kWzjkdNvFs+2bP2DZ/116zidMjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhD62acn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235E7606A692;
	Tue,  8 Dec 2026 08:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhD62acn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B28711F00A07;
	Tue,  8 Dec 2026 08:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720306;
	bh=bjl54rZI3ctmqgmWa3P/vFxSmqetjE8HfpSkzxmXUEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AhD62acn+5eDHUTXfNqM8wFNaKJwtfArBnNftrIXeYm4MjkQ9ncD/wM9snQB19SZN
	 9UOL4vJgeX6GhfaXK9ZZJ1vnRaKG/WPlwN5Lhl8gZj2jAh114d12MGwczsYTpZohUL
	 yEQtUVoi0e7I/GQ6XhuKphu5b1fMN3wIEA9gLGo+dAzzD+teQBO2kQuF0uP53bO1BU
	 ExKKWWNzMzsPw7lqtZfKai9nZIE53h2PqT9Fe8VjOqFywdcV3a06bR1cWQFacq4GHx
	 vt4I05Sa4Exj8GRo8vR2tS/tyfxCVshSC/JdYy+B1elOuD98CFvz5BR/lAGbDyUslX
	 7zlQOe0BBOhnQ==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	Daeho Jeong <daehojeong@google.com>
Subject: [PATCH v2 5/6] f2fs: atomic: fix to keep committed data of atomic file in f2fs_write_failed()
Date: Tue,  8 Dec 2026 08:58:19 +0000
Message-ID: <20261208085814.1779213-11-chao@kernel.org>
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

With F2FS_IOC_START_ATOMIC_REPLACE, i_size of the original inode is set
to zero, and the old i_size is saved in fi->original_i_size. If a later
write past i_size fails in f2fs_write_begin(), f2fs_write_failed() will
truncate blocks of the original inode beyond i_size, i.e. committed data:

f2fs_ioc_start_atomic_write(truncate=true)
 original_i_size = 512KB, i_size = 0
pwrite(0, 100000)
 i_size = 100000, blocks are reserved in COW inode
pwrite(300000, 4096)
 f2fs_write_begin
  f2fs_filemap_get_folio                -ENOMEM
  f2fs_write_failed(inode, 304096)
   f2fs_truncate_blocks(inode, 100000)  frees committed blocks 25..127
f2fs_ioc_abort_atomic_write
 i_size = original_i_size (512KB)

Then, aborting the atomic write, or a crash before commit, leaves holes
in the original file, or loses the whole file if the failing write comes
first, while fsck.f2fs reports nothing.

Reproducer (4KB blocks):
  write 512KB to a file, fsync
  ioctl(fd, F2FS_IOC_START_ATOMIC_REPLACE)
  pwrite(fd, buf, 100000, 0)
  pwrite(fd, buf, 4096, 300000)  -> -ENOMEM w/ FAULT_PAGE_GET injected
  ioctl(fd, F2FS_IOC_ABORT_ATOMIC_WRITE)

Before: 103 of 128 blocks are zeroed, and freed on disk
After:  original data is intact

->write_begin() of an atomic write reserves blocks in the COW inode only,
and w/ commit "f2fs: atomic: fix to avoid preallocating blocks in
original inode for atomic file", f2fs_preallocate_blocks() doesn't
allocate blocks in the original inode either, so a failed atomic write
leaves nothing to truncate in the original inode. Truncating it can only
free committed data or blocks preallocated w/ FALLOC_FL_KEEP_SIZE, or
zero and dirty the partial block, which may hold uncommitted data, via
the original inode, and none of them can be rolled back by aborting the
atomic write.

So let's skip f2fs_truncate_blocks() for an atomic file in
f2fs_write_failed(). Regular files are not affected.

Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@vger.kernel.org
Suggested-by: Daeho Jeong <daehojeong@google.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- skip truncation for atomic file suggested by Daeho.
 fs/f2fs/data.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index aecedd3a4298..1aacf427e15a 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5168,7 +5168,12 @@ void f2fs_write_failed(struct inode *inode, loff_t to)
 		filemap_invalidate_lock(inode->i_mapping);
 
 		truncate_pagecache(inode, i_size);
-		f2fs_truncate_blocks(inode, i_size, true);
+		/*
+		 * Atomic write doesn't allocate blocks in the original inode,
+		 * which holds committed data, so don't truncate it.
+		 */
+		if (!f2fs_is_atomic_file(inode))
+			f2fs_truncate_blocks(inode, i_size, true);
 
 		filemap_invalidate_unlock(inode->i_mapping);
 		f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
-- 
2.49.0

