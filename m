Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347376;
	b=dCXbzysh7hHRdCoJ4lXWLx/OgcLKXoqPGHgsdcSWCF86wezxL35QXM1NQynaAEKeOJtl
	 aZvF3YcRe7IIz79JFZKNm8kQaJtPp21Lq5M5VXM42xQy1S/CqtmJDOSEtC30x0X/MWKFa
	 gFedrgXVWuYubEOpjzr9UD5TAOCo1rjNC+qJf4QTJSGIsAYp9K/YPdTQLtGO7FktMHJBP
	 eDiSO6y1zSef9y3q6UL7yJBPeoYeFu2v2eDpkLtlSBxTt2dZxLLMbtGLuGzRZQJyUtKJA
	 5t0FEGFOiUGFycrAaN13HvqH22NydWMwJHKUFBbC8Bu0AGXAm4DKLoW0SLdvPNj7PAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1ELf9Et1gE1R2v3o8hdo8QpTwRwne45Fmz6KqVdWwDE=;
	b=ZE9WOJmXSLK+UPVTvBRdtNillPxhVMJSrHLaYPGj6+qAHpJ/j4M5svEhjTY+wpwnomXg
	 36GOGn5s+PkKDjFsHXeSfT6pHU2b+nTTw/FT8Bp7jRWQ649Je7ujR4JZrLTsMvYWGt1/t
	 BaJoGPRBty10HW0oN3otfPS6aRDejGKHD4YMXiDcU7UqX7wionPyNGdH8V/MfkOfNg0uv
	 7otMxP9gr2nizU3msMkJQ+sgOdsVT+dF44lRD57dX1OzkeraDRvJmIgVXUR8e88JXRMDa
	 oLZifnW3/eKxkDR7984vTE3LunTUPpYJvVxx4NepYoTnkG9Ni6I5yYW6sCDZhH94l/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyXWaKzL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E65606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyXWaKzL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7462C1F0156A;
	Tue, 15 Dec 2026 15:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347376;
	bh=1ELf9Et1gE1R2v3o8hdo8QpTwRwne45Fmz6KqVdWwDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nyXWaKzLfLAUtlKQPrftEUmpENjO5s4JUa7KYAk8n7AehOckuv1AYMsWATkCI+c+r
	 na4+bob6/42ouFEyBVNdj7WNwSjUpcREcOU4gQTWg/N/zp3cEvMDdqWidwbv2nuOav
	 Mm5qsrzt/N/3K/Lc9IVdeExL4wBJE6tPo0yUVXqx8/KPgjXxY6w4VcVhIGAnZNPh57
	 cFFF2Mebv2I5Tj8d2s599Tf3lcQgCyE5reeulk7iKwYV7AV7xs+Q7KqmRK4lJwWdqz
	 x9+LXmso4ajvpDvSmV5ahz3SaXzMngX+o14JH4thkwKSdZ6+2d2U0sxMYF+Sz3cOpG
	 ituKZhJilLVHA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wengang Wang <wen.gang.wang@oracle.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 4/5] jbd2: store more accurate errno in superblock when possible
Date: Tue, 15 Dec 2026 10:09:30 -0500
Message-ID: <20261215150909.3507829-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215150909.3507829-1-sashal@kernel.org>
References: <2026121521-subpar-depose-0eb2@gregkh>
 <20261215150909.3507829-1-sashal@kernel.org>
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
index 64084f613b82b..23b40077a2570 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -717,7 +717,7 @@ static void ext4_handle_error(struct super_block *sb, bool force_ro, int error,
 		WARN_ON_ONCE(1);
 
 	if (!continue_fs && !ext4_emergency_ro(sb) && journal)
-		jbd2_journal_abort(journal, -EIO);
+		jbd2_journal_abort(journal, -error);
 
 	if (!bdev_read_only(sb->s_bdev)) {
 		save_error_info(sb, error, ino, block, func, line);
@@ -5837,7 +5837,7 @@ static int ext4_journal_bmap(journal_t *journal, sector_t *block)
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EIO);
+		jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
 		return ret;
 	}
 	*block = map.m_pblk;
diff --git a/fs/jbd2/checkpoint.c b/fs/jbd2/checkpoint.c
index 41c40c76dd8a6..d170fa29ca0be 100644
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
index 029332eeaab14..9d0056690150f 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -947,8 +947,8 @@ int jbd2_journal_bmap(journal_t *journal, unsigned long blocknr,
 			printk(KERN_ALERT "%s: journal block not found "
 					"at offset %lu on %s\n",
 			       __func__, blocknr, journal->j_devname);
+			jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
 			err = -EIO;
-			jbd2_journal_abort(journal, err);
 		} else {
 			*retp = block;
 		}
@@ -1890,8 +1890,9 @@ int jbd2_journal_update_sb_log_tail(journal_t *journal, tid_t tail_tid,
 
 	if (is_journal_aborted(journal))
 		return -EIO;
-	if (jbd2_check_fs_dev_write_error(journal)) {
-		jbd2_journal_abort(journal, -EIO);
+	ret = jbd2_check_fs_dev_write_error(journal);
+	if (ret) {
+		jbd2_journal_abort(journal, ret);
 		return -EIO;
 	}
 
@@ -2204,9 +2205,11 @@ int jbd2_journal_destroy(journal_t *journal)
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

