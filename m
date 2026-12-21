Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858531;
	b=qYArVOwutVINlhwgLUmtNXI0UKrikNL27uZSUOuSwDM5Vaz5+XeJELvCsPqVOgHGrvZp
	 WAxzAiO/fk/v8mFaKSuDmQ4kpOzMDB8qAflVWSLvWJHsqo/j1G7ie8lSyQQAFkBXSUOv4
	 JXybAPYdlGtnbRRswp1QShFCkfWSSfPKeYfGKzlsDS5m9m1GwGcTpsQ4/DpokrmLhGzfV
	 zafeY8+NLRhfW1sAyUYi4RZpf8TDGH7FdS1QSGpVggnxYnvBtBsE/hoxQ8CUMGiy+MqSP
	 /EhjNGyDD2kQWB0tZGpL4ef62oAD1fXfVQBX4Z2wuPd7YyKxevOu7NoDnA4K54ai5Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858531;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:X-Mailer:References:From:
	 Date:In-Reply-To:Subject:Content-Transfer-Encoding:Message-Id:
	 X-Lms-Return-Path:To:Cc:X-Original-From:Content-Type;
	bh=HGSXv7odIHCB+voQ8gfT4uTUZhId9zDUtedc9F/4k6s=;
	b=0BO7GgoPZQIRkm5ZM6ZWbH2Sa0MlKcKdu8xcSwsTUa/vaZgpJ1kzFA/o392aR7f9b4DZ
	 UG7m+SEKw7yHJAkkX+RjUm9Z8y6F4RVa0gPlaI/K0agJuRVVxzumdjYvSuXgBlCiFy9JS
	 XgN7HoImQSfuBna3NOznz/Trgd6I0p3xCN4fwKNpioEEjymx4sWQFv6ek/dLDgKrhMj3I
	 LUxzYjts3+kCfko5+kAAHIz+Sdb4tmNC1vf5z9KjDPFas7jtG5uFdHTIsolOCMAOcbMSQ
	 Gpnlcb5NmkHuZy8VD5wKOANgx/wRi2IAy84SS/BIsaR1M+l0NM87lmsYfJqrWhcwRXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=K0NimxfH;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05135606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05135606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=K0NimxfH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797858526; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=HGSXv7odIHCB+voQ8gfT4uTUZhId9zDUtedc9F/4k6s=;
 b=K0NimxfHtsM96z+MRHQB1lkev6sWR3C5oBjuvg2b7e1wb7w/7pG1YQvqHHZ6kYQ5sYHTZ8
 eW4qkB1OWTCthvf6JwvT2MhwMWfK2eDv561r/dLN+V5T0PTAql61wtn4A9qC8jwbZdw0xG
 LPLtq5usMqe8xAJsEGsSiv9WdZpfLzC5m0avDjHGNUOWZmAYju3XzaRyf9aBMztP52ztz+
 eo9pBgvNmMbXOVIQKsGXfJFw49e83yOqSX09wNmckLbE4AZo3hnYIeBpqpBNB5SyCz5ABv
 jZZJaxgNqpBTbULP6FkXcwrZxHSWD+Gp8KDpK02qyyzKKssQY4Q2esKjk7jaIg==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.20.1
References: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
From: "Jiahao Luo" <luojiahao.fs@bytedance.com>
Date: Mon, 21 Dec 2026 21:08:27 +0800
In-Reply-To: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
Subject: [PATCH v2] f2fs: compress: fix FI_COMPRESS_RELEASED checks
Content-Transfer-Encoding: 7bit
Message-Id: <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
X-Lms-Return-Path: <lba+26b2924dc+9b143f+vger.kernel.org+luojiahao.fs@bytedance.com>
To: <jaegeuk@kernel.org>, <chao@kernel.org>, 
	<linux-f2fs-devel@lists.sourceforge.net>, <nzzhao.sigma@gmail.com>
Cc: <linux-kernel@vger.kernel.org>, <zhaonanzhe@xiaomi.com>, 
	"Jiahao Luo" <luojiahao.fs@bytedance.com>, <stable@vger.kernel.org>
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
Content-Type: text/plain; charset=UTF-8

FI_COMPRESS_RELEASED is only meaningful for compressed files, but
several checks test the flag alone.  f2fs_disable_compressed_file()
clears FI_COMPRESSED_FILE without clearing FI_COMPRESS_RELEASED, so an
inode whose compression was disabled can keep the flag and be treated
as a released compressed file: writes fail with -EPERM in
f2fs_write_checks(), mmap writes fail with -EIO in
f2fs_vm_page_mkwrite(), defragmentation fails with -EINVAL, and
f2fs_setattr() rejects non-cluster-aligned truncation.

Add f2fs_is_compress_released() to check f2fs_compressed_file()
together with FI_COMPRESS_RELEASED, and use it in the write, mmap,
truncation, defragmentation and fallocate paths.

This also makes fallocate() reject a released compressed file.  Its
preallocation path reserves every NULL_ADDR block in range, including
those inside the released clusters, without the accounting that the
release and reserve ioctls maintain.  After

    fd = open(file, O_RDWR);
    ioctl(fd, F2FS_IOC_RELEASE_COMPRESS_BLOCKS, &count);
    fallocate(fd, 0, 0, size);
    ioctl(fd, F2FS_IOC_RESERVE_COMPRESS_BLOCKS, &count);

