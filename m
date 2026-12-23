Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053242;
	b=j+dznJuzqzR7o1ZCmvSq73wxphgApgf23FFbPtxekttgsli0tWHrfFzRf9JVJp5yG4nN
	 LNCtttnN5wSytbXpKTh5ThPA5zXWzWrCmKI2V20ne+kJcNfe0rQQR1kqiGFM2baVLqv7n
	 wedNrh2AKowuzbGznRu74l16a7ljCwIDnB3853KUzOBtPykgy3AbCVUT1hWpncu8OxUVF
	 8auyIhGV+1vweUnCpfF4A6PIla5UdlN8j5F+TRikm0kuzwZwnt/YKZPbJRUoLtTLV3mSS
	 jgKzLufWiHHlwba1Hm8978R7QWIZAl/E15hKA/A6FVne/iUy/gtjPPxVJHX1LujJO1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fHMJbCkos6W6giREZLyF8rYKwAsqB0I8Gn+kV966rHw=;
	b=xr01lTvE1ceqj7mVSI50qvMbHx/q6vXD1eyau0XCYx8J3HMadbvXiMwUPkgAcZSmTdGA
	 V5WS2yamCE3IJWcTDMd2jFjzCDRU2GSXYQDch42dFOzPm6oIEyhvKwL6v5ihUFgYd/e05
	 nfmNT70IBs0CzNdWffAUx+YCvN5M5LX5CNwJKQ0HYgj+2Hb0DDmsWogYUhe/HDL6rTf/q
	 b7kD/XCj/xYlAyHE8i5sZNcvDZyRhF38QR+Wxx+OmEJRqwkVqHgfs4ORyJ4g3hEHrIaFp
	 el6cEwXK5jy00ZY9VeDsSxznUZxXnukMIjjQ2ZwdlUY8ZrUSxxCRxumiFrVOA4De0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=S1TCdl4Y;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CC1606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=S1TCdl4Y
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1714683f8f.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1798053240; x=1798658040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fHMJbCkos6W6giREZLyF8rYKwAsqB0I8Gn+kV966rHw=;
        b=S1TCdl4YiXlh89X5aM35EEvVdiTfYak2uO7ZB4uGW9DNxQg61YtgB2ruhrSRD0nh4E
         jFtSJIAgkGRPEj7ctVTgwmoPlIre8m8f3GKpcOBF/SR0DB6BUZvWMAPVfqOdRx84vRU3
         +vIhcp3e1GF2mbQzq7R/K1pqUmsZx0uKitI6ovV/6u+mUoVczMiYA+7QvHPUzMFfGUJ2
         Jg4h0M1F/awYYsY6mK6HsJyICwYdiW0cUZvkn55aQSJktLbUvdWuyKeBpAmzHWb6YhWo
         r0V0bVVfh//fkPRWCpUXwiuWmZYCC0UqZIdTea+1QO9ZHHniY/IrtCcRcmId5wmSoq/8
         YO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053240; x=1798658040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fHMJbCkos6W6giREZLyF8rYKwAsqB0I8Gn+kV966rHw=;
        b=ZEho56SDQ4dpK34DjJ4N5Cmzz6p4wmehXg2ZUoKjllxvjBUBws1CfKig0MCXt7ZpWx
         GiG/Ks4PvOimNrFH9AcLK6R8h8zg4WHJcGAvULapLLcqBj/2XOJFhSu1XCZ6s54/xqDB
         fUpWZUXt9mWi9vpONAwpoiH5UNSxc9GBmUPkGCyOGQ3GLjq9wMSogtFgTkAI6U7JABVN
         qH1861gjT+wz0SD5+cFTFc//NHMTrvkurUj6sSa8fWjyPEpGqQJVt3fTK4ighfiZm6CK
         X4sPOQqcnQ0q5hbxLjD+kv4vRFEP8noI26ELQ+1b4IsC1+BYsEVwIUKdIsKSfRh0JWac
         nzsA==
X-Forwarded-Encrypted: i=1; AL+hErEcjO0VxP9VRggAdaVnui59fbeobK0EVrTrsmRisSZwKR59A0GXhsPcz3eBQbJhzVm0vnmQAOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTNM8VZZvTOF7VzJIHOJMVFXlSBOQocgh+8uZ4+Cbp4DFhIyZc
	sDYDo8y0CN+OE5ayoOtJz09f2xLSQROKp64+gjlTuea0mzJn+AzB770zi72tiAHmPtk=
