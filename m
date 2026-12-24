Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125466;
	b=WfKVPfSN1sBIb3NdwnEt3sC4npYUDAVDDIW/x5Vx7romJSzDVLzYyESHvyTCY79dCQSy
	 fpXe2t8zpw2IxIy8UBYTNgZyN/ZGHoGwOLDkPGYq1/cB7EaoPQ9KjQ7lAXRpxH1Mue7ik
	 Fn5MEc0XDczbi28NpB+1a9KtyqHy2a5ewZtjJY2DHyqLTQoaUgD1rH7HovFu6LnQGDmbS
	 xEd1UHamr9Q3D+6eZpA4mKMZYuJ4srvkIdFgEhPNC2vK2+ckhF/pLwVnLziFGCnpDEzUm
	 pTrly18LkrAOVVIWCzMdSJ5lAbqNr9ugJLafKZMvRTwdIAnI1IRC3+7EPCWBsAILwBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125466;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pudw1HQbc34UyRlD0ij5zEW6Pr8epSTqDWTth85/t8s=;
	b=3tAHLoFIOkPm76Is3lt4cE2OLAodbGgGj4Bb4vF5Pz6/M3b2kC4LbrSpX14BpOapCxDL
	 IJ6ttiSdoDwCUonEpXNwEugQ5fORd3e0BlZczIZULj2Vsgwh33WGMgG/16yj0balQRvn5
	 DrqQtUfUk3PKvBPmtxsM3NdZ/RpjO9XUJYYc1JAU0k8JrXxWjRND4pvvupVywzS2Tiehm
	 MLzs7hHfDH92TF+3NtkK3WY/1iI6d9+IcSgKDrNHJ74Ky7lG2TaJq40PueS1Q3cpNHZVY
	 RrT6KaE7kGMCSfnRusv0lXnqrCYXHKTnEjuGgVzkiTZ+bHpuAzP+8mPsuk2o2ff2qIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="s2uRc/Rd";
	arc=none smtp.remote-ip=91.218.175.243
Received: from out-243.mta0.migadu.com (out-243.mta0.migadu.com [91.218.175.243])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AD6606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2AD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s2uRc/Rd
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DqBuRo3/F991VzjR6mqmiOjZvHGHx8mx1FwRv5EtVyQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798125463; v=1; x=1798730263;
 b=s2uRc/RdGjGXnsbKNlIp7yz4ZVNrSIs5c62L6OTr1CHUvnl2OffonCSF7IzyqxFg+Bgdraqo
 CA7W+BHj8srzYc7wcmXwsOPTlmI9Hi5cuMdKXTQx5Duh74gTPYdV6B+V1C6w3Wx1Lif9kdrpOKz
 boFtzLtyQQZN15z9aJ8+hJDA=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b958ad4469c0e781;
	Thu, 24 Dec 2026 15:17:43 +0000
X-Mizu-Trace-ID: b958ad4469c0e781
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: flush directory index allocation in ntfs_dir_fsync()
Date: Thu, 24 Dec 2026 23:17:35 +0800
Message-ID: <20261224151735.665840-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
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

A directory's non-resident $INDEX_ALLOCATION ($I30) blocks live in a
separate attribute inode, which ntfs_dir_fsync() never flushes: only the
$BITMAP attribute inode and the parent directory's $INDEX_ALLOCATION are
synced. After fsync() on a directory whose index has grown past
$INDEX_ROOT, the MFT record and $BITMAP reach the disk while dirty
$INDEX_ALLOCATION blocks stay in the page cache, so a crash (reproduced
with dm-flakey) loses the directory updates and can leave index blocks
with invalid signatures.

Write back the directory's $INDEX_ALLOCATION attribute inode
synchronously before the MFT record, sync $BITMAP synchronously as well,
and propagate writeback errors in ntfs_dir_fsync().

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/dir.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 2ff90852bccc..cc19d42d1955 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -1145,7 +1145,7 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_attr_search_ctx *ctx;
 	struct inode *parent_vi, *ia_vi;
-	int err, ret;
+	int err, ret = 0;
 	struct ntfs_attr na;
 
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
@@ -1188,19 +1188,35 @@ static int ntfs_dir_fsync(struct file *filp, loff_t start, loff_t end,
 		return err;
 	inode_lock(vi);
 
-	/* If the bitmap attribute inode is in memory sync it, too. */
+	/* If the index allocation attribute inode is in memory sync it, too. */
 	na.mft_no = vi->i_ino;
-	na.type = AT_BITMAP;
+	na.type = AT_INDEX_ALLOCATION;
 	na.name = I30;
 	na.name_len = 4;
+	ia_vi = ilookup5(vi->i_sb, vi->i_ino, ntfs_test_inode, &na);
+	if (ia_vi) {
+		err = write_inode_now(ia_vi, 1);
+		iput(ia_vi);
+		if (err && !ret)
+			ret = err;
+	}
+
+	/* If the bitmap attribute inode is in memory sync it, too. */
+	na.type = AT_BITMAP;
 	bmp_vi = ilookup5(vi->i_sb, vi->i_ino, ntfs_test_inode, &na);
 	if (bmp_vi) {
-		write_inode_now(bmp_vi, !datasync);
+		err = write_inode_now(bmp_vi, 1);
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

base-commit: ac9b790b8ed2d225382caa0d815b68bcdf4bac1e
-- 
2.53.0

