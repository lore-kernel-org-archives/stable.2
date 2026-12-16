Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387491;
	b=Ts3J7E2KMwD1WX3PFK+wciR8seBMWjZ5ii0I9jES+2hJ/7yCD90FfIME72y3TcSTs9yD
	 +3flTin0mbAI2T5a0XAZcI3X7NiK4Sqo6UO2nXGOyjWOluOI0fBFU0nVJt451EshQ3Kun
	 IsosckgBxB5kCkNFp15fH7uyqxwB6QAq7zv+pc5bqp/5Wf17mFVoX7ihCafTfa0YDr9SV
	 bXn0t8njaAcxvAuE5dX85qjwv9dLMu72yFVnrGKM2emVg9+qsmxC0hkf9ZnBdWtL7VD94
	 6lnowBP1ibWxdPNU9YxRAO1q2a1oHXjhQuK+9Zy0CJGMwBAPPj8ZnbI26qwmqAuJ54g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1YJDI53rFe2thsje1VeKQ9GPXdxHUFaLHv4we5Ra2yY=;
	b=mYlRSqsJzQ5Y2sSb1rZg2UwANt7B7phjPC5Gn8I0EcAEHqi3Srv41t7cmXTFOs/GDRG6
	 giIWmAfCTV2YFr8Hi6yzxk80/dXUpTB+Rbl6p2iol2KCXaj8PnPfUY+37NIuApkkeg98J
	 +L0mX6d4AT59bX/gdEJ6vERhcHBVeqoBWyje375lP1ZVntPY7+OEZoaYP//MNdXlT+d7o
	 82rettiBHOkuexYVuyfV1nw6dquEWJ8qur2gww1nNeuyHAWmctHKDiW/nlp55/TWDiOZM
	 uGZlQd+8wQX+eMjFuOQMhK1SWJV6YrMxgm7PmU437SmAmaZoLoc8Y8FA/kKqch17tYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+zGkBdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96886606A33B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+zGkBdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD171F00936;
	Wed, 16 Dec 2026 02:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387491;
	bh=1YJDI53rFe2thsje1VeKQ9GPXdxHUFaLHv4we5Ra2yY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M+zGkBdWDZsvzeYZur2/tELhM0jvWag0y2cuxOT7Q3fbeFL0HAR0f9RwGgUJW7PJ+
	 WsZ0Kb1VF2LZyd1kvIw7cfCNCexzaLEy3OC6Vczcthx+yKjXDYevf/Bnyx60LjQB7X
	 QIJa3XlOJ3vYqw2e5rlbBdB6fRfC6XsAgRMTc8n7JZ8ReTMWnCBZTbYH7qivZY4BEd
	 JuXZkFZNPVyc9oAsoUfChpE22HsPdCjWI5v0kiF1BpGidJjh3dDC8w/jwXwGkVe0pg
	 RSJmAEyYns9kkBGdrxzkSRFW8Au6Q7plqwmzJ5FZzThe2DgW9COVZ9R30d28fQNYPb
	 SvJK2nR3/+Gvw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] fuse: don't truncate under a shared inode lock in fuse_direct_IO()
Date: Tue, 15 Dec 2026 21:18:09 -0500
Message-ID: <20261216021745.1548869-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121517-gallantly-oozy-38a8@gregkh>
References: <2026121517-gallantly-oozy-38a8@gregkh>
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
[ sashal: Passed exclusive_lock instead of exclusive to __fuse_direct_IO() in fuse_direct_write_iter(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/file.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index d686cb637c0f8..6b60130d82ac7 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1579,14 +1579,15 @@ static ssize_t __fuse_direct_read(struct fuse_io_priv *io,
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
 
@@ -1640,7 +1641,7 @@ static ssize_t fuse_direct_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	res = generic_write_checks(iocb, from);
 	if (res > 0) {
 		if (!is_sync_kiocb(iocb) && iocb->ki_flags & IOCB_DIRECT) {
-			res = fuse_direct_IO(iocb, from);
+			res = __fuse_direct_IO(iocb, from, exclusive_lock);
 		} else {
 			res = fuse_direct_io(&io, from, &iocb->ki_pos,
 					     FUSE_DIO_WRITE);
@@ -2927,8 +2928,13 @@ static inline loff_t fuse_round_up(struct fuse_conn *fc, loff_t off)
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
@@ -3015,14 +3021,31 @@ fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
 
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

