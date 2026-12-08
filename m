Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720303;
	b=UifQSqqlABvoN7dQCy/OaSt5fGVWRKzws1O/GAdQOl/6UV2iNYSEPhq2S6kevTHtU/XN
	 JwJF3d1mBmuciHUnJvoDhxqtSeoJLocm+C95mN+dkglXWMtX4ZL5wUA+h5YFGKZXaWS5a
	 jVMWAcEz9yC7nlWPfxfh2GcDgMzaHJdrsQ26cx0Zbobaprv60TmDNfsiCkSGFvp2YxhRE
	 p+cHFwvTVqzqfkAE5KV87Fg/owg77AFaRhBwl0acEqfh2UCFP+Qnx+gglk6HFLjA/1eFa
	 wRmU7UcSoYtTqJnHKW4L317YPOsPsVe0BKlwecNTCgfcY0vlgfrVbOxUFl6ass9RAcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BmSEKSuXEX559msv7Df0PF6fgwcBcaEZrvwx8vH1KLE=;
	b=3JcFJ8WA5knqeEWPF/k3klB5YySNPp8nvfHVneVqt0qguMt+5nDNMcqSHjoUwqga52/R
	 YnPltcHlrln+Dgt1LNp0BOGLMYgeFkxan+PByDrjalXxVc4tm4v4fTRrNMXR0fbulblfb
	 yj6DmsJ9HacXBDhnsFpcBLuniifi/adZENBI5R0U6eg0fNL6M/wxb2D5X7W6z2n84sp9I
	 uH7MMp1zs3cofm9ie2Cs5+0toSUbVjf3S4yp+Uj1l+G7QVvPZUgcFN1heR/hzf5hkOwoI
	 yasSa7iol3uKvPmY5/IUOlMfnLvc7tp1MHnCP/XqC+aHWuixcppDLiaLpygaiu3YzIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUGaDFT3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C56B606A32D;
	Tue,  8 Dec 2026 08:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUGaDFT3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B6D1F00A06;
	Tue,  8 Dec 2026 08:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720302;
	bh=BmSEKSuXEX559msv7Df0PF6fgwcBcaEZrvwx8vH1KLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iUGaDFT3msYDXopSB/T8/Q8dKkKDJahYoLFUygwiye1F8inwV4r9T9U23cZgdgrI8
	 YbCcis/w2qHDSCmf2BI0gtYHuuXnYXzIZv+WtNiHIoy8VE+IYXe9vkgJfMdicUZHMQ
	 b+I6o5aIng5UVrHCZKbYnlFptaDhk4GlW/+nFu8hKgU9FWLvTwofHmCEiOvKDgMiUN
	 MsDeu5VhgjRmBhBj5jItj+s7/TGf2f/NXs2UBZ1118VUCeUd7rEtdd/SV7LaejaXwn
	 xChhBi1DRatTZ2a+0X63BQB+Qn4Q4Wi562flFMoXZ6QysbdQ4hLuBmrWRXmcLQ9aK3
	 ndrfTB87OntQw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/6] f2fs: quota: fix to recheck quota flush after taking node_change in checkpoint
Date: Tue,  8 Dec 2026 08:58:16 +0000
Message-ID: <20261208085814.1779213-8-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
References: <20261208085814.1779213-7-chao@kernel.org>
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

block_operations() flushes quota until __need_flush_quota() returns
false, then takes node_change and rechecks F2FS_DIRTY_IMETA. However,
block allocation w/ F2FS_GET_BLOCK_PRE_AIO only holds node_change, so
it can dirty quota in between, and the F2FS_DIRTY_IMETA recheck misses
it once the inode is synced:

checkpoint                          write (F2FS_GET_BLOCK_PRE_AIO)
block_operations
 f2fs_lock_all
 __need_flush_quota
 : return false
                                    prepare_write_begin
                                     f2fs_map_lock(node_change)
                                     f2fs_reserve_block
                                     : dirty dquot, update i_blocks
                                     f2fs_map_unlock(node_change)
                                    f2fs_write_inode
                                    : clear F2FS_DIRTY_IMETA
 f2fs_down_write(node_change)
 F2FS_DIRTY_IMETA is 0, go on
do_checkpoint
: persist new i_blocks w/ stale quota,
  CP_QUOTA_NEED_FSCK_FLAG is not set

After a sudden power-off, fsck.f2fs reports "Quota file is missing or
invalid quota file content found." w/o quota_need_fsck flag in the
checkpoint. It was hit by f2fs consistency test (fault injection +
fsstress/fio/atomic write + periodic shutdown).

Fix it by rechecking quota after taking node_change, and retrying the
quota flush if quota is dirty, or quota_sem is held, e.g. quota file
is written by f2fs_dquot_acquire(). The retry is still bounded by
DEFAULT_RETRY_QUOTA_FLUSH_COUNT, and the recheck is skipped once
SBI_QUOTA_SKIP_FLUSH is set.

Cc: stable@vger.kernel.org
Fixes: db6ec53b7e03 ("f2fs: add a rw_sem to cover quota flag changes")
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- no changes.
 fs/f2fs/checkpoint.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index a8c98a2acc53..a5efc2a82224 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -1522,6 +1522,29 @@ static bool __need_flush_quota(struct f2fs_sb_info *sbi)
 	return ret;
 }
 
+/* Like __need_flush_quota(), but don't clear SBI_QUOTA_NEED_FLUSH. */
+static bool __quota_flush_pending(struct f2fs_sb_info *sbi)
+{
+	bool ret = false;
+
+	if (!is_journalled_quota(sbi))
+		return false;
+
+	/* we gave up flushing quota, don't retry */
+	if (is_sbi_flag_set(sbi, SBI_QUOTA_SKIP_FLUSH))
+		return false;
+
+	/* quota is being updated, e.g. by f2fs_dquot_acquire() */
+	if (!f2fs_down_write_trylock(&sbi->quota_sem))
+		return true;
+	if (!is_sbi_flag_set(sbi, SBI_QUOTA_NEED_REPAIR) &&
+	    (is_sbi_flag_set(sbi, SBI_QUOTA_NEED_FLUSH) ||
+	     get_nr_caches(sbi, F2FS_DIRTY_QDATA)))
+		ret = true;
+	f2fs_up_write(&sbi->quota_sem);
+	return ret;
+}
+
 /*
  * Freeze all the FS-operations for checkpoint.
  */
@@ -1574,7 +1597,12 @@ static int block_operations(struct f2fs_sb_info *sbi)
 	 */
 	f2fs_down_write(&sbi->node_change);
 
-	if (get_nr_caches(sbi, F2FS_DIRTY_IMETA)) {
+	/*
+	 * F2FS_GET_BLOCK_PRE_AIO allocates blocks w/ node_change only, so it
+	 * may have updated i_blocks and quota since the checks above.
+	 */
+	if (get_nr_caches(sbi, F2FS_DIRTY_IMETA) ||
+	    __quota_flush_pending(sbi)) {
 		f2fs_up_write(&sbi->node_change);
 		f2fs_unlock_all(sbi);
 		err = f2fs_sync_inode_meta(sbi);
-- 
2.49.0

