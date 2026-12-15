Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346933;
	b=Um5a+64uo8m5nGL+jDRXINtOFTm4BPc5A1lNx8U1bVYV+0wF6XONudLMGyP3waH4ejr/
	 Xn2raue+Kq1YsVg3DrLZ2jvAqXIwi9EbarCuoMe2f/DVEBqukosBiDWR6dwkWN1XhFsaT
	 jjqdSDvcHA1msevwxsHghc7GH15QgkCD/XZrbG8oWGVV77S6WARkIff3LcDDnr2azOFx3
	 /2QAhgTZU3Pj6XqURvOKMB8gQwEnYZGh4UFeLMbHkrxwnOVCb1Igc0+xi5r/ie3d/xOru
	 6XytrGTHng9LWLlP1QOXMe1xBXtAsxgYSHzH6yfoV3rVP64GArvIzyWQ/35JHWqxSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9MjfqbOLt5/SQW8DU4isn6hBGq5MrAkqqslLZrbOrtI=;
	b=ztTN9kTfejof5Hf3UWIa9KNDG+kukw/8yJSYCIc136gsIuJUAatILD4bbfEYIAdV/XD0
	 v1wYm3JK11WojbtKgFuvL17gsW0k70wqczKzJott25xiTEO9CM8r8lRHNEBjfYXRNXEYD
	 /5+mHbQ5KOG66mSC7RcCP47zir++q/p+r3Fh7IazYZrWNCLsW6nkHquORz+peRnNKMSai
	 +N8g7SBLdh71C09kgqVj8haM7Sz9VlIILKMlHoEsBUjkNLX3bm39/oiPoBEjshzgfvklL
	 lMMtu7ggZFf6eFXsreaaoH8SLjZIRkCx9W9v1iOQu3eF1kFQEWLn338C8p+P4YcQ3JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McpNPcxy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42806606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McpNPcxy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88D221F01564;
	Tue, 15 Dec 2026 15:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346933;
	bh=9MjfqbOLt5/SQW8DU4isn6hBGq5MrAkqqslLZrbOrtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=McpNPcxy+1YuQezP1nruZPHRkRkO8bwP7sSm+DUyNn60Q1mi1107jfivlodQYHYFZ
	 l+1Zp6EPs6R8+cXTtoc1+ZIKFUQHCQMGVFJwpyXo3sGBrb5FygTO+Ut5uK1oHl/x3G
	 qQOcx1y3LVpA8mFQ6vdzbppR/U9S3SIOPZemGBgTGVsTIYDeJL374+NGChtMcp/PjH
	 NXAZldzjHfdcYT6snzF15q6eWXG9mKJPfocHsS/NN1jY2WA7a25uVsFMEHpRXU3wmc
	 AK+g27yVv2NnjLiC5Bqv0lEkNtja4Z5dY/fwqJamiSiKseScMM9Lqc6NrSOrZI+uiu
	 Tz3ZPgu8dPj5w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wengang Wang <wen.gang.wang@oracle.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] jbd2: store more accurate errno in superblock when possible
Date: Tue, 15 Dec 2026 10:02:10 -0500
Message-ID: <20261215150156.3438477-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121521-pulsate-unreached-34fb@gregkh>
References: <2026121521-pulsate-unreached-34fb@gregkh>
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
index def6baeb6506e..4946c87e23a9c 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -698,7 +698,7 @@ static void ext4_handle_error(struct super_block *sb, bool force_ro, int error,
 		WARN_ON_ONCE(1);
 
 	if (!continue_fs && !ext4_emergency_ro(sb) && journal)
-		jbd2_journal_abort(journal, -EIO);
+		jbd2_journal_abort(journal, -error);
 
 	if (!bdev_read_only(sb->s_bdev)) {
 		save_error_info(sb, error, ino, block, func, line);
@@ -5874,7 +5874,7 @@ static int ext4_journal_bmap(journal_t *journal, sector_t *block)
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EIO);
+		jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
 		return ret;
 	}
 	*block = map.m_pblk;
diff --git a/fs/jbd2/checkpoint.c b/fs/jbd2/checkpoint.c
index c29c519c28463..9bbce4c8cadb6 100644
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
index 7145ca5c84974..c8fcfad0a67cf 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -949,8 +949,8 @@ int jbd2_journal_bmap(journal_t *journal, unsigned long blocknr,
 			printk(KERN_ALERT "%s: journal block not found "
 					"at offset %lu on %s\n",
 			       __func__, blocknr, journal->j_devname);
+			jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
 			err = -EIO;
-			jbd2_journal_abort(journal, err);
 		} else {
 			*retp = block;
 		}
@@ -1883,8 +1883,9 @@ int jbd2_journal_update_sb_log_tail(journal_t *journal, tid_t tail_tid,
 
 	if (is_journal_aborted(journal))
 		return -EIO;
-	if (jbd2_check_fs_dev_write_error(journal)) {
-		jbd2_journal_abort(journal, -EIO);
+	ret = jbd2_check_fs_dev_write_error(journal);
+	if (ret) {
+		jbd2_journal_abort(journal, ret);
 		return -EIO;
 	}
 
@@ -2194,9 +2195,11 @@ int jbd2_journal_destroy(journal_t *journal)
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
index 653ee540c4a1b..dca4b5d8aaaa3 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -1219,7 +1219,8 @@ int jbd2_journal_get_write_access(handle_t *handle, struct buffer_head *bh)
 		return -EROFS;
 
 	journal = handle->h_transaction->t_journal;
-	if (jbd2_check_fs_dev_write_error(journal)) {
+	rc = jbd2_check_fs_dev_write_error(journal);
+	if (rc) {
 		/*
 		 * If the fs dev has writeback errors, it may have failed
 		 * to async write out metadata buffers in the background.
@@ -1227,7 +1228,7 @@ int jbd2_journal_get_write_access(handle_t *handle, struct buffer_head *bh)
 		 * it out again, which may lead to on-disk filesystem
 		 * inconsistency. Aborting journal can avoid it happen.
 		 */
-		jbd2_journal_abort(journal, -EIO);
+		jbd2_journal_abort(journal, rc);
 		return -EIO;
 	}
 
-- 
2.53.0

