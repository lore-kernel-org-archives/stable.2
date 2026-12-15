Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350549;
	b=y7iI7Z0rpBQ7/a/TzcnAyINY4WYestz8ywn4q16e3hG1nlTfVkUbhnMmwvRLXElhHNSP
	 rTDN9xLKTXoTNJ83dOrAn/zKnYbIKqiZc9cuOh189MCqeokThpN46b3XRA/mq9Dc0YPDq
	 j2d0b/cSCcXR5UXSOCLo9M0fHfZswe1TvaWOw0FADIHUhcSQCDwEvWy2yXPifztAWbNOj
	 19iQLat8a2+Pwts4gYYqRoqG+w+xBxeqST0M0ETU04iq9w+q3toOW9gwqkEdZkzQ/XOwu
	 l5wtWltNblh4PaV84JqEHoKMqpwCG1csj2l9laM/SujsR2NqyJ0mddPL5esuMVhNMnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350549;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tig7cWRJnoL0oWrnb8g6EpXMGihnPoqFQ3FCVTSTKGA=;
	b=PjE9++eeWKtd8hu2dXafYYSnYjOc/CjJkMMToVBbOKuKti2b+1a8ROHFR/A0CSAQv6zR
	 q7Nki1OWRi5hBOCdTtUpg8E0oXRHoKMDxO9yDBP54Y0Afy+U805Ul+pYdJkR5eDKe0KxZ
	 5VXc6roNEE8LSUmwS/fnGY4aYKvl4/LSFau9kEPKJOxGXiIe19FtENgHdPEHWa3+nsk0Q
	 7m+1bINv18ezN4G1keqfX3f+mMcLiLM30trpF7TJnhgni4PNgh/eZRO3NvjcCMxuz/5yp
	 WLUS+IG+NZQbiyNwYGO52D4ML6FWOz/TA8KplXz9m2qzCl9ub/Ox5vGFFL699CG21Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wnbef/MP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7DA606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wnbef/MP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536CC1F00936;
	Tue, 15 Dec 2026 16:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350548;
	bh=tig7cWRJnoL0oWrnb8g6EpXMGihnPoqFQ3FCVTSTKGA=;
	h=Subject:To:Cc:From:Date;
	b=wnbef/MPtOePyj/0AHE2DSHCAaR80zAkIe/uvHI3Kq7GLfF7FWXR0UBR1Gw5lLse9
	 wSrWTmlv0sWEzRmAhmVOZepAQy/dH6/M4x7CLK68QAPJ6GxJCp/21QruoRybkFp6Nq
	 sowpPImZ23zNNIIQLdik9jySOZSU8Yqd/ma9ChLw=
Subject: FAILED: patch "[PATCH] fuse: don't truncate under a shared inode lock in" failed to apply to 6.12-stable tree
To: mszeredi@redhat.com,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:49:16 +0100
Message-ID: <2026121516-dynasty-enduring-b605@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 19a98978259e6b447d1eb2eaba35d897762b4ab5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121516-dynasty-enduring-b605@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 19a98978259e6b447d1eb2eaba35d897762b4ab5 Mon Sep 17 00:00:00 2001
From: Miklos Szeredi <mszeredi@redhat.com>
Date: Mon, 23 Nov 2026 17:08:58 +0100
Subject: [PATCH] fuse: don't truncate under a shared inode lock in
 fuse_direct_IO()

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

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 993a1d2b3151..545d29dedcd7 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1825,14 +1825,15 @@ static ssize_t __fuse_direct_read(struct fuse_io_priv *io,
 	return res;
 }
 
-static ssize_t fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter);
+static ssize_t __fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter,
+				bool exclusive);
 
 static ssize_t fuse_direct_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	ssize_t res;
 
 	if (!is_sync_kiocb(iocb)) {
-		res = fuse_direct_IO(iocb, to);
+		res = __fuse_direct_IO(iocb, to, true);
 	} else {
 		struct fuse_io_priv io = FUSE_IO_PRIV_SYNC(iocb);
 
@@ -1856,7 +1857,7 @@ static ssize_t fuse_direct_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 		task_io_account_write(res);
 		if (!is_sync_kiocb(iocb)) {
-			res = fuse_direct_IO(iocb, from);
+			res = __fuse_direct_IO(iocb, from, exclusive);
 		} else {
 			struct fuse_io_priv io = FUSE_IO_PRIV_SYNC(iocb);
 
@@ -2774,8 +2775,13 @@ static inline loff_t fuse_round_up(struct fuse_conn *fc, loff_t off)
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
@@ -2869,14 +2875,31 @@ fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
 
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

