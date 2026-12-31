Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737103;
	b=a46C6e5vdMiQnelRnVELk7b09pAbkWfd6uKgo8lh+PrcucPSYTGzf+xk96qAS6YUfffs
	 8QA23AbrQmybEaY/f/TPbUlXuHm2lZs7PWSWwlAn0y5CSKJq27zbzgcUMionhpAju1yT0
	 oZHNjgcKcf6pJ5kP7DlikZNe7odyZbu3eWbmmgQNmjoOvUL6j/lu7Dx1HhRELaAEDPn2s
	 onak4QC3SsrSjVsKnX/qlPiu2SR0sg3DKpQAM+fkzFPPl7BX6z2/bZkvcyyL4NAp/pNyE
	 eAw70WUMyVPqx2TB8UuRpznQ9winuJHzDmDbZanI2OfiKF15KlFI1KeUiuD9UQfwJGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zVj9b8EbVRw8DNSrxE+pTXIvnChQaXXrwyOJP7YTteg=;
	b=4iTyZPLdRkZtsWHKCxbggnQxbDpKuNm04NU48wU/Eiw8z3+s8W42j/SXrcGNXA1VnW3X
	 BwU8v+nGcTn7BcA6+tDnzbwu86tCivHZFZaiyk8zPEENUwSx5hWKCGQq6c/lVa9Xz3CXR
	 inq7nlD5/nD3A9SxgY2UPwsFaHCXQSfl2UegH5eZ9fUdOReRk+bgux28n+awAyGcPnFdZ
	 bot+umL9WetaPHZZVgCnbvceJE+da+TpaWwpe4cyJgZAks4csXvX2gauGJtTTv5Y7UBcN
	 x5kPqpGfSMniR4HevnsINJ681r1Oa+VgFv7TcIPSYFxD/TBWi3bCG43VW/JOUoq/6MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmCW6jTS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E339606A689;
	Thu, 31 Dec 2026 17:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmCW6jTS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737102;
	b=nc6J5L/mxlkcPFO+7jBC7M3SHeBiJawP7qt1CZM7Gi3dSTaEDhGA2PcqIM5NQCxOaaZ+
	 xzqTgN00iFAawKjicgDcRp8Uzzef2IWw/4e2++ZzxRNy0ydQC1mTxV4aj+2pAZSyV/NbT
	 gEBcPGiXW2v/JolGndlgMgqbwYaM3OcQenSSb0OuIz3FyrHzCttQhMa4fGdrcOZo6e3JQ
	 xEEiS4ZmV7ykOLX16r2LK+R+LOCI1MVijavw94cchu/ZYo77Jab58tR/qM2ukGLSe1ftu
	 xgZ+7fW/Hy/o3dMk1f/LRGqFMEZCIoi9cHR/Ng2873GpZcl3oX5ZuD4KwV+SbubC1gA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zVj9b8EbVRw8DNSrxE+pTXIvnChQaXXrwyOJP7YTteg=;
	b=MwaIpFNAwfcoN4lUf3irDcoyC8GDk4gt3twzYGAVT/uj67RkeJb3x5EBFF28FcUwHrET
	 oQsdSPq6WBhu/cnrFWOHASXQuYI4iM3XgQoMn1gJkd139y6ieMaFLDzZ/ho7NC/iUqELO
	 FOjL9KW9NqjMMeOWzhZ8V7A33l4VwjezoUQW6ff4mz1VVDVVso4XeUJBCFPcA5TqFs37S
	 QnIukR3BOgSNzXy+I2yaqVHAF6OPc5fJl5m5rYEwpTFKZ5Fxf9lM3kctm6Y6Qx5IcCa0y
	 epGhLjHrNjhm5SJLxT4KR91kgDBEBgxVYnqafFJVwoJnbPvhvFe3gtVdm9GGXwKNsyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AB5B1F000D8;
	Thu, 31 Dec 2026 17:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737102;
	bh=zVj9b8EbVRw8DNSrxE+pTXIvnChQaXXrwyOJP7YTteg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JmCW6jTS+j678a5PXWecZgZgbnciO0B5dJETmhibrhi3JQdCgjBImU7bGSlz57zlY
	 XNTA4vdfkYegB78bQQRaDzXRHbq3bL23GrNlgVRbLMsW42mylSXMBSILW04FOxQEmJ
	 mkgoOlyT45GTLCqY7tiQhvI03J5R0SRXqaR5T39Z1Fw4V9Cs6uCTIZ5/EbDjtr4Q6s
	 zvWGWGQfs3qgxaLCAb7+n9DKMAIomg/hkEyQxU5SDmGZJKE9etGhfDU7+niXLrjzGK
	 njuG5tOCZQ04PO5aQnOvdBF4S9+t64zTCoN6MdhNn6a12oB4sE7C+1bCKnDD35rMAC
	 BF6MOrC90fz6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE37954E2E;
	Thu, 31 Dec 2026 17:11:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:45 +0100