a file of four clusters that saved 12 blocks is left with
i_compr_blocks = 0, the reserve ioctl reports 0 reserved blocks, and a
second release fails with -EPERM, although the clusters are still
compressed.  The counts only recover once every cluster has been
rewritten.

Fixes: c61404153eb6 ("f2fs: introduce FI_COMPRESS_RELEASED instead of using IMMUTABLE bit")
Cc: stable@vger.kernel.org
Suggested-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
---
v2:
- Check f2fs_compressed_file() along with FI_COMPRESS_RELEASED via a
  f2fs_is_compress_released() helper and use it in the affected paths
  (suggested by Nanzhe Zhao).
---
 fs/f2fs/compress.c |  2 +-
 fs/f2fs/f2fs.h     |  6 ++++++
 fs/f2fs/file.c     | 31 ++++++++++++++++++++-----------
 3 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index 84cd5c686d5c..ed7e14de6c9d 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -1019,7 +1019,7 @@ bool f2fs_sanity_check_cluster(struct dnode_of_data *dn)
 	}
 
 	f2fs_bug_on(F2FS_I_SB(dn->inode), count != cluster_size &&
-		!is_inode_flag_set(dn->inode, FI_COMPRESS_RELEASED));
+		!f2fs_is_compress_released(dn->inode));
 
 	return false;
 out:
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index d3a800280c57..d549f335ec10 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -3826,6 +3826,12 @@ static inline int f2fs_compressed_file(struct inode *inode)
 		is_inode_flag_set(inode, FI_COMPRESSED_FILE);
 }
 
+static inline bool f2fs_is_compress_released(struct inode *inode)
+{
+	return f2fs_compressed_file(inode) &&
+		is_inode_flag_set(inode, FI_COMPRESS_RELEASED);
+}
+
 static inline bool f2fs_need_compress_data(struct inode *inode)
 {
 	int compress_mode = F2FS_OPTION(F2FS_I_SB(inode)).compress_mode;
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016235..c15fd93273f7 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -163,7 +163,7 @@ static vm_fault_t f2fs_vm_page_mkwrite(struct vm_fault *vmf)
 	if (unlikely(IS_IMMUTABLE(inode)))
 		return VM_FAULT_SIGBUS;
 
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+	if (f2fs_is_compress_released(inode)) {
 		err = -EIO;
 		goto out;
 	}
@@ -1063,8 +1063,7 @@ int f2fs_truncate_blocks(struct inode *inode, u64 from, bool lock)
 	 * For compressed file, after release compress blocks, don't allow write
 	 * direct, but we should allow write direct after truncate to zero.
 	 */
-	if (f2fs_compressed_file(inode) && !free_from
-			&& is_inode_flag_set(inode, FI_COMPRESS_RELEASED))
+	if (!free_from && f2fs_is_compress_released(inode))
 		clear_inode_flag(inode, FI_COMPRESS_RELEASED);
 
 	if (from != free_from) {
@@ -1266,9 +1265,9 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			return -EPERM;
 		if (!f2fs_is_compress_backend_ready(inode))
 			return -EOPNOTSUPP;
-		if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED) &&
-			!IS_ALIGNED(attr->ia_size,
-			F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
+		if (f2fs_is_compress_released(inode) &&
+		    !IS_ALIGNED(attr->ia_size,
+				F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
 			return -EINVAL;
 
 		if (f2fs_is_pinned_file(inode)) {
@@ -2368,6 +2367,17 @@ static long f2fs_fallocate(struct file *file, int mode,
 		goto out;
 	}
 
+	/*
+	 * A released compressed file has given up the blocks reserved for its
+	 * clusters.  Preallocating into it reserves blocks in those clusters
+	 * without the accounting F2FS_IOC_RESERVE_COMPRESS_BLOCKS maintains,
+	 * leaving i_compr_blocks stale, so refuse it like a write.
+	 */
+	if (f2fs_is_compress_released(inode)) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	ret = file_modified(file);
 	if (ret)
 		goto out;
@@ -3334,8 +3344,8 @@ static int f2fs_defragment_range(struct f2fs_sb_info *sbi,
 				F2FS_BYTES_TO_BLK(sbi, range->start + range->len),
 				F2FS_BLK_ALIGN(sbi, i_size_read(inode)));
 
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED) ||
-		f2fs_is_atomic_file(inode)) {
+	if (f2fs_is_compress_released(inode) ||
+	    f2fs_is_atomic_file(inode)) {
 		err = -EINVAL;
 		goto unlock_out;
 	}
@@ -4817,8 +4827,7 @@ static int f2fs_reserve_compress_blocks(struct file *filp, unsigned long arg)
 
 	inode_lock(inode);
 
-	if (!f2fs_compressed_file(inode) ||
-		!is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+	if (!f2fs_is_compress_released(inode)) {
 		ret = -EINVAL;
 		goto unlock_inode;
 	}
@@ -5779,7 +5788,7 @@ static ssize_t f2fs_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (IS_IMMUTABLE(inode))
 		return -EPERM;
 
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED))
+	if (f2fs_is_compress_released(inode))
 		return -EPERM;
 
 	count = generic_write_checks(iocb, from);
-- 
2.20.1
