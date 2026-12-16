Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386277;
	b=vpOmXJD9yOovHentiMd0UFgDMbiAMudo1DJdAHNJDHGhxlC9ujVg7RnKy+gIzox43/IO
	 TOMSecSlTCkr3LTL8Tbyr5mHQx7kamo27jAGe8aS2G1MczaCeHV1KP2D6FOncqe05kDmY
	 F75LwDf/c344clpbhpbqda8xcMaLyjPS6KnW+RJqkUuoVSrh3zTpGPHsfEiFp9JJ0YBBi
	 CsLROsppKRVzS3RcfYFIfp7Hj175KimVXJ820eyyeLApiXDVDwLjEOksuc8hwtmYO+6qW
	 yaEr2yCHil9luyypby9jlSo5foCuSf9+JG1U7SD1xRki4YYLKPHbZSfuXbJBy0Cm1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=axGV/TxqMmk571KZp0ZuKo2kJR4vyqGhoRRlqmUEtwY=;
	b=exj41HgdDHrjB64jHEBMVZuslE0M/MlhqUcK9WTbMJBlOD1QNyvCdVwP8w7UXhANG6UP
	 /lQBZ70dZE/T4U/VVwe7ziOyBbWvHRpMzfbWauMdIxp7V0vifwo0BHWq+GW/KPsGiBf9B
	 /5SRGGGNsG4MHpXNiDNuPA2s8HOdoS+1506Imh376M7rTCsfe404A/5Yj48cGsTwGbpUs
	 tJYISQX6YtYwdeQmhnXps24eBvSAgzendFqA/JOP7vxHookMzSCjDgpujpikWMYo1qTrI
	 syY6N7HnjH0e+fgs1nT9F//GLpKCouuJi05+E5ptu7Ak3pzbGVsUwT9FajYnskB/miw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiNVADjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A887E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiNVADjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3A0E1F00936;
	Wed, 16 Dec 2026 01:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386277;
	bh=axGV/TxqMmk571KZp0ZuKo2kJR4vyqGhoRRlqmUEtwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XiNVADjS1iI7Zlu1LWXbVkphJWxNo33u2pdroyyqJb2kr7zA3AKSmiNrbTbXQadfF
	 VbfRH6TfoD46ifjNdQNN7bLOzSE+xBXIRWeMIuk8EsVEj3PYQGpg6Lvf6xVzO9hGfo
	 33N52MYpw/aphJwasA5M9npgOXAgv25DWJXKlTmvplKiAKQPQi/9wjfdrc7qyAIwCV
	 UXUYYX6eUWZuUwy6DfrfzNJlhSOxUOflfLUsazzCbNUPYabIZHwAr1rbVW9LqezpkQ
	 7PwdbvvnSQdYMuMlfl3HKyYeoDecc6f9va3uPqqrJGVNMrEkU3I8S2uxKDuiGtQLGn
	 YpGgp7H/KheeQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: YanXin Li <fadouse@pm.me>,
	Gao Xiang <xiang.gao@docker.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] erofs: validate fsoffset alignment and fix metadata reads
Date: Tue, 15 Dec 2026 20:57:55 -0500
Message-ID: <20261216015747.1476473-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216015747.1476473-1-sashal@kernel.org>
References: <2026121553-directive-spendable-b4cd@gregkh>
 <20261216015747.1476473-1-sashal@kernel.org>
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

From: YanXin Li <fadouse@pm.me>

[ Upstream commit c9f1f6a547f699016bbe3425ea34828b042139c7 ]

For block-backed mounts, fsoffset is validated too late, allowing
out-of-bounds reads of the superblock, its checksum and compression
configurations.  Metadata copies also ignore the backing offset.

On a 4 KiB-page kernel with Generic KASAN, reproduce by placing a
1 KiB-block image after a 3072-byte prefix in a loop backing file.
With /dev/loopN exposing the whole file, run:

  mount -t erofs -o fsoffset=3072 /dev/loopN /mnt

The superblock falls in the next page, past the mapped page:

  BUG: KASAN: use-after-free in erofs_fc_fill_super+0x2b04/0x36c0
  Read of size 4 at addr ffff88800f8c1000 by task test_erofs_fsof/102
  ...
  erofs_fc_fill_super
  get_tree_bdev_flags
  erofs_fc_get_tree
  vfs_get_tree
  fc_mount
  path_mount
  __x64_sys_mount

Fix this by validating sector alignment upfront, mapping the superblock
at its actual offset, checking block alignment before checksumming and
including the backing offset when bounding metadata copies.

