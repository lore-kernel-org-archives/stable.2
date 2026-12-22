Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957454;
	b=gd5idpMvbx158N4oDGxQcXhMTDA4oIEhAS2lxomi0rFp+VE7J99CdIgHq0Rj4xlmIsco
	 AyU4F0HHbeyf/zcoGEv0eU++GOAN3aQ//p3OXAF+02OVkdIfPH+BvCi9ohJLbmVe4FhM1
	 xwvznq4W6xudjKcIDIs7T1sNR9RlatfyEVaSPdsAX9HHAlmbMuly2/zyU6dkEePoPVMhv
	 ShCbP3Jwmw4YvSVUZon/JpVc9Apg/D1fr4p4rqbyOBil/wlIHTS2geopd8pNjUntCjWbI
	 A159rJ+muH/UGqw5H/qo+sRtkByOkqNd+rdtUKTdt8idRf53d53Ak4BCyFR7BZ8WRsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957454;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+u5ovwXf3ogdH3F3jCV4TEeHVtW8dCVB+KMThTOwq1s=;
	b=yOVzDzW4dWtoWAH6sWncFIzkPAv1AmswrovVM52QMhI5MB5qyyH7HBoajdkmeVyNwwTt
	 0kE5d2mg+U7MuBN5LuqT8qLNWPyIv9lLjc0f9nLx7o1lMwMnZbZg0f1g54Q6l74wn0EOT
	 bTuOYKa7G6MLYsL43Aa07JP06ktCccimDTCE+zgdERo9DGDwedGHNZPw3huEGaVrmaguR
	 C3UY8yH6TWFNTs9t4xZAy33gOdyxEorHuga8T9QHw1Vf+1ltEsU2js3mbkAeHe7de9Iki
	 gui8MlmSNeTaiK8maFzrmAdbYdilmoailHjaqSL/r3Os/j+7qOD3olLfjOaREWpQtFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vz2FQ2LZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DD4606A680;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vz2FQ2LZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957453;
	b=ik3tPPFGevibMjCyTDvanOozDfiOyn1EmkdyJ4D58bEPUTZghPQG7Pq9toavuLohPu6E
	 M8o3BUS/Fj9FF/HdrUVI8YULxk2GHDsTCWQIYiKtmiWeJV9QiskENRt83p+bBEm8FIgYl
	 vrD56kwvnM/IueTbI1AuTVpSp06pyZlW9edZq4ABCJLzc+vB+zgwctiZXY/Hh94H3ikGd
	 hxO2sST2EdRBhzu8Oh5BXCQMeiIG8fiBM62BQRmaXCuTO4ecztRztbYqOgbKQ4TgCu+2P
	 WVh2oNU9TDaNnfx+6T6F/TDsLkm5nBsEIjUCKQLygugbv6rM1OpJnYb49bxek4Zguxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957453;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+u5ovwXf3ogdH3F3jCV4TEeHVtW8dCVB+KMThTOwq1s=;
	b=ozxEybDup70OViZysqkg+lBzeSNn6JrisQdSwR/MlMi9Ob0HDQqpW4M6AtDGeNDli3JH
	 OUmv5osYk1BMAxuvmZ6LQoCwhV7/v0ZTZYKK4j+KMCFtKaVKUUQLWjqbhxUXFIZAoU011
	 8K0hUUb051JIwlK9BmaY+m2f2KMm7kcCVmmurg5+AbJ5O5G4+AemObz/c7wXOJCoQ7Ofa
	 qKzyO3V/MDKWSSOQo5SFcng8UP1PL3r9d7S0AVTKZAwIGcwQgfQJEDjNzDxoLNuBetTX5
	 sJtKwgJcHun/rSu2C4JvYWcKJ6yhZkQuZdZVx01HU4gVx+ZnpaDVAuHdL57RJPCLTzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DE4F1F000E8;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957453;
	bh=+u5ovwXf3ogdH3F3jCV4TEeHVtW8dCVB+KMThTOwq1s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vz2FQ2LZeryTYlUsWqsXKtCD4mxh37ZI8GNnqlGulmNdwrlbP9o5/9/dOVflJwXuL
	 UMeaIRAFEFq2e6t1ABQ1MmUHXpn1Q+TefBAIK6hySq/wzrvA1nXCW//kATPOUxDs2S
	 NuhneAdQIhGCItZybBhcxljSgZqykiWRujor+vepm/TUeFNYZJzTaqPwY0hOzueOzq
	 Y35L1/cy7EOzBPHK1qSRvSNhiHptO06AIu+ciVwAVajg7ZhmHJDPAAa7jx5iWFVYGp
	 WHPbne32W5GShMrZDONDQOTUHcePYCQrV8udsKZpZsFcnT0ApvWlidSzunnWJht/PM
	 jcfxcK+VOxAvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A934056915;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:33 +0100
Subject: [PATCH v8 07/16] ntfs: hold mrec_lock while a compressed write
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-7-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3887;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Pi3KlDCYeaFXilfjXsRgFG5bRKReb2qZdynnjxuM8RY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5R7Gx25YHJhx9t6Sh5NDpp6xUD2bl1s1++X+8iAxk
 cBH3rmfOkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjAR9b8M/9OnuRmrrHxb/TV+
 lsHElZO4pHpf9EzNTtw38/Cl7dcTvF0Z/mdnLN2YEDvTmmnLmvKiHNV6/4M1e83ljbvmdKypyrr
 5nwUA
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
the initialized size.

A lookup that holds mrec_lock can therefore run at the same time.
ntfs_getxattr() walks base_ni->attr_list while ntfs_attrlist_entry_add()
frees it, which KASAN reports as a use-after-free in ntfs_attr_lookup().
Three processes calling getxattr() while a fourth rewrites a 4 MiB
compressed file on a volume with 512-byte clusters and fragmented free
space trigger it within 30 seconds.

Take the mrec_lock of the base inode, which owns the MFT record
and the attribute list, around these updates and for the initialized
size. The folios of the compression block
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
index 94c91dae88a..8b43f50e291 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1493,6 +1493,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		int pages_per_cb, unsigned int page_offset,
 		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
 {
+	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
 	char *outbuf = ws->outbuf, *pbuf;
 	u32 compsz, p, insz = ni->itype.compressed.block_size;
@@ -1570,7 +1571,9 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		memset(&outbuf[compsz], 0, rounded - compsz);
 		bio_size = rounded;
 	} else if (allzeroes) {
+		mutex_lock(&base_ni->mrec_lock);
 		err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
+		mutex_unlock(&base_ni->mrec_lock);
 		goto out;
 	} else {
 		ntfs_copy_cb(pages, pages_per_cb, page_offset, ws, insz);
@@ -1592,14 +1595,18 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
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
@@ -1611,6 +1618,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
 	up_write(&ni->runlist.lock);
+	mutex_unlock(&base_ni->mrec_lock);
 	if (err)
 		err = -EIO;
 	goto out;
@@ -1734,9 +1742,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 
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


