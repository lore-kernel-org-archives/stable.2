Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429320;
	b=SCpfaJvsP0KhMzWXU2fQzG8cQ1K3f0TgRKTTbv/0VGX+k4+WFGqj9oxQREktYb1c+POR
	 6+dzmwM3NjC+v3yKUaK0BLSPSOGD3uWJdp6H0Hi3v0m77BKXvR1XtWeWYv2ehYe0H83DY
	 qTmOuSDqBw0fLdhrQpIdyYCWyFh73N0fAmaZJflpgF+jFrQRe4qNEhY5prUXcMrpKyvR0
	 OOjgCpWC8Yqrl6K6grO5kDUSKQtaRzJA5SGbj8NA0GsJ8rtGAhCdWd9G/yUr848b0ZUQi
	 eJlaMayZkc+E0MeXFF55p1O6OCGP7XTbngc4JRn9w+/+Gapy2KQZVosRr8X7zA/0TTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uNDMhU4efcDJW2RMRGVd1BZnCrez2QX8oD6bRbYdcsw=;
	b=1LrG4I0xM1/thZtLTR+JEIfaIhROkslIfCUTwTpxfihYTN/6131UY2luL00DOMiTYIaP
	 IUUkkmdMbSkIw+7q5wZOwWDZsZOXqjhG2Af4PC0VX5IQfGP+FSWqVBWatHqc2B4VFdUgl
	 lNPwW1pkytEetKx2umMNb3RpDLvVSWV1k8jpvZ8KZB2sSyWMz25KRYJ0Vbm8rAeSgAgOc
	 Xqsz1DxgvaDMkn39j5OBkHuCunMDiVoUCowRAOZ7NsEHATlwLPMFsemyshachyMoVMAlj
	 FyuS54sXbZT7xVj4yIWkWkbW9eRzELXqAtVXny9/n6l9t7o2uSuZCJcN4lB3A6rUqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC0GIzUc;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C85606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC0GIzUc
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso137787a91.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429319; x=1798034119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNDMhU4efcDJW2RMRGVd1BZnCrez2QX8oD6bRbYdcsw=;
        b=sC0GIzUciClDYYSaPCfBUMl1/xNGyPQz3JLwSGj+8FtldQFdE4+u1MrdeZW1W87LMA
         YZE41T4WM8VNcdjycmfyYY2V8AKwfiHp7ZitWPkEdHhDa0YwtwIdaVhrPNIe6t8PfrBl
         VodB+o2r54TgewHSU8vHKWrFzKFxtqGg/Febft83Ik6YpJJ8aPJ8rbyOIqX6Pxs1zwXU
         p/BAXm/VuEzBUxGd93gE/2y03U0xNK10d7JTPkhrIT56v2Zyob3RoviTP4FnYwvO8x9B
         sfUxXLuCeI6yTQ+16UFUTy38ETETQNKWMiQuh0yPLxdlf1JYMrSPyFremahpbhI9A+o1
         Pl6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429319; x=1798034119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNDMhU4efcDJW2RMRGVd1BZnCrez2QX8oD6bRbYdcsw=;
        b=DWCGZidqC3xQhUw9/XEZe5RtIgZLRHpqbrnMQH6u8bc0plv9iYObnJbP7C87vfnuUg
         fVcCjdnl7csmIBsCuER5WDTTxL/wXpJ7Gdyq8mi0zqH7EB0otRIJijBZJPXqmgqtQDfH
         BWZ3iCLePFpKvU8pzqJZheUBaf39vLPNGxDaM44vRFCA5jSdynuKwN6HgQCB4vsVev9f
         Zf6dd6DTKT8bE1Pq6kPtHrJekgT8iJQEwbDE/rqWYwIsuwx8KAlwu8Shgl7mJSfBnfVz
         Ftr+1IxT9z58jsevKdv5rVyYviXh86Pcw1R7nqUZTI4gT2g2sqdmFO8cWCdOgRmzuiUV
         tXwA==
