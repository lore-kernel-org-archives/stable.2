Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093507;
	b=t5y69CIF9AopaD929lTt/+WJi3PFfkzOjAhmXq5Ly8Cg6am0B7SbTDi+3qjJXzbxPhFz
	 57r1PClirWPVq8SWZR/IIFeEhJY5Zk0z/5Cx8Tp4E71ZIBatfdv7VKr7B0amlHq6oefiq
	 z6FQQZ/lrkhkv6xTwGhXP1cVKOKHPDEr0D7Oimkvtjgsy//zJb4rl/G3NAjbbjuzld+Zs
	 14h/AVK75flgSrBefCXSu4Pm55mlvZu6lNLQ9LiDZVer4dWJWmkGbR/F+YqdoEPoxEZWH
	 E6lyAAupCaxHq26nbjLXQBI73lybheE2BVQpGfz4OdbzE1mQ6rV5V7FMlz/fsLXNOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093507;
	h=DMARC-Filter:DKIM-Signature:To:Mime-Version:X-Lms-Return-Path:Date:
	 Content-Transfer-Encoding:X-Original-From:X-Mailer:Content-Type:Cc:
	 From:Subject:Message-Id;
	bh=GjFkmap4LYUhUMQRxH+Bg+UNE2+NKl6vptx1iZvqfag=;
	b=kxEt2V+4lJ3OJMPuisza7w9pC81+qZQTEYoA3w9zVU7pvUAfLCJ2kSq0VRrHzr7vwIXZ
	 NnBV4lI8iY2rKPuuY2lZieSAIFXkrLvKxz9m3GQraTi0KMlwn/WRzV/15vmbQfNcO+NaM
	 epCS7PBvqHCxmx/4FYNPsOiA3+yY+zQAYtqL1w/jujW19Q0QyD3XHrobHex+oDOLDGodw
	 Lvi2q6pi4xddWIOFTPA5amJyIV1OKrw+l8nE4DKLZByYVq/hmVBDfZIi6+SIm4Ryq9yA3
	 7TxlHdaDqrLDp6fMin6wLA7A7EnMd+KbXL6J2Vr48juti6B5X7SgR9cBFaSQajz/hZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WlhvSvt1;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F4C606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 16:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F4C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WlhvSvt1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797093501; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=GjFkmap4LYUhUMQRxH+Bg+UNE2+NKl6vptx1iZvqfag=;
 b=WlhvSvt10SCvbPvkxcXNARjbCvYF/l7hGN5R7+7Gd9xdasbos5/myazfZK4cdZymjfGeKZ
 cVnWZgwzvsKgpzQLkrlqYVRyUGw1WBP+BjT3PaH4ntADqgDRje829eN4ZxBFshSUuFHmCr
 8KGKebGptsuoGwmTm5L5tWG03EkDoziOX6KTdsNTYmdo0isjIHodA0Aki1PNtfIoQDVEwu
 omp2Wpo/SXycidLW0OYUb7df235k73C9ji4aijWI6CdZgXrd+UUxQyYHNnWa5lJKeyc2YB
 YR3Yl2LC7m+nlFe0/ejey4+c/r6Nuh/98zvLfeHe8hxwl47IjCpHn75HPoA8mQ==
To: <jaegeuk@kernel.org>, <chao@kernel.org>, 
	<linux-f2fs-devel@lists.sourceforge.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1d787b+005f1a+vger.kernel.org+luojiahao.fs@bytedance.com>
Date: Sun, 13 Dec 2026 00:37:56 +0800
Content-Transfer-Encoding: 7bit
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
Cc: <linux-kernel@vger.kernel.org>, 
	"Jiahao Luo" <luojiahao.fs@bytedance.com>, <stable@vger.kernel.org>
From: "Jiahao Luo" <luojiahao.fs@bytedance.com>
Subject: [PATCH] f2fs: reject fallocate() on compressed files with released blocks
Message-Id: <20261212163756.2906324-1-luojiahao.fs@bytedance.com>

F2FS_IOC_RELEASE_COMPRESS_BLOCKS gives up the blocks reserved for the
clusters of a compressed file and marks the inode with
FI_COMPRESS_RELEASED, so that the reservation can be restored later with
F2FS_IOC_RESERVE_COMPRESS_BLOCKS.

fallocate() is still allowed on such a file.  Its preallocation path
reserves every NULL_ADDR block in range, including those inside the
released clusters, without the accounting that the release and reserve
ioctls maintain.  After

    fd = open(file, O_RDWR);
    ioctl(fd, F2FS_IOC_RELEASE_COMPRESS_BLOCKS, &count);
    fallocate(fd, 0, 0, size);
    ioctl(fd, F2FS_IOC_RESERVE_COMPRESS_BLOCKS, &count);

a file of four clusters that saved 12 blocks is left with
i_compr_blocks = 0, the reserve ioctl reports 0 reserved blocks, and a
second release fails with -EPERM, although the clusters are still
compressed.  The counts only recover once every cluster has been
rewritten.

Writes and mmap writes already refuse released compressed files, and
f2fs_setattr() refuses unaligned truncation on them for the same
reason.  Refuse fallocate() as well.

Fixes: c61404153eb6 ("f2fs: introduce FI_COMPRESS_RELEASED instead of using IMMUTABLE bit")
Cc: stable@vger.kernel.org
Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
---
 fs/f2fs/file.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..ccc806660954 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2368,6 +2368,17 @@ static long f2fs_fallocate(struct file *file, int mode,
 		goto out;
 	}
 
+	/*
+	 * A released compressed file has given up the blocks reserved for its
+	 * clusters.  Preallocating into it reserves blocks in those clusters
+	 * without the accounting F2FS_IOC_RESERVE_COMPRESS_BLOCKS maintains,
+	 * leaving i_compr_blocks stale, so refuse it like a write.
+	 */
+	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	ret = file_modified(file);
 	if (ret)
 		goto out;
-- 
2.20.1
