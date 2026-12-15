Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348033;
	b=07qB/gOfF2s2bbU2DT+15nfrpvNXRoCEtPf8GpTuHAolvndpRwyQ8u4ysnozWT9rUHn8
	 BKmMNhKJwmvzT++NW230eQmSpFj/BU5DQU6heLwBZdYgKGQw1ToTvW7Yjr4pyLIdsSzi3
	 xmxkq1+Vlz64iY+m7tij7Xq7ubS5mIy9RcHUeSaNJ4OGN47k5NSfI0L3ZYVRdG67KGEM5
	 Ln7dm/GwjrydSukwbd0CdtMAc6X2jnJhKhR97HWw7HNYgvaWX1SPBoZDSEW37Qstu+gIR
	 GPgxxIRZ8aqm8KbZ76xyXTsZ+LDU9o7mWVwTa4Emf2ZE6fOW6kM2UbsvRkeBHdf3gWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9DiQ0ImbIsc48Jh6BSun0Brce46SxqnVK3LS2iOgsHc=;
	b=YZE42mZopToIcOzXRgJBain0LaeSQpWJdRUBiX9o6PBxClFYVqERFrrT0rJ79HC1dBdw
	 JXD1yKfMX1JS5PvE8el0n9mTt2hwRyAT5EEm2A0rqtAPsKdEbV3tbKDKWBh7PiFyMKbn9
	 Bh5ipduz7EYIBHcYRpVCZFQGjktmV4r81TGxLS5R0oYYQikE4vSpxhRmYhyqQGUq+EHm2
	 FNgUoxL5Mju1AVHoDQEP1VSdly5y6pNJGMfu8NTyWSLZK/S1wJV3JcSn2oGSaheV5uaR0
	 nO47P4O5FYXXEbDWdsKeew7JbrcqYI99IdM5pJtEUz/2WoLuK8LJQbNSdauSEgRXxyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcMMEhqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29D3606A32D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcMMEhqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057D21F01568;
	Tue, 15 Dec 2026 15:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348033;
	bh=9DiQ0ImbIsc48Jh6BSun0Brce46SxqnVK3LS2iOgsHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OcMMEhqhaU7fK9myPkBMCEAMFf8uNZlyzyR2avJ4+5K7GO4r8fE7vmaxMSE+3N42R
	 /TnJjR7bwJ6cr/vF3tgk9ARx/z2dAek78oOFcJiDSh8Q49X4XxpHYYLmXQkE4ZtOmc
	 v5Xf5MLWCRe/eDJueXx7D+ydgz3OU1/6yHPCpDnPuAGE5TzhzM9vpTq/xVMgjBIH6b
	 BI0fx7SkyBbpk7BUhV/BtyFDk1bEUGCCLtF2EhohP+6fkNfFVUkn6W/inyZL4rZ9xg
	 fqvT5zQM4S48LuJ4oe1uaTdtkxRfAPl3148XpJwINilRrhPeRrQNYbJVroJg1A1KMr
	 Cs6AoRryYdX8g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wengang Wang <wen.gang.wang@oracle.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 7/8] jbd2: store more accurate errno in superblock when possible
Date: Tue, 15 Dec 2026 10:20:24 -0500
Message-ID: <20261215151850.3570993-7-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215151850.3570993-1-sashal@kernel.org>
References: <2026121522-rumor-showcase-c619@gregkh>
 <20261215151850.3570993-1-sashal@kernel.org>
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

From: Wengang Wang <wen.gang.wang@oracle.com>

[ Upstream commit 80d05f640a51f94b88640db7f1551f8e8fee44b9 ]

When jbd2_journal_abort() is called, the provided error code is stored
in the journal superblock. Some existing calls hard-code -EIO even when
the actual failure is not I/O related.

This patch updates those calls to pass more accurate error codes,
allowing the superblock to record the true cause of failure. This helps
improve diagnostics and debugging clarity when analyzing journal aborts.