Subject: [PATCH v9 13/16] ntfs: return a short count when a compressed
 write fails midway
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-ntfs-compress-fix-v9-13-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3005;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=bF5xw+HdDyhzCi+DXPla5UHjXgexKrJna3CgLUfblPw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznuOWLFeaVRfPM9DJjO3mzJAtPKtmGqFleN1/Wo3JW
 r158z50lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCLNdYwMX89N0HjKXMLbZKvB
 6vzVi5vN86dNSEvxptbwt5PmJy28y8hw60SqdgOjYFHNafVt+3ZdY/0+JyCc16KY+dJec9H3q7g
 YAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When ntfs_compress_write() runs out of space or fails in another way
after it wrote some compression blocks, it returns only the error.
For a write that extends the file, the rollback then takes the written
blocks away again. On a nearly full volume, a 1 MiB write fails with
-ENOSPC although most of it would fit.

Return the number of bytes written before the error, as buffered writes
do, and move the iterator back to there. A caller that writes the rest
then gets the error, if it lasts.

tests/compressed_short_copy.sh in linux-ntfs [1] fails without this
change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 129a1377764..0f12beffcef 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1650,7 +1650,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 
 	while (count) {
 		pgoff_t index;
-		size_t copied, bytes;
+		size_t copied, bytes, done = 0;
 		unsigned int page_offset;
 		bool full_cb;
 		int off;
@@ -1724,19 +1724,25 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		 */
 		short_copy = !copied || (full_cb && bytes);
 		if (short_copy) {
-			iov_iter_revert(from, copied);
 			err = -EINTR;
 			goto release_pages;
 		}
 
 		err = ntfs_write_cb(ni, pos, pages, pages_per_cb, page_offset, ctx, &ws);
+		if (!err)
+			done = copied;
 		if (!err && pos + copied > ni->initialized_size) {
 			mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
 			err = ntfs_attr_set_initialized_size(ni, pos + copied);
 			mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
+			/* The block is in place, but shows only up to there. */
+			if (err)
+				done = clamp_t(loff_t, ni->initialized_size - pos,
+					       0, copied);
 		}
 
 release_pages:
+		iov_iter_revert(from, copied - done);
 		for (i = 0; i < pages_per_cb; i++) {
 			folio = page_folio(pages[i]);
 			if (!err) {
@@ -1753,11 +1759,11 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		/* Start over, and read the pages of a whole block this time. */
 		if (short_copy && !fatal_signal_pending(current))
 			continue;
+		written += done;
 		if (err)
 			goto out;
 
-		pos += copied;
-		written += copied;
+		pos += done;
 		count = iov_iter_count(from);
 	}
 
@@ -1765,10 +1771,8 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	ntfs_compress_workspace_free(&ws);
 	kvfree(ctx);
 	kfree(pages);
-	if (err < 0)
-		written = err;
-
-	return written;
+	/* The caller gets the error when it retries the rest, if it lasts. */
+	return written ? written : err;
 }
 
 const struct ntfs_codec_ops ntfs_lznt1_codec_ops = {

-- 
2.98.0


