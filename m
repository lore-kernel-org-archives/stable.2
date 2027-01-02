Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898475;
	b=nWLbEb2O9kDRxL+9rvzXesKuXobFNCdn/XWa6yZ5wRvrLmsHkx7fUNPfiAqgy3W0LgTb
	 ApDBtwu9MZqKq2B54i+t0vMu+FYRPZCaNX8i+OFUjBo7mkaemuX4E/AtrJfvvfSh3n9c6
	 +/FNozMz9uMlfv9s0Wy6hEwZafvFUPbat4VaR8gcYMwshhZ04JwVvXVs0Rl51VmmXwpgs
	 JK+kkPJC/uD0R9STOcWmn4GOeWnv0wMbue42R4JgRpt+qfPSCSVmPIO3w9gcmDSV6XzMn
	 aS7UhYHqdanwI8YuRx5kEehKSMOQMEN0TdjEARRNKyYe47/GHTZNln1OBWVCvo7E4iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898475;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iO81+mUCtLLMl1gq4mAqqkhFOSRss2OZuUt6LLa3yXU=;
	b=c3PMnM5Jakw5fId9A0R2vVIQKQFsC0eb4X8JqFcOeo/gFcm38f5b8j51nrEbllzpvaF7
	 co6tv1S0RMTkFwRpdOMOvl+bU4oBFG09MXzLPoq2RLllWmLppvHPw1CUXfU1k9WxDVsAy
	 VCAJ3rZutVpGTP3HRii41beQHOFd9wQc8TFKKVDJA9IohnJhymbAECoTivnsErnNzclTM
	 vxO2QnaqOMADccX3LFEBa2ajpovTGissfgs+b8+w6VssCH6eQcW18+odDEFgK/Mz8kbty
	 G6lWtWEmVrGH0nLXfujgfa+3rfexIxeqgF/g7Jc20gJMcNAb7Th7nV7m6S6/YToEUpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MH1cury0;
	arc=none smtp.remote-ip=95.215.58.216
Received: from out-216.mta1.migadu.com (out-216.mta1.migadu.com [95.215.58.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6EC606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MH1cury0
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kU9p6gVKeV7xydJ1EvI50HKR9j6Bnz9cJppRoznChoE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798898472; v=1; x=1799503272;
 b=MH1cury0Yeh8f/YL+P+alP8RJyeYum9TwaPr2Fs01MlKn7mAHRxxtPnWZYGk8p6Fgn3LbtbQ
 QxFZUy0FEWaLryabg100jua3VTsmytsBBc2F1Rn8TJaHacrPS9jsgO+7FQCIPHSdaw2qCRZYEIZ
 EzjUlPiCa3v7TobDf4xlcvNk=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d820f4b57de222f8;
	Sat, 02 Jan 2027 14:01:12 +0000
X-Mizu-Trace-ID: d820f4b57de222f8
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3] ntfs: flush directory index allocation in ntfs_dir_fsync()
Date: Sat,  2 Jan 2027 22:01:04 +0800
Message-ID: <20270102140104.4170297-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102112634.3930480-1-baolin.liu@linux.dev>
References: <20270102112634.3930480-1-baolin.liu@linux.dev>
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

From: Baolin Liu <liubaolin@kylinos.cn>

A directory's non-resident $INDEX_ALLOCATION blocks live in a separate
attribute inode, which ntfs_dir_fsync() never flushes.  After fsync() on
a directory whose index has grown past $INDEX_ROOT, a crash loses the
directory updates and can leave index blocks with invalid signatures.

Write back the $INDEX_ALLOCATION and $BITMAP attribute inodes with
filemap_write_and_wait() before the MFT record, which also reports the
error of an earlier writeback while the inode is in memory, and
propagate the errors.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

---
Changes since v2:
- Correct the comment: an error of an attribute inode evicted before the
  fsync() is only reported by syncfs().

Changes since v1:
- Use filemap_write_and_wait() instead of write_inode_now(), which hid
  the errors of an earlier writeback.
- Use ntfs_attr_ilookup().
---
 fs/ntfs/dir.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 6106ca727215..53e41ef38e61 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -1190,8 +1190,7 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_attr_search_ctx *ctx;
 	struct inode *parent_vi, *ia_vi;
-	int err, ret;
-	struct ntfs_attr na;
+	int err, ret = 0;
 
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
 
@@ -1234,19 +1233,37 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 		return err;
 	inode_lock(vi);
 
+	/* If the index allocation attribute inode is in memory sync it, too. */
+	ia_vi = ntfs_attr_ilookup(vi, AT_INDEX_ALLOCATION, I30, 4);
+	if (ia_vi) {
+		/*
+		 * Besides flushing the folios, this reports an error that an
+		 * earlier writeback of the mapping left behind, which
+		 * write_inode_now() misses once the inode is clean.  An error
+		 * left behind by an inode evicted in the meantime is only
+		 * reported by syncfs().
+		 */
+		err = filemap_write_and_wait(ia_vi->i_mapping);
+		iput(ia_vi);
+		if (err && !ret)
+			ret = err;
+	}
+
 	/* If the bitmap attribute inode is in memory sync it, too. */
-	na.mft_no = vi->i_ino;
-	na.type = AT_BITMAP;
-	na.name = I30;
-	na.name_len = 4;
-	bmp_vi = ilookup5(vi->i_sb, vi->i_ino, ntfs_test_inode, &na);
+	bmp_vi = ntfs_attr_ilookup(vi, AT_BITMAP, I30, 4);
 	if (bmp_vi) {
-		write_inode_now(bmp_vi, !datasync);
+		err = filemap_write_and_wait(bmp_vi->i_mapping);
 		iput(bmp_vi);
+		if (err && !ret)
+			ret = err;
 	}
-	ret = __ntfs_write_inode(vi, 1);
+	err = __ntfs_write_inode(vi, 1);
+	if (err && !ret)
+		ret = err;
 
-	write_inode_now(vi, !datasync);
+	err = write_inode_now(vi, !datasync);
+	if (err && !ret)
+		ret = err;
 
 	write_inode_now(vol->mftbmp_ino, 1);
 	down_write(&vol->lcnbmp_lock);

base-commit: 22555a08b7658197ef03882a1425aeb61142468b
-- 
2.53.0