Signed-off-by: Wengang Wang <wen.gang.wang@oracle.com>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Message-ID: <20251031210501.7337-1-wen.gang.wang@oracle.com>
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 2cfcd9fa8734 ("ext4: return an error when a journal block is not mapped")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/super.c       |  4 ++--
 fs/jbd2/checkpoint.c  |  2 +-
 fs/jbd2/journal.c     | 15 +++++++++------
 fs/jbd2/transaction.c |  5 +++--
 4 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 486ed915878e8..264e41d7337f4 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -717,7 +717,7 @@ static void ext4_handle_error(struct super_block *sb, bool force_ro, int error,
 		WARN_ON_ONCE(1);
 
 	if (!continue_fs && !ext4_emergency_ro(sb) && journal)
-		jbd2_journal_abort(journal, -EIO);
+		jbd2_journal_abort(journal, -error);
 
 	if (!bdev_read_only(sb->s_bdev)) {
 		save_error_info(sb, error, ino, block, func, line);
@@ -5856,7 +5856,7 @@ static int ext4_journal_bmap(journal_t *journal, sector_t *block)
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EIO);
+		jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
 		return ret;
 	}
 	*block = map.m_pblk;
diff --git a/fs/jbd2/checkpoint.c b/fs/jbd2/checkpoint.c
index 0fb72b822ab01..90aaf4b766314 100644
--- a/fs/jbd2/checkpoint.c
+++ b/fs/jbd2/checkpoint.c
@@ -113,7 +113,7 @@ __releases(&journal->j_state_lock)
 				       "journal space in %s\n", __func__,
 				       journal->j_devname);
 				WARN_ON(1);
-				jbd2_journal_abort(journal, -EIO);
+				jbd2_journal_abort(journal, -ENOSPC);
 			}
 			write_lock(&journal->j_state_lock);
 		} else {
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index c2e01fefe28a4..98d5b0864f6c9 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -983,8 +983,8 @@ int jbd2_journal_bmap(journal_t *journal, unsigned long blocknr,
 			printk(KERN_ALERT "%s: journal block not found "
 					"at offset %lu on %s\n",
 			       __func__, blocknr, journal->j_devname);
+			jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
 			err = -EIO;
-			jbd2_journal_abort(journal, err);
 		} else {
 			*retp = block;
 		}
@@ -1920,8 +1920,9 @@ int jbd2_journal_update_sb_log_tail(journal_t *journal, tid_t tail_tid,
 
 	if (is_journal_aborted(journal))
 		return -EIO;
-	if (jbd2_check_fs_dev_write_error(journal)) {
-		jbd2_journal_abort(journal, -EIO);
+	ret = jbd2_check_fs_dev_write_error(journal);
+	if (ret) {
+		jbd2_journal_abort(journal, ret);
 		return -EIO;
 	}
 
@@ -2224,9 +2225,11 @@ int jbd2_journal_destroy(journal_t *journal)
 	 * failed to write back to the original location, otherwise the
 	 * filesystem may become inconsistent.
 	 */
-	if (!is_journal_aborted(journal) &&
-	    jbd2_check_fs_dev_write_error(journal))
-		jbd2_journal_abort(journal, -EIO);
+	if (!is_journal_aborted(journal)) {
+		int ret = jbd2_check_fs_dev_write_error(journal);
+		if (ret)
+			jbd2_journal_abort(journal, ret);
+	}
 
 	if (journal->j_sb_buffer) {
 		if (!is_journal_aborted(journal)) {
diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index 682e65b6db11f..51b1bf9729879 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -1223,7 +1223,8 @@ int jbd2_journal_get_write_access(handle_t *handle, struct buffer_head *bh)
 		return -EROFS;
 
 	journal = handle->h_transaction->t_journal;
-	if (jbd2_check_fs_dev_write_error(journal)) {
+	rc = jbd2_check_fs_dev_write_error(journal);
+	if (rc) {
 		/*
 		 * If the fs dev has writeback errors, it may have failed
 		 * to async write out metadata buffers in the background.
@@ -1231,7 +1232,7 @@ int jbd2_journal_get_write_access(handle_t *handle, struct buffer_head *bh)
 		 * it out again, which may lead to on-disk filesystem
 		 * inconsistency. Aborting journal can avoid it happen.
 		 */
-		jbd2_journal_abort(journal, -EIO);
+		jbd2_journal_abort(journal, rc);
 		return -EIO;
 	}
 
-- 
2.53.0