Fixes: c36ec00d7f67 ("erofs: add 'fsoffset' mount option to specify filesystem offset")
Cc: stable@vger.kernel.org
Signed-off-by: YanXin Li <fadouse@pm.me>
[ Gao Xiang: adjust the logic a bit and refine the commit message. ]
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/erofs/super.c | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 80e8e49bbcb50..e550d00bce0b3 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -38,9 +38,9 @@ void _erofs_printk(struct super_block *sb, const char *fmt, ...)
 	va_end(args);
 }
 
-static int erofs_superblock_csum_verify(struct super_block *sb, void *sbdata)
+static int erofs_superblock_csum_verify(struct super_block *sb,
+					struct erofs_super_block *dsb)
 {
-	struct erofs_super_block *dsb = sbdata + EROFS_SUPER_OFFSET;
 	u32 len = 1 << EROFS_SB(sb)->blkszbits, crc;
 
 	if (len > EROFS_SUPER_OFFSET)
@@ -109,8 +109,8 @@ void *erofs_read_metadata(struct super_block *sb, struct erofs_buf *buf,
 	*lengthp = len;
 
 	for (i = 0; i < len; i += cnt) {
-		cnt = min_t(int, sb->s_blocksize - erofs_blkoff(sb, *offset),
-			    len - i);
+		cnt = min_t(int, len - i, sb->s_blocksize -
+				erofs_blkoff(sb, buf->off + *offset));
 		ptr = erofs_bread(buf, *offset, true);
 		if (IS_ERR(ptr)) {
 			kfree(buffer);
@@ -268,16 +268,14 @@ static int erofs_read_superblock(struct super_block *sb)
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
 	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
 	struct erofs_super_block *dsb;
-	void *data;
 	int ret;
 
-	data = erofs_read_metabuf(&buf, sb, 0, false);
-	if (IS_ERR(data)) {
-		erofs_err(sb, "cannot read erofs superblock: %pe", data);
-		return PTR_ERR(data);
+	dsb = erofs_read_metabuf(&buf, sb, EROFS_SUPER_OFFSET, false);
+	if (IS_ERR(dsb)) {
+		erofs_err(sb, "cannot read erofs superblock: %pe", dsb);
+		return PTR_ERR(dsb);
 	}
 
-	dsb = (struct erofs_super_block *)(data + EROFS_SUPER_OFFSET);
 	ret = -EINVAL;
 	if (le32_to_cpu(dsb->magic) != EROFS_SUPER_MAGIC_V1) {
 		erofs_err(sb, "cannot find valid erofs superblock");
@@ -289,6 +287,11 @@ static int erofs_read_superblock(struct super_block *sb)
 		erofs_err(sb, "blkszbits %u isn't supported", sbi->blkszbits);
 		goto out;
 	}
+	if (sbi->dif0.fsoff & ((1UL << sbi->blkszbits) - 1)) {
+		erofs_err(sb, "fsoffset %llu is not aligned to block size %lu",
+			  sbi->dif0.fsoff, 1UL << sbi->blkszbits);
+		goto out;
+	}
 	if (dsb->dirblkbits) {
 		erofs_err(sb, "dirblkbits %u isn't supported", dsb->dirblkbits);
 		goto out;
@@ -296,7 +299,7 @@ static int erofs_read_superblock(struct super_block *sb)
 
 	sbi->feature_compat = le32_to_cpu(dsb->feature_compat);
 	if (erofs_sb_has_sb_chksum(sbi)) {
-		ret = erofs_superblock_csum_verify(sb, data);
+		ret = erofs_superblock_csum_verify(sb, dsb);
 		if (ret)
 			goto out;
 	}
@@ -569,6 +572,9 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 			clear_opt(&sbi->opt, DIRECT_IO);
 		break;
 	case Opt_fsoffset:
+		if (result.uint_64 & (SECTOR_SIZE - 1))
+			return invalfc(fc, "fsoffset %llu is not " __stringify(SECTOR_SIZE) "-byte aligned",
+				       result.uint_64);
 		sbi->dif0.fsoff = result.uint_64;
 		break;
 	case Opt_inode_share:
@@ -758,9 +764,6 @@ static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 			return -EINVAL;
 		}
 	}
-	if (sbi->dif0.fsoff & (sb->s_blocksize - 1))
-		return invalfc(fc, "fsoffset %llu is not aligned to block size %lu",
-			       sbi->dif0.fsoff, sb->s_blocksize);
 
 	if (test_opt(&sbi->opt, DAX_ALWAYS) && sbi->blkszbits != PAGE_SHIFT) {
 		erofs_info(sb, "unsupported blocksize for DAX");
-- 
2.53.0

