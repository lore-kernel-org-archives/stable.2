Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511498;
	b=of38MPfs4RlrvODiMJo18Y6hLjYXebUV8exvrunBCvuO9ltA8FIELBKkQDVGvPzbXb80
	 3eSlACXfj9iadMEoPEFJBN0H5wmDjAod5XbGIzqwyNu93g+LwtWtI1zn9tZCDE21fXTuN
	 h9kEqfRBdd2+w3gHSAIYM8WqIGWRd/gEHne28GbQfse4/mQ2GP0UYxPjBN+z2OXmWrcSt
	 +w0q1uY9qYz/rbq0KklngaT+lVG/Ex34Y8IXAboQsoTulYO4nlYd428HKGYRSqnJfTR4D
	 rth0hK252/lJyjxBrhPX4qqwNPr55TWwOugvVydqbn/QoMdAHt//QvApDdb0C8KPHPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=At4/8RCxsMTZC60+m/fOKfmsNu5MNvWG9dkKqHBPR+I=;
	b=PDpPlhVu278w5aHhuGxFTyYQ5zZ5iHBNP7GhVle5vvjPmxtFCoyvJycsTfsBYjkhKm3c
	 fJtF1XKb+PiLIc1Pjcenb5QptNpzYCK6dtLyb+S/IL9UsAWzdr3UMWAU+BxfGyE1gBVpv
	 /6t3AFW/gALiMLYQcUzgrZEkhMTKeroiWe7yXjzgyXZOqChoBH7lCx7v1wfTq+OcmsU1V
	 OTOGXJ3Lk1Inq/2E1QZbfWcjly2TQhBBnGxoLLKnCXEHlcI1FBuP/dwCqleeCRwFz9/FL
	 wB3gZsnuPWg6wSNs3ioHuH9S4JrX7rEzzl6VKI2gng5nI48ViWkguBjYGgeQdnRgQyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bvb/zo1r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932F0606A31F;
	Tue, 29 Dec 2026 02:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bvb/zo1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081FD1F000DA;
	Tue, 29 Dec 2026 02:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511498;
	bh=At4/8RCxsMTZC60+m/fOKfmsNu5MNvWG9dkKqHBPR+I=;
	h=From:To:Cc:Subject:Date;
	b=Bvb/zo1rd4XFdtoe+f2EpU+5oSfJzuQN8y4z0plFe41nMvx6QwrVpkdAXW1F5rgPu
	 GgMJ2sowu452/AGzNGMIaNeLrTaMPaHhC1RS6BaI72l9X8qPFJgaGgN6uJ8OONveuI
	 6xXlwlhRr/JaRX02lve6nbnD7Li91oGzwm5+IB3mFwNHa4h3pM+ARjoFrCiR490p7z
	 /geZ2AScn5jpz5lYoH8UeubBk3+r5KiDEonQ9P6N1mAQj5RStJo5+83Gw3IAMvpbix
	 7/X3b8xqhx/XwECPk9dqWFZFCUN33ebM4kKCZOgVjWy71ILAvEqiaYV6BQoVEWynj5
	 ufkXxTip1Xbsw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	syzbot+8b85865808c8908a0d8c@syzkaller.appspotmail.com,
	syzbot+942fb6ce3ac2843a1420@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] f2fs: fix to do sanity check on block_count in sanity_check_raw_super()
Date: Tue, 29 Dec 2026 02:31:32 +0000
Message-ID: <20261229023131.2696015-7-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

From: Chao Yu <chao@kernel.org>

syzbot reported hung tasks in f2fs_balance_fs() and f2fs_llseek() on
crafted images whose superblock declares a block_count (e.g. 16384
blocks) larger than the backing device (5053 blocks / 40427 sectors):

  attempt to access beyond end of device
  loop0: rw=0, sector=88936, nr_sectors = 8 limit=40427

  INFO: task kworker/u8:12:3318 blocked for more than 143 seconds.
        Not tainted syzkaller #0
  Workqueue: writeback wb_workfn (flush-7:0)
  Call Trace:
   <TASK>
   __schedule+0x1760/0x5ba0
   rt_mutex_schedule+0x76/0xf0
   __rt_mutex_slowlock_locked+0x1f86/0x25f0
   rwbase_write_lock+0x14c/0x780
   f2fs_down_write_trace+0x34/0x1f0
   f2fs_balance_fs+0x5d1/0x810
   f2fs_write_inode+0x369/0x510
   __writeback_single_inode+0x6a0/0x1230
   writeback_sb_inodes+0x9db/0x1aa0
   __writeback_inodes_wb+0x114/0x250
   wb_writeback+0x42f/0xad0
   wb_workfn+0xc98/0x10f0
   </TASK>

  INFO: task syz.1.23:6086 blocked for more than 143 seconds.
        Tainted: G        W           syzkaller #0
  Call Trace:
   <TASK>
   __schedule+0x16f3/0x4c20
   rt_mutex_schedule+0x77/0xf0
   __rt_mutex_slowlock_locked+0x1e04/0x25e0
   __rwbase_read_lock+0xbc/0x180
   down_read+0x127/0x1f0
   f2fs_llseek+0x1e5/0x1840
   __x64_sys_lseek+0x155/0x1f0
   </TASK>

In sanity_check_raw_super(), raw_super->block_count is validated only
against segment_count and never against the backing block device size.
On an oversized image, mount succeeds and the main area extends past
the end of the device. When foreground GC (f2fs_balance_fs() ->
f2fs_gc()) selects a victim segment beyond the device end, every read
fails in bio_check_eod(). Because no blocks can be migrated
(seg_freed == 0) and no write error triggers stop_checkpoint, f2fs_gc()
loops indefinitely while holding gc_lock (and callers such as
f2fs_fallocate() hold i_rwsem), hanging writeback, checkpoint, and
concurrent lseek() threads.

