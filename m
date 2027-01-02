Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889203;
	b=iu4AJDO9+o08HifnZs2idTLBKw0eNia8nGTlyX8BUXDsreiTdL+No1pVIzYz82YawJqX
	 2DiQwZRw2Z+R7DN1y5CwYdW72PxTMIKSKOVM3ztIUqIocOb0vQzl5+VJDRuFmBkOzOIcz
	 l04hmYBC/8Y8sErFSKcOyMfj5U0O+KenAb3Y0oX2Wav6yuaQb44i+KhAXdLKhd5T7V0x6
	 q0adsS35BGBTZ0b0j0acyhgwcarV28gEEuxQVodrR39oeHyp/7Qo4yruG4Nk0mdKkI+xF
	 ZCk2Fj57RdHynavYLA2g0c12TqtYYaW4FDQ2TVLk8jDdLuRjqqaeRPGNmqbt9rMdXSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889203;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WaZp4ndUBheNOAAK1k6tNVUmf6vmm/a4sE4sLwWiqRM=;
	b=nfEDh1Ped10oiHNE6cKVvxBJhwzepuFlUpNrUJZ/W2EOV4Flg7ICTH4JW74v95FzUsTy
	 lCwRC6FIsLKHM/dl3XOUnltA/nKXJl6yrKx6ykF+do3ZY8yUTTERaYQQVRHtfLrZ8jAFx
	 YUAM4Bx+rDhKkLOnnc/wwTy2zCD4IwLxpFnJMj1kPcL9wWETH5B0v6YdTkkidOgDtCvEo
	 Hj3RD/G39p40PLm73j6zRE50OD2vvegt8FdlX64f37XyxjZoIqB8TsPK/OPGi3C+1a18u
	 Hqp+q2s9F/W30KCRh2E+YXSWcjawhECWoJQX6+P7d6onk5tH/wUVa+k6zhgNJSgoHVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YBDFNwtt;
	arc=none smtp.remote-ip=95.215.58.74
Received: from out-74.mta1.migadu.com (out-74.mta1.migadu.com [95.215.58.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10E0606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10E0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YBDFNwtt
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4z5Pj4h77DNJHK4QY8eqIPeA7PThODu4hzUS7jBrrwE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798889200; v=1; x=1799494000;
 b=YBDFNwtt8fmaBdliudpg2IK7ejWH17EHgM/BsQCgXhTjWx7Xz7fVBrotmGdm5nCBbjpbLk+3
 AoIP8ALLdjysIsQKJE0MCRoKlL1HnkmVFZRGpOMKC7H1vVWa0o4B4kfyyXws99LHlxndEUiu+es
 4LaktMAKANYHCVRy0QQqAHF4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cd0eba67b8fd36fb;
	Sat, 02 Jan 2027 11:26:40 +0000
X-Mizu-Trace-ID: cd0eba67b8fd36fb
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: flush directory index allocation in ntfs_dir_fsync()
Date: Sat,  2 Jan 2027 19:26:34 +0800
Message-ID: <20270102112634.3930480-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224151735.665840-1-baolin.liu@linux.dev>
References: <20261224151735.665840-1-baolin.liu@linux.dev>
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
errors of an earlier writeback, and propagate the errors.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

---
Changes since v1:
- Use filemap_write_and_wait() instead of write_inode_now(), which hid
  the errors of an earlier writeback.
- Use ntfs_attr_ilookup().
---
 fs/ntfs/dir.c | 35 +++++++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 3cf5274ed340..9f7c312ca36c 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -1145,8 +1145,7 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_attr_search_ctx *ctx;
 	struct inode *parent_vi, *ia_vi;
-	int err, ret;
-	struct ntfs_attr na;
+	int err, ret = 0;
 
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
 
@@ -1189,19 +1188,35 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 		return err;
 	inode_lock(vi);
 
+	/* If the index allocation attribute inode is in memory sync it, too. */
+	ia_vi = ntfs_attr_ilookup(vi, AT_INDEX_ALLOCATION, I30, 4);
+	if (ia_vi) {
+		/*
+		 * Besides flushing the folios, this reports errors that an
+		 * earlier writeback of the mapping left behind, which
+		 * write_inode_now() misses once the inode is clean.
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

base-commit: 8f2594c03330da34064cffa0a205336c72921feb
-- 
2.53.0

