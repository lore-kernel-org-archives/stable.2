Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137109;
	b=3V0hB1HBiUmq0P+DEmIXq0QaVopyOXQbfWAOnNxXXLu9g2hFp/0xuF5MdL7Ga48vbni7
	 9gPl1yMHLNxHXhp0w8v0C9ACSHncK04gxw5crnN/V386gslV9tfoDfDIA53ADyLGGvfac
	 NrTFNbKzI8E1/chWTa6+vgWcgtdarj06JJBa4lGWYjRSG1+vCUEu4ui5/vj8tSx8ffEP2
	 2xibx3gpE7JeijAY1fqj/acsDky8/xAFRsW7i56cCLbNRNiTKSEgjlUyTxX7IeGYVCqGL
	 hey6fPx3Xvxbi4da5kZ5F54rsxJ8/nl+rlac76W8Smj13xF9T2L8e08f5EAp8OBOmkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137109;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rU3bMHcCqp8/xlDU/Fy7+PR/iZnbzdK3/f2llmuUzuk=;
	b=QrCRBFneBLl5Gpkc5tcE1rIS2HBpA9fJuQX8844/bDMGqE6Fn2lH7d2Juhgl/kArPdqZ
	 ohFZWyV+FQLImnZ4CdcJi1/zRwrcj9ACMGshOx7yD4EcfIuHteH9BdG1S7lOS+uq/K4Zc
	 RuPkKQufgmUlaK06riCx5r6+AcwAHOFF2XhxAVPAU6TlPtKKBiKmAcQhTqA/LFWO6mV++
	 F7G5s9+pXUYTCvS5xfgNKbTxlwNOmD5zoAFR/TOTnHfS7/TbukNNa8GRy9SGwtSFaXy9L
	 eoEvFH6YMBx9jCEK4QZwQA817/YKihO4cATKSJpE1JY2UkZRtlt9QjlYnyfybPu2YNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ww14QB4b;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C701C606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C701C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ww14QB4b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rU
	3bMHcCqp8/xlDU/Fy7+PR/iZnbzdK3/f2llmuUzuk=; b=Ww14QB4bgDKwnJ4gAN
	XMEN7Ix3arAjTO3yd/0U/JKRwQRd2PN1S94e3SfD5P1Dwzeexih7Lm3O1EZxuB6p
	asdQU4zTKXdAbr/QUTcDVm2f3V6auxmCTJgI+tctplFAr3P8tqWBPXqSeQSGctUt
	bj+A5/29XwL0zeKwOUWlpcwII=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCX+TX2ZC1rl2aeNw--.52634S2;
	Fri, 25 Dec 2026 02:31:19 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Eric Biggers <ebiggers@google.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: update inode size before syncing direct writes
Date: Fri, 25 Dec 2026 02:30:44 +0800
Message-ID: <20261224183118.3349094-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:PigvCgCX+TX2ZC1rl2aeNw--.52634S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF48Ww45GFy3tFy8Gr45Wrg_yoW5AFW8pr
	yYga15trs5K3y8Wwn7Ka18W3WFgFn7JrW7XrZ8X3WkZw1qv3WFqF1IyFyYvF45Jr93Xw1Y
	qr4v9as5u3yDZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bOVysUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8hd8g2stZPeeMAAA3h

f2fs_dio_write_iter() updates i_size and sets FI_UPDATE_WRITE only
after calling iomap_dio_complete().  However, iomap_dio_complete()
invokes the filesystem end_io callback and then runs
generic_write_sync() for writes that need synchronous completion.

For an extending O_DIRECT write, the sync path can therefore write the
old i_size to the inode before f2fs_dio_write_iter() publishes the new
size.  The same ordering leaves FI_UPDATE_WRITE clear for an in-place
O_DSYNC overwrite, which can cause f2fs_do_sync_file() to skip the
flush needed on devices without FUA.

Update the inode size and FI_UPDATE_WRITE in the end_io callback after
checking for I/O errors and before iomap calls generic_write_sync().
Retaining the existing non-OPU condition preserves when F2FS marks this
inode for update.  This also makes the metadata state available to the
existing synchronous write path without changing its ordering or
completion rules.

Fixes: a1e09b03e6f5 ("f2fs: use iomap for direct I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing and validation:
- Unmodified kernel: After an extending O_DIRECT|O_SYNC write, fstat()
  reported size 4096 while both matching raw F2FS inode nodes still
  had i_size 0.
- Patched kernel: The raw-node scan found the updated candidate at
  size 4096 and did not reproduce the all-stale-size condition.
- git apply --check: PASS.
- checkpatch --strict: 0 code errors. The only warning is that
  the local shallow tree cannot resolve the Fixes commit id.
- Existing single-pass verification: KVM regression PASS.

Reproducer and logs:
https://gist.github.com/ForestHYS/5084b8c72cd46d0dd9f5c925b203e008

 fs/f2fs/file.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5467,11 +5467,16 @@
 static int f2fs_dio_write_end_io(struct kiocb *iocb, ssize_t size, int error,
 				 unsigned int flags)
 {
-	struct f2fs_sb_info *sbi = F2FS_I_SB(file_inode(iocb->ki_filp));
+	struct inode *inode = file_inode(iocb->ki_filp);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 
 	dec_cache_count(sbi, F2FS_DIO_WRITE);
 	if (error)
 		return error;
+	if (iocb->ki_pos + size > inode->i_size)
+		f2fs_i_size_write(inode, iocb->ki_pos + size);
+	if (!f2fs_lfs_mode(sbi))
+		set_inode_flag(inode, FI_UPDATE_WRITE);
 	f2fs_update_time(sbi, REQ_TIME);
 	f2fs_update_iostat(sbi, NULL, APP_DIRECT_IO, size);
 	return 0;
@@ -5602,10 +5607,6 @@
 
 	if (ret < 0)
 		goto out;
-	if (pos + ret > inode->i_size)
-		f2fs_i_size_write(inode, pos + ret);
-	if (!do_opu)
-		set_inode_flag(inode, FI_UPDATE_WRITE);
 
 	if (iov_iter_count(from)) {
 		ssize_t ret2;
-- 
2.43.0

