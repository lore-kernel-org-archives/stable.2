Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089677;
	b=ZDFe8vfCgJU5yMk02jv3iKNz3Co3SzK9M2f8re0im1L5rsCysl7xxDjhXwjhZW/mMfhj
	 SCAekQOH8X+KQTnP5OMmGzeFszTHeBFkV+GCDOFsBZE0g6XCwIXmDWJDtjhzI5E6s43Yj
	 FkvxcVMKPxDhp1xk9L8sZTINwp1CB7A0pr+EKXti+o/xdXiayjEtL6T6bVE66+YewQycW
	 2hA429Zr59PPXYBzjCk4nZauvdeaafLfitaLv9gF159L9NivvcoPGZYa3myyoiHBBsUON
	 WcV5fdskCBoekiftKueKy/IatT8+rScyvDLCqtNyt/Dtg+IiWPAripTJFE3Ns0qGJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089677;
	h=DMARC-Filter:DKIM-Signature:Message-Id:Mime-Version:X-Original-From:
	 From:Subject:Date:To:Cc:References:X-Lms-Return-Path:Content-Type:
	 In-Reply-To:Content-Transfer-Encoding;
	bh=kFE6sWTMTI7CdSE7DSQ/UFZiM1Nws/Iu6G+2b1QZdag=;
	b=lNnvzBURBtjXy3kSMXXBc+tpJk5e/o32JoZ8Hc1qNnEKm/70muPXCPS/EgZ7WcsBgPxs
	 Io9jDfeJx4ct2ibXmr0XGn0O/H1TFfuqj1tR7zkOBR+QsKOqzKMi0cA5yzR/S/YNiYQqd
	 CqxfTwMuihBEfxHEcjEuFW31mRI16sAuHpp6mI9ZGFHH0tDGD7/AipILi0r8pfxE/2d2s
	 E2D5XXyudiPKx6d7YENIcCsSyzW5wmRwvLEXMOsVuXcXFpkhwhhfDawqdWo09snX/PB/2
	 OW2nU5keQQJe4+V4oS3ILSroat+TNAo6IPRpFRQ/NxB/KhRraAJ/wt9lwWplQ9DJbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AONTRw6s;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4B1606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 01:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AONTRw6s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796089672; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=kFE6sWTMTI7CdSE7DSQ/UFZiM1Nws/Iu6G+2b1QZdag=;
 b=AONTRw6sQYyU2fR7mV5RCfHrgrarEGrfh5tRZSvY+89sKZWe0dmNBYYuEvnYOLsUigEj5U
 Xa4coBcOBkYktb5PHCm5uuPqsZQEKWxyaDloVIPU0gLM7DQaWxqxzVIi/s2E+Prqn+dDlv
 vEVAyviVT9EE1FedSu/PxQtgY3w3sZPPSy8LFXbDfGZo8hOZ6TV3WxaOzQe22TY4ZoqpEk
 B/Ia490Z7hU2Hm+2iljs7v1IrTR7P6NljbGQmcf0z8NnEgsy8GSh3cmJAXmEVB63egslQp
 QLDvOujsmFoTABdMbbiw00Wq5fg7lqCxuNR828WehZwmBZ7FjfVart4Qeoo7Bg==
Message-Id: <20261201094725.1223999-2-maxing.lan@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH v4 1/2] ext4: fall back to full commit for unlinked or orphan inodes in fast commit
Date: Tue, 01 Dec 2026 09:47:26 +0800
To: <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>, "Jan Kara" <jack@suse.cz>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, 
	"Harshad Shirwadkar" <harshadshirwadkar@gmail.com>, 
	<stable@vger.kernel.org>
References: <20261201094725.1223999-1-maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b0e2746+ba3292+vger.kernel.org+maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261201094725.1223999-1-maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit

Fast commit does not log orphan list updates (s_last_orphan or orphan
file).  When a fast commit snapshots a tracked inode that is unlinked
or on the orphan list, crash recovery fails in two ways:

