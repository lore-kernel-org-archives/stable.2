Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387339;
	b=aGoZHisgr98t1Q8xegsLoNiYgztA+bKJ37DRwYG6DpSAhNI/DPsDAtTcutCVUHsxjDrz
	 yIERIqIefFlXiUA+EsL69MOqyDUNXJezmuGqIHk9ixYowFdHNzeRfFLa0Mto1G4rQNlCE
	 H5hD3ympZMgBw7svYBCXfVY7WsBOc6Wohu09yt3dzOiXTMMIMKRDoQXoh1ZjoKeqzxyh3
	 kyxQrh0S60keixKj/Xc+c8obnUO/vpbd01xJT14rj0Woe+gnu2kQtCG2bjCFaSrZSWqEL
	 6U/CbfhWp9ytAwVxwIUeWvUpmCNZwfB+O8xk08yU+C2r9Z+MpejQqd3L/5JXoAn37/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zRU8J/bUPGgJMhBCVsWm3ILT1375QIHFCZN9+GvH1fQ=;
	b=z6jnxgvYWb+Y3nTl1aPunRuHSq77qRLomzubh5FTivWm8dZ8XXr452LEBcrfMMAi4Kfd
	 6RPCZQkKia6v+QRlNEQ52aAWHEYqIQcEBJzL09oNLMfhYV7phbdUw2/ahR9Ay9xAD8vB4
	 dXtWF4Rm7sr3BxWUCcvoezTfNQ5cuwOqJJ+90PyVrKIpdXJ4DrcfXw+yFMhHRNT0HkYi6
	 6XxxegnwzOc7z/cgLwSgh4QYQrSQj1xYJuDBWPPGSMZcP0dfyeY9CDBfv6LjUDdXg6yax
	 sBxt94M2e5CmBwq9nKARKLK9ZVtImd+H5WEucdIxwSrMXRSZGtC9nkuLQTaBuPXkFNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gj8TTnlp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C85606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gj8TTnlp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231F61F00936;
	Wed, 16 Dec 2026 02:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387339;
	bh=zRU8J/bUPGgJMhBCVsWm3ILT1375QIHFCZN9+GvH1fQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gj8TTnlpa56qSSEGsm9qLNHSISFD62TYpXtCIrLdEp4e0jY8O7CLmCEEhtjh60tW6
	 nOCEWLwCGC+W6g2DK6REsCMKeVfDc2gCozTpywdokUtq2gr5RzoLgS1tK3S7obhhGw
	 4Tyg5mXng4M+tCsVnxhZADkITvGHf3J/rvDZC+fLJq4iESUkLw76ncKMGgpBpLRatk
	 xIudNdS2xUBYBQCspxlz9FDM8BqXJnYSNmbyN9hKsQSsh+Mz3NrQsVJi2uOE+7vke6
	 zm8XcgWeoYZZgZg8SZ8uDEMg1CTcG/87mw54iigDZcO+4DKd7n4z6XCsb4D7jJpauW
	 Jo89ub8ou2tUw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] fuse: don't truncate under a shared inode lock in fuse_direct_IO()
Date: Tue, 15 Dec 2026 21:15:38 -0500
Message-ID: <20261216021512.1534087-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121517-captivity-gurgle-853b@gregkh>
References: <2026121517-captivity-gurgle-853b@gregkh>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit 19a98978259e6b447d1eb2eaba35d897762b4ab5 ]

On a failed write fuse_direct_IO() rolls back the i_size extension done
by a partially completed extending write.

	/* For extending writes we already hold exclusive lock */
	if (ret < 0 && offset + count > i_size)
		fuse_do_truncate(file);

The comment states the safety argument: if the write extends past EOF,
then fuse_dio_lock() must have taken the inode lock exclusively, so
fuse_do_truncate() -> fuse_do_setattr() -> fuse_set_nowrite() is
serialized against other truncates.

That argument does not hold, because the two sides test different
snapshots of i_size.  fuse_dio_wr_exclusive_lock() decides on the lock
mode using fuse_io_past_eof(), and fuse_direct_IO() re-reads
i_size_read() afterwards.  i_size is not protected by the inode lock in
fuse, only by fi->lock, so it can shrink in between.

