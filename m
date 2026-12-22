Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899136;
	b=yYGuv+mJlOK5GrC6v6TgJ+GZAvguvx1lxOEmukxj+HbdNakDdbYMK5H5RinlgImIFH3Q
	 UJ9AWtnfh7hmonAYhSnvSQKINJt7YMgEanOTPdGM/Un71d6Xkkq3CO2gDGAwJuVVWtCnu
	 qksXtRiWY5xqGRPa7f/H+5zOrnB1zOOkcbR/k6kmWRIeByUGudrUyvoAI46GlwaAB0wv4
	 XNIFh8pss9qaadx9xlm8vDvsYXDYPglArenWU2nrE8ywEn2cHLWNsHfVSvwTvGbSo7Qhg
	 5OXzZPhIcqaZ/XqFeLVwKiOx2eDCj8Gnzn8dvL+gWmv579TprRGIcGgCUzUZ81FlndA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899136;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vgx5LriER0rnumfUpjplALdHNj7wGytNopf9fMVbLII=;
	b=XHxE7ygUohv0y0Ix+PIQr7GrW26ukNeA8tyaTkGRvTESQ1cFSXMMRfVFsHJzqE1I3ETA
	 Kap4Y14DlB061W0hZPa21CPI/DNS6UmRp+kbt63RHj/T7KyZvMr9a8XBIR3eW9U9VbVyN
	 X5zo089hp+E/DGWlfu9b29tHEVrU9ndbMeKb4CjS/pusP8B5brHYwQmg8Z3uye52Go5eO
	 CJRhXWhIg1H3/CeEJ4NoMyzoR1BW1BP6KL33onUAo6hf2b2e95CdDKwiJUKs7/AdWY9dJ
	 28valBSGppk/ltWsMTenu6Kz9Mr86o7NLPG0m9qE6nOHbrPe/XNmrFKWGpZolZl7ppQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L71mrkSi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05E7606A683;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L71mrkSi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899135;
	b=Yc2/lVRmd7DMtfqhhg1sJ33xmSbTqTZ4C+o+nA0iLU5SIhBixhSdf4u7X1vxXJUNLCHi
	 BjD4gILKbG8LYDAwieSoLS3X7dU3YPjzJurP1VGLq3SZr22sKOegycK/M2YwjVpC1Rirr
	 KQDcCJpf8XJgYkfR86GH9EfLCoJLpuxwfTEZoxO0G9cmXq9W9mUCjRc4//1TvKYHQmvvz
	 24duZe472wR+A3hQ+wCLfLHbuka/vopRDjhNu3rq4N19dw4NweFUNW+OKQsTqO4olTNEO
	 RiutrbaAc6EArJ+HfqBHhfY7Sl+XjBiRliKUOwCOF2iOFJlqvA6KQUr2HUTcu44ESXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899135;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vgx5LriER0rnumfUpjplALdHNj7wGytNopf9fMVbLII=;
	b=uAzT8JTD+d1MVPxSctTQmNAXhYIk2paHl/2W+fxqF/U7MbDVd/4ehlILfU8fsZSgeYPl
	 i3X+xN34+C+8jjpn5+N8lagbRyXxBpteLgwwpP6M+2Vhm51Zuh/XX04S0aGOJqiVhCvm3
	 xMPhQx+U2n7x6HHQypRUZyyGoRHSej+Sf9J/8cm6MBwV2MQ0GJXZEDCZEVsb1jatvNPve
	 SatO4RWErJnfT++CkZsVKZRF5rbMjfNPvEsgOXDK9ZxSM0wGfWl9wO4oI3fi1kFg1tqIE
	 qyL9Rn2YdGYKSX7iXScD2h4LogAdQqb2M4I6os4xfqDQVzWA1UpfU7yNORDDlOeXQeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A5521F000D9;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899135;
	bh=vgx5LriER0rnumfUpjplALdHNj7wGytNopf9fMVbLII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L71mrkSi0ggs9UAMXOR2ZW76a/ps7w7gS9XPRWTVHm4bv8WtBFaM2sARF1RiL0BDD
	 pFWwd3Bm7J8UkN5LNrfOwitNZUQt3hQzsvpPtNKKbMwr0OOdqtjxbExrZ3IVvJPnNp
	 2MAN/CFurmboIDsvQi6Gye+vHA78EUcOMYOQoekPXl7406PJI2IwAo2X4vR8fYE2MM
	 iBUL09w2H0kEelAGi7LBNMXhxLy51DpWmyCl0aD5yz4O7SVSCDbLVNfwHvya7D2rtH
	 bmq7YRJZXyP46cU/rqrLfC42sbjJ8RCjVOG0t2ErMZraYiTTOhSCZd6ekmm+vpL1Iw
	 bKdSqqJZQDTeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86A2256534;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:35 +0100
