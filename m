Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346665;
	b=1xAs5eEOwERfPZS8U72zYz49vbeC7RiLGLEQHWsqgQK/NaRDBQS+CBHzL32OEXpbkjgs
	 MHB952BAIi9lSfvs58EDBcp2akqNgsvoJFpTRazqTQSSUni2DZ83KS+mfgb0reydEx8JS
	 T4ltwcMIsQNIV8NXjkJFEBWz+W7vQPEAb6sQHhQ4Fk77CKN3e9wXy3R7r8CZfgAqxlepe
	 vUeWzo6sJ6XyLUb7oa2iQmstUPx3Tb8p1OQndkfUfN8WsM4+dDpBX8VAn/Vnsj7haE7pk
	 N7RqBXBKX0Mux8MUPJqk/BK+yGI6E0OJikiPNwvMh9W+ArOnckMGu4DCGWPlI7xbq4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jTyCXd3Igg2b5Z5VSBoYg+NuOpHohhQEqs4J6qRCb/w=;
	b=Qmu6sq0gduAXi/NxURRGR1Cn8oe9Z/3Uo5vgreoJGnIwf4NKZ1ju+PbRWt3XkgDqFgrY
	 aEIkEmZMLyqXKeUw99bTZDaqfboWd2pBrdKL/JGCo797+i+lUu9a3WpKFyzs2lbuh0uxc
	 SSSeSfoyVsQmXffGPtgLURyoj2nF071KTk87HiAwWTNhHAJ0GPax2fXUIpbdhZwwXBmEY
	 H2686jMNn9srrRKh6cess9NX7uMJAR4rS1T/05YXOCpzSGz4FVFBJS8IAxG5yyONAm9x5
	 aTfUZx1tYoPxlJSf4u+ruzRWCPLL8KIYrcNsZ1/RlOH8YoWcTOJErFvTMzVtLmniJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wt0mIgti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B82B606A6B0
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wt0mIgti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FDE41F01564;
	Tue, 15 Dec 2026 14:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346665;
	bh=jTyCXd3Igg2b5Z5VSBoYg+NuOpHohhQEqs4J6qRCb/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wt0mIgti8v+Q1yXSnmUPEqftSYQ0Ab3Tcs7YbRnhYumYvDj/q4bYB/4DiY0AkUAXe
	 YgOu2xYfvtiMApwyXh8FJLznaWPbsJjga5jYKtPh9mlWKhbMFJxp7eMPTz+U5ls+wS
	 6KsTx/sK/re0PtGpA3qZOiBtuYtmt0t686b0k3tYey+ehMjsNhv953CZkMUTEldfRU
	 vISRxPwjDcn0a21FX+HVCQadkSND311fN/o4pUJIBS1vfQgOgeqbmi8yekzKAY0ntF
	 q+1enUBSpFsSdZ7tsn8/QC6Rxb7+DefGyr3NG5LMvpedQppCyU8DA2vwTba0uQxcVY
	 Yp88kCYblj6Ig==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: record writeback error when discarding pages on failed delalloc
Date: Tue, 15 Dec 2026 09:57:43 -0500
Message-ID: <20261215145702.3360725-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121539-unhappy-line-4b0e@gregkh>
References: <2026121539-unhappy-line-4b0e@gregkh>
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

From: guolingxing <guolingxing@tju.edu.cn>

[ Upstream commit 8eb922c5c4672aa872d1459d74ce5d6fa8846031 ]

When mpage_map_and_submit_extent() gives up on a failed block mapping,
it sets give_up_on_write so that mpage_release_unused_pages() discards
the remaining dirty folios. However, the error is not recorded in the
mapping's writeback error state.

If this happens during background writeback, a later fsync() may
report success even though the dirty data was discarded and never
written. Returning the error from ext4_writepages() is not sufficient
to notify a later fsync(). In addition, ext4_do_writepages() may clear
-ENOSPC when committing the journal and retrying, even after the
affected dirty folios have been discarded.

Call mapping_set_error() when deciding to give up on the write,
before the dirty folios are invalidated, so that fsync() can report
the writeback failure through the mapping's error state.

The give_up_on_write flag also persists across writeback loop
iterations. After a fatal -ENOSPC failure sets it, ext4_do_writepages()
may commit the journal and retry without clearing the flag. If a
subsequent iteration encounters a transient error and leaves dirty
folios pending, mpage_release_unused_pages() invalidates them instead
of preserving them for retry. Initialize give_up_on_write inside the
loop so that only a fatal failure in the current iteration causes
the remaining dirty folios to be discarded.

Fixes: c4a0c46ec92c ("ext4: invalidate pages if delalloc block allocation fails.")
Fixes: cb530541182b ("ext4: fix up error handling for mpage_map_and_submit_extent()")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261016110311.71391-1-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
[ sashal: Adapted the ext4_do_writepages() changes to the existing ext4_writepages() function. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/inode.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index af2f635285780..5b65f43a43363 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2520,6 +2520,12 @@ static int mpage_map_and_submit_extent(handle_t *handle,
 				ext4_print_free_blocks(inode);
 		invalidate_dirty_pages:
 			*give_up_on_write = true;
+			/*
+			 * Record the error so that a subsequent fsync()
+			 * / errseq check can observe the data loss that
+			 * discarding these dirty pages implies.
+			 */
+			mapping_set_error(inode->i_mapping, err);
 			return err;
 		}
 		progress = 1;
@@ -2711,7 +2717,6 @@ static int ext4_writepages(struct address_space *mapping,
 	int needed_blocks, rsv_blocks = 0, ret = 0;
 	struct ext4_sb_info *sbi = EXT4_SB(mapping->host->i_sb);
 	struct blk_plug plug;
-	bool give_up_on_write = false;
 	int alloc_ctx;
 
 	if (unlikely(ext4_forced_shutdown(EXT4_SB(inode->i_sb))))
@@ -2822,6 +2827,8 @@ static int ext4_writepages(struct address_space *mapping,
 		goto unplug;
 
 	while (!mpd.scanned_until_end && wbc->nr_to_write > 0) {
+		bool give_up_on_write = false;
+
 		/* For each extent of pages we use new io_end */
 		mpd.io_submit.io_end = ext4_init_io_end(inode, GFP_KERNEL);
 		if (!mpd.io_submit.io_end) {
-- 
2.53.0