Fix this by only rolling back when the inode lock is held exclusively,
which is what fuse_do_truncate() requires.  Pass that down from
fuse_direct_write_iter(), which already knows; the ->direct_IO instance
is only reached for writes through generic_file_direct_write() from
fuse_cache_write_iter(), which always holds the lock exclusively.  It is
also reached for reads from generic_file_read_iter() with no inode lock
held at all, but the rollback is write-only, so the flag is ignored
there.

Skipping the rollback in the shared case is correct: the write was
non-extending when the lock mode was decided, so there is nothing to roll
back.  Should a concurrent shrink have left i_size larger than the
server's size, fuse_invalidate_attr_mask(FUSE_STATX_MODSIZE) has already
been called and the next getattr resyncs it.

Fixes: 153524053bbb ("fuse: allow non-extending parallel direct writes on the same file")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-dd214614-11a0-4836-a4f8-d013da3d86b7
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: Passed exclusive_lock instead of exclusive to __fuse_direct_IO() because locking is handled inline. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/file.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 08af302b712b6..086f0e95bb693 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1615,14 +1615,15 @@ static ssize_t __fuse_direct_read(struct fuse_io_priv *io,
 	return res;
 }
 
-static ssize_t fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter);
+static ssize_t __fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter,
+				bool exclusive);
 
 static ssize_t fuse_direct_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	ssize_t res;
 
 	if (!is_sync_kiocb(iocb) && iocb->ki_flags & IOCB_DIRECT) {
-		res = fuse_direct_IO(iocb, to);
+		res = __fuse_direct_IO(iocb, to, true);
 	} else {
 		struct fuse_io_priv io = FUSE_IO_PRIV_SYNC(iocb);
 
@@ -1678,7 +1679,7 @@ static ssize_t fuse_direct_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	res = generic_write_checks(iocb, from);
 	if (res > 0) {
 		if (!is_sync_kiocb(iocb) && iocb->ki_flags & IOCB_DIRECT) {
-			res = fuse_direct_IO(iocb, from);
+			res = __fuse_direct_IO(iocb, from, exclusive_lock);
 		} else {
 			res = fuse_direct_io(&io, from, &iocb->ki_pos,
 					     FUSE_DIO_WRITE);
@@ -2972,8 +2973,13 @@ static inline loff_t fuse_round_up(struct fuse_conn *fc, loff_t off)
 	return round_up(off, fc->max_pages << PAGE_SHIFT);
 }
 
+/*
+ * @exclusive tells whether the inode lock is held exclusively.  Only then is
+ * it allowed to truncate the file in the error path below.  It is only looked
+ * at for writes, so read callers may pass anything.
+ */
 static ssize_t
-fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
+__fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter, bool exclusive)
 {
 	DECLARE_COMPLETION_ONSTACK(wait);
 	ssize_t ret = 0;
@@ -3060,14 +3066,31 @@ fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
 
 	if (iov_iter_rw(iter) == WRITE) {
 		fuse_write_update_attr(inode, pos, ret);
-		/* For extending writes we already hold exclusive lock */
-		if (ret < 0 && offset + count > i_size)
+		/*
+		 * Rolling back a failed extending write needs the exclusive
+		 * inode lock.  The i_size read above may have raced with a
+		 * concurrent shrink by the server, in which case this is not
+		 * an extending write after all and there's nothing to roll
+		 * back; the attributes were invalidated above anyway.
+		 */
+		if (exclusive && ret < 0 && offset + count > i_size)
 			fuse_do_truncate(file);
 	}
 
 	return ret;
 }
 
+/*
+ * Writes only get here through generic_file_direct_write(), which is always
+ * invoked with the inode lock held exclusively.  Reads also get here from
+ * generic_file_read_iter() without any inode lock, but @exclusive is not
+ * looked at in that case.
+ */
+static ssize_t fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
+{
+	return __fuse_direct_IO(iocb, iter, true);
+}
+
 static int fuse_writeback_range(struct inode *inode, loff_t start, loff_t end)
 {
 	int err = filemap_write_and_wait_range(inode->i_mapping, start, LLONG_MAX);
-- 
2.53.0

