Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944368;
	b=QBdOn9aO8He2ENnrlI8fB564KjWk/jw0/cFx/+HKE0Eken0vmXs0GktMo+SVsSHM/VsK
	 aNKG3RH8w+bSrLAY0ZPewAaMdZqOzJtDwSJQPAilu4ampQrH+mnf4P3zs4746G4wQT34z
	 h7rJYZZDHIIpW4tHTusybpg3M1gTqhWpN5pZySnFk7U6fkYBshw0FiMW9DNlTLx0Uqsde
	 Q9XwdXE12aLeEo4YZEXtWpnR7cQxlIkb+UQzgwfiYrZ11eFRfQVfoz3SANus6wayOmQHE
	 UGVngoWnb3MCcpCzdDy4KnOBQ3vgngGC8FGlMCbdenlwq0XxNP/2B+EhbyVhpfy7uVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944368;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+u5ovwXf3ogdH3F3jCV4TEeHVtW8dCVB+KMThTOwq1s=;
	b=GHg0A2EfxaRruxBIn/fPWjOWycN0CBDBs1HAqb2/3GVgk/fPPq8TC6jGnlBd/Nj7NlfK
	 T4Ys/riwTxzxcd4V3BQJ5st0bjDV2uk/z7PQlxnyAM6vmFaZu6KkR4ZpkVPolkG8KmZ32
	 umveQqjOosAV+hwtEstqOacl03JpzUSoHKyVx6euGvaeP4soiCKo6bCH1vHBqdlqcuyp9
	 YFdIXplxZv4X3YB0pXAjpYhTog7pSgEWFjzmXN5lAlsLAJyvaWs+CnuBxvyR7ZE7635/L
	 GBUqwL8+u0B1Q+xh1YP06IZQyfpubRMLWaBBewe3WdWp1bqtuRh2Wn7nCeTcE6x6GOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzxR6GX2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F7B606A6AB;
	Tue, 22 Dec 2026 12:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzxR6GX2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944368;
	b=GIOOoDQFTGo7J3btqi6lXVdOnDvzqDH6Dd25KTZN/xgCAMun+fklC8gdj2Qk20vwOEHd
	 71dqhEDtDBXtRUZ8RM91g0OUcIJdmqC8qOQHuVF+uQAiTVuZBIy20RxJrfALqt43IDzwY
	 KXLF9mmoe1pQwV7OidQEhqW1PGQTp3Pzoznx4jN6xqdPZN/cvmUXcHt1GDroORc9gp30D
	 OInG+KQdeLKHDoQ+Ff/J0fbxww89QMHFkadVrc5TvxmidSBGqp8vv/ZgDiTqlX0ktboZ1
	 Vp6meHYmDdpqCvXifLWC8XqxV+SwEjZ0U04CkOusyomVF/hQKEvDVJWuNkeAfqVpbCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944368;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+u5ovwXf3ogdH3F3jCV4TEeHVtW8dCVB+KMThTOwq1s=;
	b=w/+rod5ywbNAR8ejJX5eTL3A45OAiE3FvKb/EuWi7Skn3t15YYuqEZHxSRm0WiY27ERw
	 2iMfuWpv51mTthbMMAJiMWyee0lRfEbKoTcbFZQ8XJTrLzbWa90VTzYJG79YK+0xGI4mR
	 Ay8PJslWIg5z5s51WhnyxlRneh2eTRrCMP5mD4wE8nMfJDTCJJFA9l+YjXRTaWWlRrdfo
	 F0y/i5uJE5kDhWuyUhCa0H1mKSlsPruZ4+n2taf70/1TB5ibMXimtBDD6b6fwZkOI1/E6
	 rMvgcAF/fZ7UDarkg9JZtgAmfJOHao8OtEyZEEeRN2H95opwLnGLU5hiOoAljzDq76g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C9CB1F008B3;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944368;
	bh=+u5ovwXf3ogdH3F3jCV4TEeHVtW8dCVB+KMThTOwq1s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jzxR6GX2hJqLT7eizzzC34UBgH/u41UGc7sv5KubjA8GdKe27zBiC2usyHjtN7dy3
	 SNUCi0Ws3Mg/wcipNmJwydVSkYR10QsuUZRXkHH/5OPKD03Oz+ctgWr7pgHXEzXwtN
	 7KFZ+16HkDCkD3ghKlwqEt38YRhbBiFTYLDDQeRfhmLsSEESGJuWaJ7vPHMxxEn3i2
	 aSgVic8+vO2nxa4n5k/Ljq5JKMVdDcSF4hlMFRt/Xate6EA/MiU4NCuKV8pkOLdcw9
	 PRjRkugH5LboGu7t/ZfZEchVlbOnpiO+SFGm04ldeImDpoONxkTwIddpTouhkVbTRx
	 tIkCKUmBESKBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C7FD567EF;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:24 +0100
Subject: [PATCH v7 07/14] ntfs: hold mrec_lock while a compressed write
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-7-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3887;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Pi3KlDCYeaFXilfjXsRgFG5bRKReb2qZdynnjxuM8RY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEnXLgMmvbD2qbj78tX1iS4Csxnl1We/obcaZWu6+V
 mq+E492lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCKLIxgZ2vw3yCx/dulS3Y9F
 qkuv3FqrbcT944HdXIM3nl9UWzvX9zAyPF2r0XDv0iqHigdqG5Yvr1QUvntG0kafuSogffnFA7K
 snAA=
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


