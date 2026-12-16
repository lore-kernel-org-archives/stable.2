Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387108;
	b=J/m07mKG/HUTsNQ7sYIeuFeLREguBuuTBmgvCLO7IrGo8kZNjRxz2YW4fOZDeDRF9/oi
	 nCX0hawiRsRHvZ+MovN95rOFcw6hqULtcWZuyLjkTe3Yx3hfo5FKOxcoZ8GZf1tWZKUI/
	 meOcv0bvxTuO6mDQGY2JYw5KHaljHFaLvNKMJa/3rj3SDYwF32D7jiWEZKjYC7Zgm41yf
	 phQ94ps4SbUheTWmDesensEDBnomcnbViqro4PAVY74njD/P/X8jlcE323iW7vzg3H8tK
	 L137JsQPOUPEWkJqVb7x9zVh0n0rPfrxltQbPe20rKiigVAdf6htVVnBRoHYom3HgYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CGa0J8y9PNO8Y+f1adg3/5y8u+eTK5dVKhTdS6ogbTc=;
	b=5EOwNqzNamjkaqFxUEfewTzayYlog5g3emLUuvT1JIRHwb+23m24a131eGt74ecJhgIw
	 nnrKW1fl0O77RM49hbTxQwuCAoHneN8QKiWISXaEJXBtVolwETYJttk9TvNezeSz4k6UZ
	 1tggJZ3BhsmzLqRj83vrNFvQGeuEx/HMgJDSpOvkj4r5jUUXD6cyq65sQY+CHIUV/vAgl
	 ayoJLs84yBkTcW7PFd38d+82Zqb2UPIzKc1z3YoisDKbodgL+WVp1aS4rPlWqz3+IUSg6
	 hNMPbly9jyZlWQGEIYOJ5vNW7u9sTOm4xFKKLn89QDUTZLhJ+wggY5rOF636CZPjNAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6zwzjrj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E19C606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6zwzjrj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95BE51F00936;
	Wed, 16 Dec 2026 02:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387108;
	bh=CGa0J8y9PNO8Y+f1adg3/5y8u+eTK5dVKhTdS6ogbTc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S6zwzjrj4UjkC2GThbtfVhdEwGAht76AA1670SHliSZmbw5TULkc3g8xaaHeH2cyd
	 YnLQp5+kRM1NOXnuPyyCNVfqU75CzChBi09Fm0mt+sqbtOqGI23gy7exrzEGUh4Mxr
	 JMLQ3gNEFEOYgiV0KwzcvaWfkGRvHvLbYaXDFoWfSHps65aV8cNgdPAMQzfEf4hBIy
	 WXaurzOBjgOOaWUU9noEUo6pAG+1Hm0eU2pfTnnAvYlnp+vwJnN2DHo9sIrkXWGkkV
	 gcOPJcbYYjVFs7xlJqH/qZOA4M07fGK6m0MFky2Cq8SxasHSRJ1xks/7GtLRA+vxHW
	 MWX7HuLaLChgA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: yangyun <yangyun50@huawei.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] fuse: remove useless IOCB_DIRECT in fuse_direct_read/write_iter
Date: Tue, 15 Dec 2026 21:11:45 -0500
Message-ID: <20261216021124.1521963-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121516-dynasty-enduring-b605@gregkh>
References: <2026121516-dynasty-enduring-b605@gregkh>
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

From: yangyun <yangyun50@huawei.com>

[ Upstream commit cc23d537e56153560bb2f88fd826675a5a8c6af6 ]

Commit 23c94e1cdcbf ("fuse: Switch to using async direct IO
for FOPEN_DIRECT_IO") gave the async direct IO code path in the
fuse_direct_read_iter() and fuse_direct_write_iter(). But since
these two functions are only called under FOPEN_DIRECT_IO is set,
it seems that we can also use the async direct IO even the flag
IOCB_DIRECT is not set to enjoy the async direct IO method. Also
move the definition of fuse_io_priv to where it is used in fuse_
direct_write_iter.

Signed-off-by: yangyun <yangyun50@huawei.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Stable-dep-of: 19a98978259e ("fuse: don't truncate under a shared inode lock in fuse_direct_IO()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/file.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 6eaa85819531a..f6d6ab235917c 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1711,7 +1711,7 @@ static ssize_t fuse_direct_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	ssize_t res;
 
-	if (!is_sync_kiocb(iocb) && iocb->ki_flags & IOCB_DIRECT) {
+	if (!is_sync_kiocb(iocb)) {
 		res = fuse_direct_IO(iocb, to);
 	} else {
 		struct fuse_io_priv io = FUSE_IO_PRIV_SYNC(iocb);
@@ -1725,7 +1725,6 @@ static ssize_t fuse_direct_read_iter(struct kiocb *iocb, struct iov_iter *to)
 static ssize_t fuse_direct_write_iter(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct inode *inode = file_inode(iocb->ki_filp);
-	struct fuse_io_priv io = FUSE_IO_PRIV_SYNC(iocb);
 	ssize_t res;
 	bool exclusive;
 
@@ -1733,9 +1732,11 @@ static ssize_t fuse_direct_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	res = generic_write_checks(iocb, from);
 	if (res > 0) {
 		task_io_account_write(res);
-		if (!is_sync_kiocb(iocb) && iocb->ki_flags & IOCB_DIRECT) {
+		if (!is_sync_kiocb(iocb)) {
 			res = fuse_direct_IO(iocb, from);
 		} else {
+			struct fuse_io_priv io = FUSE_IO_PRIV_SYNC(iocb);
+
 			res = fuse_direct_io(&io, from, &iocb->ki_pos,
 					     FUSE_DIO_WRITE);
 			fuse_write_update_attr(inode, iocb->ki_pos, res);
-- 
2.53.0

