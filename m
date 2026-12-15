Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348028;
	b=YSFt/PuyFdhK5NJxNL5BSfO8Ku/gzIHsVb0h785oRe4kShIMxQxQPlhiSjquoScDWoly
	 xdjK5vylAfPD+/Wl58hA62xicUYRuJDUl3jgPA8H7s37At/+EJ8QZrJMKI6CzL7CXoYGc
	 dgjgiMHanXAMZ1BWnrrC7kvsq0a4D1nbf8vbyQlOmxvVx+/7P8UQVD3tcay817VutXVCz
	 OVNZIivUQGMgURMntj+idPN5BqZOA+K4yR63dQVyhdSihHH1w54l/ssG/FNQ/TQGhJTkZ
	 NXa2IzQfQcxOha5m0Um814Ic4WimEPKBL9xLbLLMSi4hMYEWHie7kHiVa/cm6mwgmFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1uJJQIIm67mNb+Kyt/Tu973fKGe0YuBdzgDhMckFTXg=;
	b=mX1DNVM3ASBU8e3+P4KZ8toSK5LIRIsh5ks8FZFrmpgI3rVMuG2MFRSag2wM4pU6gZlR
	 DtA+BU58kiO+0wBt5LThWLUVZEP6SaObcV/h8mrQhNq0xb+ogzwgRCrN6T011dFtZcm6r
	 J17+5/7QXbaXNNtq6E3orhk8dLuJvnIufgop8xkY1EF4a3peYl3k+4caZRx9ehYfMdYYo
	 aHHRQR7cQb6BIjoZ+CGPKIB3GhwDwFq3vCgwjYnuToKmfMDt3m7+vhIAssbqCx+Fb6YlJ
	 KPVSPY30OlUO7GG5jCNwhg6brmbORHeHRLyS/BDn+ZWaBp1g+GW9MjNwRfbaZZoNjeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cISzTe5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7DC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cISzTe5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887B11F01564;
	Tue, 15 Dec 2026 15:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348028;
	bh=1uJJQIIm67mNb+Kyt/Tu973fKGe0YuBdzgDhMckFTXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cISzTe5O2taP5TuaQAMWyadoHJDlincvlP8tWCsqk6FaeASOiV7SicqQHangA/Vmz
	 1+1JTN7L+3b9J6Kz39RciKaq/liSbN0/uUc+TDce5xV8OD/Wwme3bypTPGx0T5mUhc
	 PlbeYY575nQZYin7KGm62thDAD+X2H0eY4bsbzqFDWugxzEwHQlpi7FUFNR3PXXUnr
	 Ctq/aR6PohRhJnsD1Q2lGwoF3DQm1grdVM4w5+HiovMvLb7uxDuQRka6j1LAqMGbyf
	 GFJB9/V9gMsZHr36LiqyPlD2TQwVPJsP9qEpLQOT/xfkirhnqJAOTC6wFo4coOQPkX
	 HEw28X2bTg5vw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/8] jbd2: add errseq to detect client fs's bdev writeback error
Date: Tue, 15 Dec 2026 10:20:18 -0500
Message-ID: <20261215151850.3570993-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121522-rumor-showcase-c619@gregkh>
References: <2026121522-rumor-showcase-c619@gregkh>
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

From: Zhihao Cheng <chengzhihao1@huawei.com>

[ Upstream commit 990b6b5b13b7993b7f44740c0add3119d407ccbf ]

Add errseq in journal, so that JBD2 can detect whether metadata is
successfully written to fs bdev. This patch adds detection in recovery
process to replace original solution(using local variable wb_err).

Signed-off-by: Zhihao Cheng <chengzhihao1@huawei.com>
Suggested-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://lore.kernel.org/r/20231213013224.2100050-2-chengzhihao1@huawei.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 2cfcd9fa8734 ("ext4: return an error when a journal block is not mapped")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/jbd2/journal.c    |  1 +
 fs/jbd2/recovery.c   |  7 +------
 include/linux/jbd2.h | 26 ++++++++++++++++++++++++++
 3 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 8257b6032249b..35ec6afc232f2 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -1600,6 +1600,7 @@ static journal_t *journal_init_common(struct block_device *bdev,
 	journal->j_fs_dev = fs_dev;
 	journal->j_blk_offset = start;
 	journal->j_total_len = len;
+	jbd2_init_fs_dev_write_error(journal);
 
 	err = journal_load_superblock(journal);
 	if (err)
diff --git a/fs/jbd2/recovery.c b/fs/jbd2/recovery.c
index 19ec325374833..5481b6919bbd7 100644
--- a/fs/jbd2/recovery.c
+++ b/fs/jbd2/recovery.c
@@ -287,8 +287,6 @@ int jbd2_journal_recover(journal_t *journal)
 {
 	int			err, err2;
 	struct recovery_info	info;
-	errseq_t		wb_err;
-	struct address_space	*mapping;
 
 	memset(&info, 0, sizeof(info));
 
@@ -309,9 +307,6 @@ int jbd2_journal_recover(journal_t *journal)
 		return 0;
 	}
 
-	wb_err = 0;
-	mapping = journal->j_fs_dev->bd_inode->i_mapping;
-	errseq_check_and_advance(&mapping->wb_err, &wb_err);
 	err = do_one_pass(journal, &info, PASS_SCAN);
 	if (!err)
 		err = do_one_pass(journal, &info, PASS_REVOKE);
@@ -335,7 +330,7 @@ int jbd2_journal_recover(journal_t *journal)
 	err2 = sync_blockdev(journal->j_fs_dev);
 	if (!err)
 		err = err2;
-	err2 = errseq_check_and_advance(&mapping->wb_err, &wb_err);
+	err2 = jbd2_check_fs_dev_write_error(journal);
 	if (!err)
 		err = err2;
 	/* Make sure all replayed data is on permanent storage */
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 9f498fef91cd4..30439eef1bf9d 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -998,6 +998,13 @@ struct journal_s
 	 */
 	struct block_device	*j_fs_dev;
 
+	/**
+	 * @j_fs_dev_wb_err:
+	 *
+	 * Records the errseq of the client fs's backing block device.
+	 */
+	errseq_t		j_fs_dev_wb_err;
+
 	/**
 	 * @j_total_len: Total maximum capacity of the journal region on disk.
 	 */
@@ -1708,6 +1715,25 @@ static inline void jbd2_journal_abort_handle(handle_t *handle)
 	handle->h_aborted = 1;
 }
 
+static inline void jbd2_init_fs_dev_write_error(journal_t *journal)
+{
+	struct address_space *mapping = journal->j_fs_dev->bd_inode->i_mapping;
+
+	/*
+	 * Save the original wb_err value of client fs's bdev mapping which
+	 * could be used to detect the client fs's metadata async write error.
+	 */
+	errseq_check_and_advance(&mapping->wb_err, &journal->j_fs_dev_wb_err);
+}
+
+static inline int jbd2_check_fs_dev_write_error(journal_t *journal)
+{
+	struct address_space *mapping = journal->j_fs_dev->bd_inode->i_mapping;
+
+	return errseq_check(&mapping->wb_err,
+			    READ_ONCE(journal->j_fs_dev_wb_err));
+}
+
 #endif /* __KERNEL__   */
 
 /* Comparison functions for transaction IDs: perform comparisons using
-- 
2.53.0

