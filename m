Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022513;
	b=Cx94IedHMaUAk5MCsWsYjwnOCiVGe9EfxoScUdqmd1y6nfUVtUBEwxXKGK89w1L42YYa
	 X9Gctd9Es6yxlA5+bh7ekFFu2kDPqffuJljCkkKRjb6MNPXmYhYgZqGhrs4xjNBybskoc
	 +R83G0tUxAN1IooiwFXs/IuAplAg1aVh7pXcllnAFvqavWWjs22HUE3YSSbCTMRBDPb1Y
	 qfSdczhb3Ym1HM3FR+0Vf29TIR5ytGvY1AJPB9SFeKncfyrjIbMK/tLNMtDtD0UN7WeZW
	 RMpw5jkM4XhgIWPot/geHG3IF49Ks6+QUoOCwiCmF9LIRMx9ZdJNRXfVCwZdJtHr73Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eDvU/UZsdYOBzB1q7JTA3H2kOBUM7DCuOz+ajPW/NkM=;
	b=c5661rYGNSFdYnOXoO2KLgyztQF4eWU0oTeK2wNCXlDHFO8HGgLOJsM0UZHKfQI7Zs9v
	 WBLbL9/gsC4YVqdz4D1Vms0TZSE7mDbPS8gXsCTcQkAlfwr+vxn2/CzO89fKBUhwbMRvs
	 3Nd2f3yzberozOZ3Zb5myKA0cdYDRK7nmvIWER2iGUAqxoT78wgGMC6kkDXzIbW2W8FqT
	 iavVqgxZF2w0orXd1JQ4ebf7Wk39WQ9b3Msul1bxTFgH583LlVo35ZZP+2fDPmr5nNuV/
	 xkmqiWrXcbwHEz04JEW/v6aXTg1P0Se2ktfaHBLT0rfKfxH4rBmy9PCCHjXli5qig/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GO/nZ5Bc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2638606A33F;
	Wed, 23 Dec 2026 10:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GO/nZ5Bc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D112A1F000DE;
	Wed, 23 Dec 2026 10:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022513;
	bh=eDvU/UZsdYOBzB1q7JTA3H2kOBUM7DCuOz+ajPW/NkM=;
	h=From:To:Cc:Subject:Date;
	b=GO/nZ5BceQH4fDV677JjPNSwYSbjQasgKt/XGe3bVCL8Q6Rtg3WtDpAGnMhM2iBxN
	 kgyEmDLkmVLyjpQdvJQxcSjUvkfoDQFRlz+XTFLboE5VvyTeSSVSojEQsVmTRpESQ3
	 6+1vWJ9Xj3x/1Q1g1XI0iHa7YYksdU1VfTKRYKiXr7dbT1fkXF5MBitdAys2j1mYtc
	 kxxZMcUBMI2pHX+wlpGJogEDJQRB9endpoOKVzCkl4dSjxzxlL//hxGTn+2lmq9WBO
	 nQQvXkOZW7MT6CvYiOSHfKIrz4Wc2mWoYjRAtun+v+gAmdm5N7va+/3nSY/GU3oPU2
	 8yjtWY4f8JsfA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	syzbot+8b85865808c8908a0d8c@syzkaller.appspotmail.com,
	syzbot+942fb6ce3ac2843a1420@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH 1/6] f2fs: fix to do sanity check on block_count in sanity_check_raw_super()
Date: Wed, 23 Dec 2026 18:41:36 +0800
Message-ID: <20261223104141.1472321-1-chao@kernel.org>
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
 fs/f2fs/super.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index d72369f45e61..c50ad1c7a777 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4255,6 +4255,18 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 		return -EFSCORRUPTED;
 	}
 
+	if (!RDEV(0).path[0]) {
+		u64 dev_blocks = bdev_nr_bytes(sbi->sb->s_bdev) >>
+				le32_to_cpu(raw_super->log_blocksize);
+
+		if (le64_to_cpu(raw_super->block_count) > dev_blocks) {
+			f2fs_info(sbi, "block_count (%llu) exceeds device size (%llu blocks)",
+				  le64_to_cpu(raw_super->block_count),
+				  dev_blocks);
+			return -EFSCORRUPTED;
+		}
+	}
+
 	if (__F2FS_HAS_FEATURE(raw_super, F2FS_FEATURE_DEVICE_ALIAS) &&
 	    (!RDEV(0).path[0] || !RDEV(1).path[0])) {
 		f2fs_info(sbi, "Device aliasing requires a multi-device configuration");
@@ -5102,6 +5114,7 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
 	unsigned int max_devices = MAX_DEVICES;
 	unsigned int logical_blksize;
 	blk_mode_t mode = sb_open_mode(sbi->sb->s_flags);
+	u64 total_dev_blocks = 0;
 	int i;
 
 	/* Initialize single device information */
@@ -5174,6 +5187,24 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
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
 
@@ -5201,6 +5232,13 @@ static int f2fs_scan_devices(struct f2fs_sb_info *sbi)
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

