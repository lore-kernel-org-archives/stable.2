Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056753;
	b=3vG/KAikoW594ApsJviz4ghohC9Qtese5/JSgHE7Cs/aZkkj7zr9AxZOHw/4PeSdQIA5
	 INSzI182cVJGY3dmTPKNh3lsyhxGgxqncV0nfX50d650dN0AJW3hArLsD6hCMNsisCZre
	 6L7yhq8R1GufLHA46CecCtGY6vlxaHvYfrfOEa3H4IU8J1L8NPJmVxK8XUVYsdg7U4vDZ
	 su4arpVSakg8TUY4/+uKHQ8c0tq3gmX0R6Jk9mBdlVvoRxQ/tshKNZkEGAR2pJye9jPNj
	 DXpHJGLUt/Fr6JLH9TBc/nOExcIZZUp0yo9qS7DoWsbqWR59TbSYd4WZUTOL24QNiQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056753;
	h=DMARC-Filter:DKIM-Signature:From:Content-Type:To:Subject:
	 Mime-Version:X-Lms-Return-Path:Cc:Date:X-Original-From:
	 Content-Transfer-Encoding:References:Message-Id:In-Reply-To:X-Mailer;
	bh=vh0q4TNp3SCDCWFX9hWpHLXTonsf7E6wNDGy/K0+Ohw=;
	b=DEhmjBHDClexwnnXYGvvUzteuZ+ILhLFwQ9PEbY2Da1+nC7BAzooMiTVaJx9DxPyrCDc
	 wH/cQoybmF4xxP7jS2r9HRaLg3/uFl5HhAIGNAVgmz6jfQCOgOwZFf05HeeG3VISe4K86
	 SG4M1moN05m7iAa5k0xpl9pZXrQ2QnYmVI5WDlRTM2KCet1EiLfeOd7sAgktzlylXnTcu
	 GFyQDhW2zTMI9IFu/TOKlPJwXPoRFxPaRBprZ9swDTio7tTjhhkyArJF6TuSbe4EhDbK4
	 zzugCsJkBSk5xXejw7SmX8wpsv9PqftFIQv9yIK3Yag1/LjpvXRU2UtJToZkblDqCHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BL1ZAl++;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393C3606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393C3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BL1ZAl++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796056748; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vh0q4TNp3SCDCWFX9hWpHLXTonsf7E6wNDGy/K0+Ohw=;
 b=BL1ZAl++Dmi4lqbD8nNWd4YgiaBouR14Zg9jJisjrA6M4DGAsfArjlp78QAvthcIolEsB4
 FWPrsghk9YY+N8HaNCYcgxfWepQJ2xqtgJ8IqBemztdRLfY9Rp15PyyRprfRkPAzvHSHGW
 fiw4elIdxBaJocNss5W4WIIf5YuiC8GlcRkNd5ja1kvo0NVpFGndoQLsoNq1n+hnI8S8CI
 QhBWJPTSTWTEYRcbh6kTBSWKTzxD2HgJFIqCr7U8tnMaWUYbVdDQmK2BDXsD8Z7myb3HCr
 4Dg7nXG1P8VmW+Qu1+9HIX7Jxwun4gwIEBzUE+oxWahy/1ng81Wn88xgTF+cuA==
From: "Xing Ma" <maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: <linux-ext4@vger.kernel.org>
Subject: [PATCH 2/3] ext4: splice stranded fast commit staging queues before starting commit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0da6aa+87976d+vger.kernel.org+maxing.lan@bytedance.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>, "Jan Kara" <jack@suse.cz>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, 
	"Harshad Shirwadkar" <harshadshirwadkar@gmail.com>, 
	"Xin Yin" <yinxin.x@bytedance.com>, "Xing Ma" <maxing.lan@bytedance.com>, 
	<stable@vger.kernel.org>
Date: Tue,  1 Dec 2026 00:38:18 +0800
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261130163819.13819-1-maxing.lan@bytedance.com>
Message-Id: <20261130163819.13819-3-maxing.lan@bytedance.com>
In-Reply-To: <20261130163819.13819-1-maxing.lan@bytedance.com>
X-Mailer: git-send-email 2.54.0

In both __jbd2_fc_end_commit() and jbd2_journal_commit_transaction(),
j_fc_cleanup_callback (ext4_fc_cleanup()) splices FC_Q_STAGING into
FC_Q_MAIN and releases s_fc_lock BEFORE JBD2_FAST_COMMIT_ONGOING /
JBD2_FULL_COMMIT_ONGOING is cleared under j_state_lock.

If a concurrent writer calls ext4_fc_track_template() or
__track_dentry_update() in that window, it still observes the ONGOING
flag set and inserts its inode or dentry update onto FC_Q_STAGING after
ext4_fc_cleanup() has already drained it.  When that writer then calls
fsync() after the flag clears, ext4_fc_perform_commit() only processes
FC_Q_MAIN and writes an empty fast commit while the update remains
stranded on FC_Q_STAGING.

Splice s_fc_dentry_q[FC_Q_STAGING] and s_fc_q[FC_Q_STAGING] onto the
tail of FC_Q_MAIN under s_fc_lock at Step 1 of ext4_fc_perform_commit()
so any stranded updates are included in chronological order.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Cc: stable@vger.kernel.org
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/fast_commit.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 03ab9b8a2d983..e03a829e2a10a 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1353,11 +1353,17 @@ static int ext4_fc_perform_commit(journal_t *journal, tid_t commit_tid)
 	u64 locked_ns;
 
 	/*
-	 * Step 1: Mark all inodes on s_fc_q[MAIN] with
-	 * EXT4_STATE_FC_FLUSHING_DATA. This prevents these inodes from being
-	 * freed until the data flush is over.
+	 * Step 1: Splice any entries that landed on STAGING while the
+	 * previous commit was clearing its ONGOING flag, then mark all
+	 * inodes on s_fc_q[MAIN] with EXT4_STATE_FC_FLUSHING_DATA. This
+	 * prevents these inodes from being freed until the data flush is
+	 * over.
 	 */
 	alloc_ctx = ext4_fc_lock(sb);
+	list_splice_tail_init(&sbi->s_fc_dentry_q[FC_Q_STAGING],
+			      &sbi->s_fc_dentry_q[FC_Q_MAIN]);
+	list_splice_tail_init(&sbi->s_fc_q[FC_Q_STAGING],
+			      &sbi->s_fc_q[FC_Q_MAIN]);
 	list_for_each_entry(iter, &sbi->s_fc_q[FC_Q_MAIN], i_fc_list) {
 		ext4_set_inode_state(&iter->vfs_inode,
 				     EXT4_STATE_FC_FLUSHING_DATA);
-- 
2.39.5