X-Forwarded-Encrypted: i=1; AL+hErEI6Jw2JWLPf6nM9BRPwpMIePr2Iq+5wUtgc41ShR5lGn/sRVyV0zvGRwy1q2Fwglr7qvUQ60s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU9Bwg8RdSkd/D3IUpQiNTTUFxeUz63x5e5N7kZmspJ4oRBoBG
	tbd5vYuXPx6yqq+liFOQvghyuyR6RvzAp/DTihF443MDVUA1NkXviV87
X-Gm-Gg: AZFdTZcICDLRHvq7SfWZoEgbUe7eH6XcjprRCHBLTDaiEyglDE2OoHojvH80kEgXZoi
	46sAhhikWfxNvMkfDcpQVAgb8ePsdmC1Cd8895Nc7tenwEIRvwygObEDpvDTVuYVNhP7rvJ/hey
	0+lG92aGjAuIaOHfj3HE3JhOQiapeNH3nLggrsyYWtk9Y9x9WG7jjYK1rC85LF9L9extrM9bP40
	yVjeVNps++yMuprBZyfbrZRDOBIP91JMCvJlTDbzDEEXVRuQhGUwPyQWpaxoDQOnO2KS4EN838n
	hA5vPw7jIHHcCHz7OSgcwIQV5kU18D/gPcTe755B+m5bOs/4FVnZpGaSiVBhDckh7zHt4uwY4eB
	zz/FAvQQ5w2OMQf0zblvk1A0ohjjIdBxqZOSzeQA4A2sy5w/WL6uFd7Uecytq7rEX2H5Q0+A4z9
	EwZ/NxUZyhBAPKgNA2ybkQju4NPWBz0P4kPH2BJlq63kc5K0gCSZm4gbporMYulnAeSjUVHDoju
	kQYH23og+k1Nxh8OqDcZ446F5TvA71kTLFnSGg/NlqJszc7xJ1uTZMks1h8FvhcXyKw1qCXO6Br
	K2xAmwz3q3UgH9Fw5p3RupnZR0S/OJjaia64CSUv7i16OC8DAmHUxHXG3Wvqv6ffl+FtqGoaCZ9
	djlel1A==
X-Received: by 2002:a17:90b:398c:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b9461dd9a6mr4629135a91.5.1797429319190;
        Wed, 16 Dec 2026 05:55:19 -0800 (PST)