Validate raw_super->block_count against the backing device capacity
during mount:
- For single-device mounts, check in sanity_check_raw_super() using
  bdev_nr_bytes(sb->s_bdev) >> le32_to_cpu(raw_super->log_blocksize)
  (since sb->s_blocksize_bits is not yet updated at that point).
  Also check the end of main area in sanity_check_area_boundary(), as
  segment0_blkaddr plus segment_count can still exceed the device when
  block_count doesn't.
- For multi-device mounts, check each device's expected block count
  against its bdev size and verify raw_super->block_count against the
  sum of all device capacities in f2fs_scan_devices().

Reported-by: syzbot+8b85865808c8908a0d8c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8b85865808c8908a0d8c
Reported-by: syzbot+942fb6ce3ac2843a1420@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=942fb6ce3ac2843a1420
Fixes: aff063e266cb ("f2fs: add super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- check the end of main area against device size as well.

 fs/f2fs/super.c | 57 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 56 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index d72369f45e61..30f5043ba741 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4028,6 +4028,14 @@ static int __f2fs_commit_super(struct f2fs_sb_info *sbi, struct folio *folio,
 	return ret;
 }
 
+/* sbi->log_blocksize and sb->s_blocksize_bits are not initialized yet */
+static u64 raw_super_dev_blocks(struct f2fs_sb_info *sbi,
+				struct f2fs_super_block *raw_super)
+{
+	return bdev_nr_bytes(sbi->sb->s_bdev) >>
+				le32_to_cpu(raw_super->log_blocksize);
+}
+
 static inline bool sanity_check_area_boundary(struct f2fs_sb_info *sbi,
 					struct folio *folio, pgoff_t index)
 {
@@ -4094,7 +4102,18 @@ static inline bool sanity_check_area_boundary(struct f2fs_sb_info *sbi,
 			  main_blkaddr, seg_end_blkaddr,
 			  segment_count_main << log_blocks_per_seg);
 		return true;
-	} else if (main_end_blkaddr < seg_end_blkaddr) {
+	}
+
+	/* multi-device image is checked in f2fs_scan_devices() */
+	if (!RDEV(0).path[0] &&
+	    main_end_blkaddr > raw_super_dev_blocks(sbi, raw_super)) {
+		f2fs_info(sbi, "MAIN_AREA end (%llu) exceeds device size (%llu blocks)",
+			  main_end_blkaddr,
+			  raw_super_dev_blocks(sbi, raw_super));
+		return true;
+	}
+
+	if (main_end_blkaddr < seg_end_blkaddr) {
 		int err = 0;
 		char *res;
 
@@ -4255,6 +4274,16 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 		return -EFSCORRUPTED;
 	}
 
+	/* multi-device image is checked in f2fs_scan_devices() */
+	if (!RDEV(0).path[0] &&
+	    le64_to_cpu(raw_super->block_count) >
+				raw_super_dev_blocks(sbi, raw_super)) {
+		f2fs_info(sbi, "block_count (%llu) exceeds device size (%llu blocks)",
+			  le64_to_cpu(raw_super->block_count),
+			  raw_super_dev_blocks(sbi, raw_super));
+		return -EFSCORRUPTED;
+	}
+
 	if (__F2FS_HAS_FEATURE(raw_super, F2FS_FEATURE_DEVICE_ALIAS) &&
 	    (!RDEV(0).path[0] || !RDEV(1).path[0])) {
 		f2fs_info(sbi, "Device aliasing requires a multi-device configuration");
@@ -5102,6 +5131,7 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
 	unsigned int max_devices = MAX_DEVICES;
 	unsigned int logical_blksize;
 	blk_mode_t mode = sb_open_mode(sbi->sb->s_flags);
+	u64 total_dev_blocks = 0;
 	int i;
 
 	/* Initialize single device information */
@@ -5174,6 +5204,24 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
 		/* to release errored devices */
 		sbi->s_ndevs = i + 1;
 
+		if (max_devices > 1) {
+			u64 bdev_blocks = bdev_nr_bytes(FDEV(i).bdev) >>
+					sbi->log_blocksize;
+			u64 expected_blocks =
+				((u64)FDEV(i).total_segments <<
+					sbi->log_blocks_per_seg) +
+				(i == 0 ?
+				 le32_to_cpu(raw_super->segment0_blkaddr) : 0);
+
+			if (expected_blocks > bdev_blocks) {
+				f2fs_info(sbi, "Device [%2d] (%s) expected blocks (%llu) exceeds device size (%llu blocks)",
+					  i, FDEV(i).path, expected_blocks,
+					  bdev_blocks);
+				return -EFSCORRUPTED;
+			}
+			total_dev_blocks += bdev_blocks;
+		}
+
 		if (logical_blksize != bdev_logical_block_size(FDEV(i).bdev))
 			sbi->aligned_blksize = false;
 
@@ -5201,6 +5249,13 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
 			  FDEV(i).total_segments,
 			  FDEV(i).start_blk, FDEV(i).end_blk);
 	}
+	if (max_devices > 1 &&
+	    le64_to_cpu(raw_super->block_count) > total_dev_blocks) {
+		f2fs_info(sbi, "block_count (%llu) exceeds total device size (%llu blocks)",
+			  le64_to_cpu(raw_super->block_count),
+			  total_dev_blocks);
+		return -EFSCORRUPTED;
+	}
 	return 0;
 }
 
-- 
2.49.0

