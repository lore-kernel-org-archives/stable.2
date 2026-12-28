Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466803;
	b=X9kr8Uow/KoHrtJqUg20jKBcdLaRwj0rnDyCPkhlh9WJcx7UocDvyLU6LOD/X5lIXM1I
	 YMCM+vKOMeHJYeFBZnwF9lhm/F4fQQOFg3i/NqnedxHfxbPiChsGjMF2J8AyPp0GuCw9m
	 dD3m2GFbgdZImBDgHJLweQ1SUvJb1mGCPoEpVqoA1YQkVFKnl/xGHT1RK6hxWmnxMivo2
	 8Xxk4e7BEv+HkPH0jtj4FHDkMjU795Pwl9PBAG1dUir8J6SDhKStPtD2B6RVaxbRKpYd/
	 4uO+ruyPprAUjPDwZIFG17mvbhuSZVjSmNPEAjmcWf0fDzIJqlkcU3yeszNEZ8HJ/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466803;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RSa2ZPiFPW2m25mqq69Ch/xcdeC28yVlCKMTBTU9VF0=;
	b=AvPExiA3nxKGqNmz4mL4erUG4pE2gnVr1yZxCdMZEEcmIxwDfTUc5HJNOSSYHhpYqxdw
	 OUEv+TVLl5qoCLgWHkSnJ/n5nOsVeM12eT/EL429uh9BYYdHP7SdLmge++bp2wjxyLe3a
	 1M3OIFoATHcs2BGac7WBkaZj0bRIFSpbQbslFkdlhOOuZ/3mHHXE7s5/ozg6YNbCstStT
	 5hGpyCmw002ur06grI+wXMjQMH8NkAt9NQCfZ20uTaNCl3gCxaBzOCxxC7IFD+00Tn/FF
	 PAjFVBiENEYn9qaY9MlQseHK2yMSJbwIsa9CU0m/Ybg1beofAwXDs1hxEwjmuk8KEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mQX+aqAM;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379EB606A68E
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379EB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mQX+aqAM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=RS
	a2ZPiFPW2m25mqq69Ch/xcdeC28yVlCKMTBTU9VF0=; b=mQX+aqAMwy9W0IbW+6
	sbAlMplnCledbrcWgtkzGlrTxC4vYQlIUd2AOYusHbohY6QKfIIKkgcv14gLSoVd
	rznDl6wRKFycj7F0jG7Ee22x8ca2CfP5k1kIZ0VnrJXUhwC1Soah4RilTFcqUA9P
	QVpg5YCvuAZhH72Ezy7DZ071Y=
Received: from shaos.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHH0PebDJrpluHOg--.14543S2;
	Mon, 28 Dec 2026 22:06:23 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Cc: chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: reject unsafe size changes on released compressed files
Date: Mon, 28 Dec 2026 14:06:22 +0000
Message-Id: <20261228140622.3605772-1-shawnq1@163.com>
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
X-CM-TRANSID:PigvCgDHH0PebDJrpluHOg--.14543S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGr4xWrW7Ary7JryftrWfAFb_yoW5Zr1xpF
	yrKa1rGrZ8WFy7WrnakF4F93WF9Fn2kr4UWrZxX3WayFn8Gw1SqFyxt34j9FZ8Jr48Gr1q
	qanFg3W5uwn8GrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jeXdbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R+5x2sybN+RuwAA3Q



f2fs_zero_post_eof_page() writes back the partial last page when strict
fsync mode extends a file. If compressed blocks were released, this can
turn released cluster slots into raw writes and corrupt file data and
block accounting.

Keep rejecting non-cluster-aligned size changes on released compressed
files. Also reject growth in strict mode when the old EOF is not page
aligned, because that is the case that writes back the released tail
cluster. Cluster-aligned sparse growth from a page-aligned old EOF does
not write the old tail page and remains allowed.

Check the rejected size conditions before setattr_prepare() handles
ATTR_KILL_PRIV, but still run setattr_prepare() with that bit removed.
This preserves its size and permission checks without removing file
capabilities for a truncate that will fail.

Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file size")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/file.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/f2fs/file.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad45..ebc8720ea2531 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1126,18 +1126,45 @@ static void __setattr_copy(const struct mnt_idmap *idmap,
 #define __setattr_copy setattr_copy
 #endif
 
+static bool f2fs_compress_released_size_invalid(struct inode *inode,
+						loff_t new_size)
+{
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	loff_t old_size = i_size_read(inode);
+
+	if (!is_inode_flag_set(inode, FI_COMPRESS_RELEASED))
+		return false;
+
+	if (!IS_ALIGNED(new_size, F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
+		return true;
+
+	return F2FS_OPTION(sbi).fsync_mode == FSYNC_MODE_STRICT &&
+		new_size > old_size && !IS_ALIGNED(old_size, PAGE_SIZE);
+}
+
 int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct iattr *attr)
 {
 	struct inode *inode = d_inode(dentry);
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	bool invalid_compress_size = false;
+	bool killpriv = attr->ia_valid & ATTR_KILL_PRIV;
 	int err;
 
 	if (unlikely(f2fs_cp_error(sbi)))
 		return -EIO;
 
+	if (attr->ia_valid & ATTR_SIZE)
+		invalid_compress_size =
+			f2fs_compress_released_size_invalid(inode, attr->ia_size);
+	if (invalid_compress_size && killpriv)
+		attr->ia_valid &= ~ATTR_KILL_PRIV;
+
 	err = setattr_prepare(idmap, dentry, attr);
+	if (invalid_compress_size && killpriv)
+		attr->ia_valid |= ATTR_KILL_PRIV;
 	if (err)
 		return err;
 
@@ -1160,9 +1187,7 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			return -EPERM;
 		if (!f2fs_is_compress_backend_ready(inode))
 			return -EOPNOTSUPP;
-		if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED) &&
-			!IS_ALIGNED(attr->ia_size,
-			F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
+		if (invalid_compress_size)
 			return -EINVAL;
 
 		if (f2fs_is_pinned_file(inode)) {

