Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386516;
	b=cZE+oGdIFxh0ZRifgvfI7gqgCeleJ3L8JSb+2C+CHGiZp16K5YZB4eOuuzRF6oxXYqOz
	 iYf+LFTj4LWeXFzoj9y4rNR3BFbS3pOh1WSrAfHsTlMwwRCtH3KP747gqRdEpW5ps1iMe
	 hz1sO81asXsis1eeCUdGmCddfCf6qqAo5k/wsv2+UOuMbpgaD+UJevquwgzxF1Ji+OuGi
	 V8vmd6kslOp2Wve0Q9m6GxqhVKEPRohrxRlXXJmR+wKYkhX9PEgXAvcpHZIqwpy8De2Zi
	 6cyrtFJueWecScisP5HvpGqOQCHlA9NYSmkk+kmPIC1VZA7Ndiq5+sZYAmvbgsDn/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FSd/2pzYWKEnzy9kenmV+k7TadQc3WDfsu69m/v8EM8=;
	b=jRv6YE2NgRYZg4SuF27FLl3TjHlw5aCq6+ODKJOrrVkwRKT6uL9oTC3Fs2tsUAKRTtbC
	 pS3Xtzw7FJXRZZce7xmUVMjgc+ZCQzonAVQKP+VEdymz+mLWs6vyhsDAyRaRk6MafzeF8
	 3iuwlrZE/TfI/74VfzSwdXo0gwZRxiInvqOZ1hWftaKQiSxt/4hNODv2khafVn3RP5laJ
	 R3hGcfciZuvo6kPtOZiKhO7ESktHsyrGHA3zUj1LmKgwXPAZKTnz0CNus6a++cfA+gnmR
	 Yx2ag7g608ct6VcwK1maV8AT+/lJQW+nzKmwlC7G4Vumu+xnDqdoLpa0wBJZ6lL/Xtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbR3NL02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED76606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbR3NL02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230441F00936;
	Wed, 16 Dec 2026 02:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386516;
	bh=FSd/2pzYWKEnzy9kenmV+k7TadQc3WDfsu69m/v8EM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FbR3NL02DIgMPB+7VQ7Xix/DDtUuIw7/vN3UBav65eQZKxbIgoJ240OUbS3nvdrV3
	 I0GXePSFViMz8Q571sq1tU5F6V9EOKcMJm3DpeAB/zVUyw/TNZUkjhlJNY0bdPWoOT
	 W4P5rZcimAVDhVFnNpZ9rx3ALBm0b5fydUeU7lu/43uSrKQ2SFvxvjWIMaLAvGVLhZ
	 R2t7MPf3PePmMrah7BQJyo9sOXbDNulkADbEusLuLriRSbep9Yun9aRsMQjaEQwd1K
	 8yEBmJXCsm0JwPM3ghUA576zDG5BxYBshd3isTYCChQTsY4cdfl4G9qPGVn8SwG4kI
	 6HW6u+IOS//YA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: YanXin Li <fadouse@pm.me>,
	Gao Xiang <xiang.gao@docker.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] erofs: validate fsoffset alignment and fix metadata reads
Date: Tue, 15 Dec 2026 21:01:55 -0500
Message-ID: <20261216020114.1484453-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121553-repave-factsheet-193b@gregkh>
References: <2026121553-repave-factsheet-193b@gregkh>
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
[ sashal: Preserved the existing rejection of nonzero filesystem offsets in FS-Cache mode. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/erofs/super.c | 37 +++++++++++++++++++------------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index eaaf80c40bc20..8f3e4f2fa6c4a 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -37,9 +37,9 @@ void _erofs_printk(struct super_block *sb, const char *fmt, ...)
 	va_end(args);
 }
 
-static int erofs_superblock_csum_verify(struct super_block *sb, void *sbdata)
+static int erofs_superblock_csum_verify(struct super_block *sb,
+					struct erofs_super_block *dsb)
 {
-	struct erofs_super_block *dsb = sbdata + EROFS_SUPER_OFFSET;
 	u32 len = 1 << EROFS_SB(sb)->blkszbits, crc;
 
 	if (len > EROFS_SUPER_OFFSET)
@@ -108,8 +108,8 @@ void *erofs_read_metadata(struct super_block *sb, struct erofs_buf *buf,
 	*lengthp = len;
 
 	for (i = 0; i < len; i += cnt) {
-		cnt = min_t(int, sb->s_blocksize - erofs_blkoff(sb, *offset),
-			    len - i);
+		cnt = min_t(int, len - i, sb->s_blocksize -
+				erofs_blkoff(sb, buf->off + *offset));
 		ptr = erofs_bread(buf, *offset, true);
 		if (IS_ERR(ptr)) {
 			kfree(buffer);
@@ -282,16 +282,14 @@ static int erofs_read_superblock(struct super_block *sb)
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
 	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
 	struct erofs_super_block *dsb;
-	void *data;
 	int ret;
 
-	data = erofs_read_metabuf(&buf, sb, 0, false);
-	if (IS_ERR(data)) {
-		erofs_err(sb, "cannot read erofs superblock");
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
@@ -303,6 +301,11 @@ static int erofs_read_superblock(struct super_block *sb)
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
@@ -310,7 +313,7 @@ static int erofs_read_superblock(struct super_block *sb)
 
 	sbi->feature_compat = le32_to_cpu(dsb->feature_compat);
 	if (erofs_sb_has_sb_chksum(sbi)) {
-		ret = erofs_superblock_csum_verify(sb, data);
+		ret = erofs_superblock_csum_verify(sb, dsb);
 		if (ret)
 			goto out;
 	}
@@ -556,6 +559,9 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 #endif
 		break;
 	case Opt_fsoffset:
+		if (result.uint_64 & (SECTOR_SIZE - 1))
+			return invalfc(fc, "fsoffset %llu is not " __stringify(SECTOR_SIZE) "-byte aligned",
+				       result.uint_64);
 		sbi->dif0.fsoff = result.uint_64;
 		break;
 	}
@@ -718,13 +724,8 @@ static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 		}
 	}
 
-	if (sbi->dif0.fsoff) {
-		if (sbi->dif0.fsoff & (sb->s_blocksize - 1))
-			return invalfc(fc, "fsoffset %llu is not aligned to block size %lu",
-				       sbi->dif0.fsoff, sb->s_blocksize);
-		if (erofs_is_fscache_mode(sb))
-			return invalfc(fc, "cannot use fsoffset in fscache mode");
-	}
+	if (sbi->dif0.fsoff && erofs_is_fscache_mode(sb))
+		return invalfc(fc, "cannot use fsoffset in fscache mode");
 
 	if (test_opt(&sbi->opt, DAX_ALWAYS) && sbi->blkszbits != PAGE_SHIFT) {
 		erofs_info(sb, "unsupported blocksize for DAX");
-- 
2.53.0