X-Gm-Gg: AZFdTZeado6cE9h9SeDtyjRWCKyV+Fk2jlZ+Exn5S7F1o9y0d9OnrDgfUwrdlGmNYde
	gWl+4I4gwQxjcoY+oSmEaCCYDnbqOejvGRsCgpvB61wzgjz+2Lxt4p1edhIK9f4IW9r/RZCGno2
	A12Sv+nRS8pbYB4INvGO7sY4lrbf+CwimUiBObeQbUmS3XhPjXnNiB6gpJq5wSKC6IIi3g8mb7a
	imdEqTREBXa/LRSmZkjn6RZercHZdR/5iId2SsOLLQJrfrPlf6irC5q4jsnd4g0Uz7tUlJb39x8
	0Tjf8uats6N2i49h0RDaQ3VVruZlz0Rzam7Bj0krQRQN6iaLEbpdP3x5Y5cJnV03MkdrGx0EeWJ
	RBaXAI132skaD8xNdEf/G1Jhg9cJ/93rivbzo+xwwEWBO1IWLPaA1s4hnDAtQ8D7mrpDEefk65w
	FhUUZ2Stxelgk3SMnQF4njBxpXwwv4rP11IwfYbzKwUcvD2UnzLhCbWIk6guIAxNcrs8Cqzt4u8
	qghdtATedO8VEBI1k3R44/KdFBRhog7WH7zDM3NWSrMfNlLEKNoIfiRCZs4ZG7L7pg5EqBFNYYp
	AoEFs87P5d6Z5/+zt1QUwInsnH0ROHDEnBkdZ6m7xDPboHnDAg==
X-Received: by 2002:a05:6000:18a5:b0:4a7:7bec:e16d with SMTP id ffacd0b85a97d-4effe7c2f4amr12378377f8f.20.1798053240182;
        Wed, 23 Dec 2026 11:14:00 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:c68c:7997:cf31:4baa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm22768501f8f.42.2026.12.23.11.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:13:59 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: kuznet@virtuozzo.com
Cc: khorenko@virtuozzo.com,
	devel@openvz.org,
	"Denis V. Lunev" <den@openvz.org>,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH hci-8.2] ms/fuse: don't truncate under a shared inode lock in fuse_direct_IO()
Date: Wed, 23 Dec 2026 20:13:57 +0100
Message-ID: <20261223191357.3231386-1-den@openvz.org>
X-Mailer: git-send-email 2.55.0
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
(cherry picked from commit 19a98978259e6b447d1eb2eaba35d897762b4ab5)

Two such rollbacks at once hit BUG_ON() in fuse_set_nowrite().

Rebase note: here fuse_cache_write_iter() may hold the inode lock shared
too, and ->direct_IO() has no way to tell. Keep the check of
fuse_file_fail_immediately() for it and adjust the comment of
fuse_direct_IO().

Feature: fix ms/fuse

Signed-off-by: Denis V. Lunev <den@openvz.org>
---

Apply after the series "fs/fuse/kio: 10x faster small writes to one file",
its last patch changes the same lines:
http://lore.virtuozzo.com/20261223182034.3163167-1-den@openvz.org

The bug does not come from that series, the stock 26.11 has it too. A test
FUSE server which shrinks the file and fails parallel direct writes gets
"kernel BUG at fs/fuse/dir.c:1825" in a few seconds, both on stock 26.11
and with the series. With this patch the same test runs clean for 40
seconds. vStorage mounts are not affected.

 fs/fuse/file.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 5410cd213277..00232be78efe 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -2126,14 +2126,15 @@ static ssize_t __fuse_direct_read(struct fuse_io_priv *io,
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
 
@@ -2155,7 +2156,7 @@ static ssize_t fuse_direct_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (res > 0) {
 		task_io_account_write(res);
 		if (!is_sync_kiocb(iocb) && iocb->ki_flags & IOCB_DIRECT) {
-			res = fuse_direct_IO(iocb, from);
+			res = __fuse_direct_IO(iocb, from, exclusive);
 		} else {
 			res = fuse_direct_io(&io, from, &iocb->ki_pos,
 					     FUSE_DIO_WRITE);
@@ -3541,8 +3542,13 @@ static inline loff_t fuse_round_up(struct fuse_conn *fc, loff_t off)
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
@@ -3649,10 +3655,13 @@ fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
 	if (iov_iter_rw(iter) == WRITE) {
 		fuse_write_update_attr(inode, pos, ret);
 		/*
-		 * For extending writes we already hold exclusive lock. After a
-		 * lease revoke i_size can shrink under the shared one.
+		 * Rolling back a failed extending write needs the exclusive
+		 * inode lock.  The i_size read above may have raced with a
+		 * concurrent shrink by the server, in which case this is not
+		 * an extending write after all and there's nothing to roll
+		 * back; the attributes were invalidated above anyway.
 		 */
-		if (ret < 0 && offset + count > i_size &&
+		if (exclusive && ret < 0 && offset + count > i_size &&
 		    !fuse_file_fail_immediately(ff))
 			fuse_do_truncate(file);
 	}
@@ -3660,6 +3669,16 @@ fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
 	return ret;
 }
 
+/*
+ * fuse_cache_write_iter() may hold the inode lock shared here.  With writeback
+ * cache i_size can shrink under it only after a lease revoke, and then
+ * __fuse_direct_IO() checks fuse_file_fail_immediately().
+ */
+static ssize_t fuse_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
+{
+	return __fuse_direct_IO(iocb, iter, true);
+}
+
 static int fuse_writeback_range(struct inode *inode, loff_t start, loff_t end, int revoke_lock)
 {
 	int err = filemap_write_and_wait_range(inode->i_mapping, start, LLONG_MAX);
-- 
2.55.0