Subject: [PATCH v6 06/11] ntfs: hold mrec_lock while a compressed write
 updates the mapping pairs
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-6-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3973;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=PwaK87PSp+MqyRsFXys8Xxazt34rzz0UgP/BJEHAUQ4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw1V1fm733mQGc7+7c/CSCs+J0mdnFzkUzLPvzd9xP
 n2D4hXPjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExk0mlGhnuT57+8ymS8OkhI
 PD3eNv3c9ZUnrCbrTH9mfOVXTkrR5lsMf+XfzRNdbVi0warYtXgJo9PpbzIrQisf/Widd6nq/2b
 3SD4A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_write_cb() punches the old compression block, merges the new runs
and writes the mapping pairs with only the runlist lock held. These
steps change the MFT record and, when the mapping pairs need another
extent record, replace the in-memory attribute list. mrec_lock protects
both, and every other path that writes mapping pairs takes it before
the runlist lock. ntfs_compress_write() takes it only later, to set
the initialized size, and for a named stream it locks the mrec_lock
of the stream's own inode instead of the base inode's, which protects
nothing.

A lookup that holds mrec_lock can therefore run at the same time.
ntfs_getxattr() walks base_ni->attr_list while ntfs_attrlist_entry_add()
frees it, which KASAN reports as a use-after-free in ntfs_attr_lookup().
Three processes calling getxattr() while a fourth rewrites a 4 MiB
compressed file on a volume with 512-byte clusters and fragmented free
space trigger it within 30 seconds.

Take the base inode's mrec_lock around these updates, and use
it in ntfs_compress_write() as well. The folios of the compression block
are already locked there, and mrec_lock nests inside the folio lock
as it does on the iomap paths.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 76ff1ec7e4f..f7a9fd8633e 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1476,6 +1476,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		int pages_per_cb, unsigned int page_offset,
 		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
 {
+	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
 	char *outbuf = ws->outbuf, *pbuf;
 	u32 compsz, p, insz = ni->itype.compressed.block_size;
@@ -1553,7 +1554,9 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		memset(&outbuf[compsz], 0, rounded - compsz);
 		bio_size = rounded;
 	} else if (allzeroes) {
+		mutex_lock(&base_ni->mrec_lock);
 		err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
+		mutex_unlock(&base_ni->mrec_lock);
 		goto out;
 	} else {
 		ntfs_copy_cb(pages, pages_per_cb, page_offset, ws, insz);
@@ -1573,14 +1576,18 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		goto free_rlc;
 
 	/* Do not discard the old compression block until the new one is safe. */
+	mutex_lock(&base_ni->mrec_lock);
 	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
-	if (err)
+	if (err) {
+		mutex_unlock(&base_ni->mrec_lock);
 		goto free_rlc;
+	}
 
 	down_write(&ni->runlist.lock);
 	rl = ntfs_runlists_merge(&ni->runlist, rlc, 0, &new_rl_count);
 	if (IS_ERR(rl)) {
 		up_write(&ni->runlist.lock);
+		mutex_unlock(&base_ni->mrec_lock);
 		ntfs_error(vol->sb, "Failed to merge runlists");
 		err = PTR_ERR(rl);
 		goto free_rlc;
@@ -1592,6 +1599,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
 	up_write(&ni->runlist.lock);
+	mutex_unlock(&base_ni->mrec_lock);
 	if (err)
 		err = -EIO;
 	goto out;
@@ -1715,9 +1723,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 
 		err = ntfs_write_cb(ni, pos, pages, pages_per_cb, page_offset, ctx, &ws);
 		if (!err && pos + copied > ni->initialized_size) {
-			mutex_lock(&ni->mrec_lock);
+			mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
 			err = ntfs_attr_set_initialized_size(ni, pos + copied);
-			mutex_unlock(&ni->mrec_lock);
+			mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
 		}
 
 release_pages:

-- 
2.56.1