1. Unlinked open inode (open+unlink, overwrite rename over an open
   file, or O_TMPFILE): the inode has i_nlink == 0 and stays on s_fc_q
   until closed.  Emitting EXT4_FC_TAG_INODE with i_links_count == 0
   causes ext4_fc_replay_inode() to reload it via ext4_iget() without
   EXT4_ORPHAN_FS, turning -ESTALE into -EFSCORRUPTED and aborting
   journal recovery ("JBD2: journal recovery failed").  This is
   deterministically reproduced by xfstests generic/764 with
   -O fast_commit.

2. Mid-truncate orphan inode: ext4_truncate_down() adds the inode to
   the orphan list, shrinks i_size/i_disksize, and stops its handle
   before ext4_truncate() frees blocks.  Snapshotting the inode in
   this window logs the shrunk i_size with unfreed extents and no
   orphan entry, causing e2fsck to report "end of extent exceeds
   allowed value".

Return -ECANCELED from ext4_fc_snapshot_inode() when i_nlink == 0,
ext4_inode_orphan_tracked(inode) is true, or raw i_links_count == 0 so
ext4_fc_commit() falls back to a full JBD2 commit.  Normal unlinks of
closed files and completed truncates remain fast-commit eligible.

Also add KUnit coverage in test_fc_snapshot_inode_and_ranges() for
i_nlink == 0 and EXT4_STATE_ORPHAN_FILE fallback.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/fast_commit-test.c | 18 ++++++++++++++++++
 fs/ext4/fast_commit.c      | 17 +++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2c..2d342cabb4cf7 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -1752,6 +1752,24 @@ static void test_fc_snapshot_inode_and_ranges(struct kunit *test)
 			  ext4_test_inode_state(file2, EXT4_STATE_FC_COMMITTING));
 	KUNIT_EXPECT_NOT_NULL(test, EXT4_I(file2)->i_fc_snap);
 	kvfree(inodes);
+
+	/*
+	 * 8) Unlinked (i_nlink == 0) or orphan-tracked inodes force fallback
+	 *    via -ECANCELED.
+	 */
+	clear_nlink(file1);
+	KUNIT_EXPECT_EQ(test,
+			ext4_fc_snapshot_inode_test(file1, 0, &nr_ranges,
+						    &snap_err),
+			-ECANCELED);
+	set_nlink(file1, 1);
+
+	ext4_set_inode_state(file1, EXT4_STATE_ORPHAN_FILE);
+	KUNIT_EXPECT_EQ(test,
+			ext4_fc_snapshot_inode_test(file1, 0, &nr_ranges,
+						    &snap_err),
+			-ECANCELED);
+	ext4_clear_inode_state(file1, EXT4_STATE_ORPHAN_FILE);
 }
 
 /* =========================================================================
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f8..fd98f7b54fc0f 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1119,6 +1119,18 @@ static int ext4_fc_snapshot_inode(struct inode *inode,
 	int ret;
 	int alloc_ctx;
 
+	/*
+	 * Fast commit does not log orphan list updates, and
+	 * ext4_fc_replay_inode() reloads replayed inodes with
+	 * EXT4_IGET_NORMAL, which rejects i_nlink == 0 inodes with
+	 * -ESTALE (causing journal recovery to abort with -EFSCORRUPTED).
+	 * Fall back to a full commit whenever a tracked inode is
+	 * currently unlinked or on the orphan list (e.g., open-unlinked,
+	 * rename-overwritten while open, O_TMPFILE, or mid-truncate).
+	 */
+	if (inode->i_nlink == 0 || ext4_inode_orphan_tracked(inode))
+		return -ECANCELED;
+
 	ret = ext4_get_inode_loc_noio(inode, &iloc);
 	if (ret) {
 		atomic64_inc(&stats->snap_fail_inode_loc);
@@ -1126,6 +1138,11 @@ static int ext4_fc_snapshot_inode(struct inode *inode,
 		return ret;
 	}
 
+	if (le16_to_cpu(ext4_raw_inode(&iloc)->i_links_count) == 0) {
+		brelse(iloc.bh);
+		return -ECANCELED;
+	}
+
 	if (ext4_test_inode_flag(inode, EXT4_INODE_INLINE_DATA))
 		inode_len = EXT4_INODE_SIZE(inode->i_sb);
 	else if (EXT4_INODE_SIZE(inode->i_sb) > EXT4_GOOD_OLD_INODE_SIZE)
-- 
2.39.5
