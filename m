Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466804;
	b=HZj8WVFmnK/WiUy27HYzfsny3V3QrtYBJgMqNNEcBvxg6ZS7v0zgMhAEFK8RJnTlu5lW
	 LLUB/Z9g4oB0RttBBu463PXqxH4awzBeS5crbnoKiDvODxaeNkF6iWyNkuqTH/F7vVlMC
	 0K1qYF4QCFVN5OmNtwXahRViWxjdWz8qCHd5qjOA5uHFqEY2BW2dTl+mYwZ+Fa4hgrwOH
	 3N6nrMvx4rmSGEWG4/ku4PTKwphvXI4XEpJvqgOooJMAIi5rTnkBk/wBBMhgyZDwRIDd6
	 18hxkgk/SfSa06A/fNQecABAsXtlMH4XwcfQRkpUt405bgCq3tyr6CVJfYo9jhdYNcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466804;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kP7OVo8uAgLj08NIutv1bJceY5nQZKkLxfWDG5RBqcg=;
	b=pqvIumfreOy/4pa/k+Holt6xWMrEpdq3LRwrj5x+ZicmeZuNNeUEsm7S8vKCqPdpZy8b
	 7JSjcU+qmiVfaQbeiaFFs+5MjepMtA8gstgbzG02/BndpYKw3jNwZq35JPQoy83tteUS4
	 DkiF640qE8+wUWdNKraMrEY1vQ6a7VxAV1iuQgJ5bx29WF/xVub63+PCRS6OG6S7Rrkbx
	 zCS3k134VVCvQGLwu6OARjBDcFSxp8znladBB1eEh4Cjhl0SjDfYUkPsn6Azohz+Zu5Xe
	 lttcW1uaCRWjwy5UWQcd/Vda+zPeue+4lpiUGndQqpsAAnH38b3L33LGXc9tesIiTgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LtK7AFyn;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F177D606A68D
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F177D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LtK7AFyn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=kP
	7OVo8uAgLj08NIutv1bJceY5nQZKkLxfWDG5RBqcg=; b=LtK7AFynccw28Jv0R+
	jE9hdiQjGh1CsExG/3cWBf+RNaD1ib/KWpScTatLOBWFzcDxllX0+2ROONUgalON
	pQUciBT+0N7QxYiYSCeDi0U5ha+8A25ehzjuFF2aQoBYDHR2+Y+hl1MbJumZS4Y/
	TUG2h64q3rBuahSIVVDRz3LLQ=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3fyHdbDJrmxu1Rw--.4957S2;
	Mon, 28 Dec 2026 22:06:21 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Cc: chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: preserve atomic file blocks on failed writes
Date: Mon, 28 Dec 2026 14:06:21 +0000
Message-Id: <20261228140621.3605754-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3fyHdbDJrmxu1Rw--.4957S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4fAr4kKw17Wr4fZrW7CFg_yoWrXr43pr
	Z8K3W5G395Wry7Wrn5Xa1Uur1Fg3WkG3yUu3929a18Zrn8Wwn3K3W0vFyYgFWUtrWkJw4j
	qr4jkrZrJr1UAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jeZXrUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R65x2sybN6RlgAA39

Atomic replace sets the visible size of the original inode to zero
while keeping its committed blocks for rollback. Buffered writes use the
COW inode, but write preallocation and failed-write cleanup can still
modify or truncate the original inode. setattr() and non-truncating
fallocate() also bypass the COW path.

Skip write preallocation for atomic files and direct failed-write block
cleanup to the COW inode. Reject size changes and fallocate while atomic
writing is active, so those operations cannot mutate the committed mapping
outside the transaction.

Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/file.o and fs/f2fs/data.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/f2fs/data.c |    5 ++++-
 fs/f2fs/file.c |   16 ++++++++++------
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 7c5aa95b7da85..d76dc6bbfb6e0 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -3883,6 +3883,7 @@ static int f2fs_write_data_pages(struct address_space *mapping,
 
 void f2fs_write_failed(struct inode *inode, loff_t to)
 {
+	struct inode *truncate_inode = inode;
 	loff_t i_size = i_size_read(inode);
 
 	if (IS_NOQUOTA(inode))
@@ -3894,7 +3895,9 @@ void f2fs_write_failed(struct inode *inode, loff_t to)
 		filemap_invalidate_lock(inode->i_mapping);
 
 		truncate_pagecache(inode, i_size);
-		f2fs_truncate_blocks(inode, i_size, true);
+		if (f2fs_is_atomic_file(inode))
+			truncate_inode = F2FS_I(inode)->cow_inode;
+		f2fs_truncate_blocks(truncate_inode, i_size, true);
 
 		filemap_invalidate_unlock(inode->i_mapping);
 		f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad45..b10ab7b6be544 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1154,6 +1154,8 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		return -EPERM;
 
 	if ((attr->ia_valid & ATTR_SIZE)) {
+		if (f2fs_is_atomic_file(inode))
+			return -EOPNOTSUPP;
 		if (mapping_large_folio_support(inode->i_mapping))
 			return -EOPNOTSUPP;
 		if (IS_DEVICE_ALIASING(inode))
@@ -2120,10 +2122,10 @@ static long f2fs_fallocate(struct file *file, int mode,
 	 * can be used by applications. Atomic files should not either, since
 	 * these modify the original inode directly and break atomicity.
 	 */
-	if ((f2fs_compressed_file(inode) || f2fs_is_pinned_file(inode) ||
-	     f2fs_is_atomic_file(inode)) &&
-		(mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_COLLAPSE_RANGE |
-			FALLOC_FL_ZERO_RANGE | FALLOC_FL_INSERT_RANGE))) {
+	if (f2fs_is_atomic_file(inode) ||
+	    ((f2fs_compressed_file(inode) || f2fs_is_pinned_file(inode)) &&
+	     (mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_COLLAPSE_RANGE |
+			FALLOC_FL_ZERO_RANGE | FALLOC_FL_INSERT_RANGE)))) {
 		ret = -EOPNOTSUPP;
 		goto out;
 	}
@@ -5698,7 +5700,8 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	/* Possibly preallocate the blocks for the write. */
 	target_size = iocb->ki_pos + iov_iter_count(from);
-	preallocated = f2fs_preallocate_blocks(iocb, from, dio);
+	preallocated = f2fs_is_atomic_file(inode) ? 0 :
+			f2fs_preallocate_blocks(iocb, from, dio);
 	if (preallocated < 0) {
 		ret = preallocated;
 	} else {
@@ -5715,7 +5718,8 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	/* Don't leave any preallocated blocks around past i_size. */
-	if (preallocated && i_size_read(inode) < target_size) {
+	if (preallocated && !f2fs_is_atomic_file(inode) &&
+	    i_size_read(inode) < target_size) {
 		f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
 		filemap_invalidate_lock(inode->i_mapping);
 		if (!f2fs_truncate(inode))