Received: from lima-ssd.hitronhub.home ([104.28.223.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm5281404b3a.16.2026.12.16.05.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:55:18 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvmet: fix the LBA data size of file namespaces on overlayfs
Date: Wed, 16 Dec 2026 21:54:51 +0800
Message-ID: <20261216135451.226307-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A file-backed namespace takes its LBA data size from the i_blkbits of
the file's inode. overlayfs does not set the block size of its super
block, so its inodes have an i_blkbits of 0, and a namespace backed by
a file on overlayfs reports an LBADS of 0. An LBADS of 0 means that the
LBA format is not currently available (NVM Command Set Specification
1.3, Figure 125), and the Linux host skips the namespace:

  nvme nvme0: invalid LBA data size 0, skipping namespace

Before commit a6518f73e60e ("vfs: don't open real"), opening a file on
overlayfs opened the underlying file, so the namespace got the
i_blkbits of the underlying file system.

When i_blkbits is less than 9, take the block size from ->getattr.
overlayfs reports the st_blksize of the underlying file system, which
is the block size on most file systems, so a file on ext4 or tmpfs
gets the same LBA data size with and without overlayfs. Clamp the
result to at least 512 bytes, as it is already clamped to at most 4k.
Files with an i_blkbits of 9 or more keep the LBA data size they have
now.

Fixes: a6518f73e60e ("vfs: don't open real")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Found while testing "nvmet-tcp: use an aligned buffer for the TLS
record type" in a virtme-ng guest, whose /tmp is an overlayfs: the
file namespace there never showed up on the host.

FIGETBSZ hit the same zero block size in 2018. Commit 8f97d1e99149
("vfs: fix FIGETBSZ ioctl on an overlayfs file") fixed it in the
ioctl, not in overlayfs, which still sets no block size.

Tested on arm64 in a virtme-ng guest, with nvme-loop and five file
namespaces in one subsystem: a file on tmpfs, one on ext4 with 1k
blocks, one on an overlayfs over tmpfs, one on an overlayfs over that
ext4, and one on an overlayfs over tmpfs with buffered_io. For each,
the LBADS that Identify Namespace reports, and 32 MiB written with
O_DIRECT and read back.

- Before: the three files on overlayfs report LBADS 0, and the host
  hides their disks. The files on tmpfs and ext4 report 12 and 10 and
  read back the same.
- After: the files on overlayfs report 12 over tmpfs and 10 over ext4,
  the same as the files below them, and all five read back the same.

st_blksize and not STATX_DIOALIGN: the dio alignment can be smaller
than the block size (512 for ext4 with 4k blocks on a 512e disk), and
then a file would get a different LBA data size through overlayfs.
st_blksize differs from the block size in rarer setups: XFS reports at
least PAGE_SIZE, so a file on XFS with 1k blocks gets 4k through
overlayfs and 1k without it.

W=1 builds of drivers/nvme/target/io-cmd-file.o with gcc for arm64
and with clang for x86_64 have no warnings.

Claude Code (Claude Opus 5.5, an AI coding assistant) found this,
wrote this patch and this changelog, and ran the tests above, after I
asked it to find bugs to fix in the NVMe drivers. I reviewed them.

 drivers/nvme/target/io-cmd-file.c | 33 +++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index 695963dd932e..14942b4d5567 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -18,6 +18,32 @@ void nvmet_file_ns_revalidate(struct nvmet_ns *ns)
 	ns->size = i_size_read(ns->file->f_mapping->host);
 }
 
+/*
+ * The LBA data size of the namespace: the block size of the file system the
+ * file is stored on, from 512 bytes up to 4k.
+ */
+static unsigned int nvmet_file_blksize_shift(struct file *file)
+{
+	unsigned int blkbits = file_inode(file)->i_blkbits;
+	struct kstat stat;
+
+	/*
+	 * overlayfs does not set i_blkbits, but its ->getattr reports the
+	 * st_blksize of the underlying file system, usually its block size.
+	 */
+	if (blkbits < SECTOR_SHIFT &&
+	    !vfs_getattr(&file->f_path, &stat, STATX_BASIC_STATS,
+			 AT_STATX_SYNC_AS_STAT) &&
+	    stat.blksize)
+		blkbits = ilog2(stat.blksize);
+
+	/*
+	 * i_blkbits can be greater than the universally accepted upper bound,
+	 * so make sure we export a sane namespace lba_shift.
+	 */
+	return clamp(blkbits, SECTOR_SHIFT, 12);
+}
+
 void nvmet_file_ns_disable(struct nvmet_ns *ns)
 {
 	if (ns->file) {
@@ -49,12 +75,7 @@ int nvmet_file_ns_enable(struct nvmet_ns *ns)
 
 	nvmet_file_ns_revalidate(ns);
 
-	/*
-	 * i_blkbits can be greater than the universally accepted upper bound,
-	 * so make sure we export a sane namespace lba_shift.
-	 */
-	ns->blksize_shift = min_t(u8,
-			file_inode(ns->file)->i_blkbits, 12);
+	ns->blksize_shift = nvmet_file_blksize_shift(ns->file);
 
 	ns->bvec_pool = mempool_create(NVMET_MIN_MPOOL_OBJ, mempool_alloc_slab,
 			mempool_free_slab, nvmet_bvec_cache);

base-commit: c39d0347ad6ecd2c4047b5112f322fcf134f17be
-- 
2.53.0

