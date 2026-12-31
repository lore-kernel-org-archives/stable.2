Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737103;
	b=17Q1T9gZQ2AZ4/6GCDE7A2Sy2ABKHwpjWu5SSdl0stVwR+pqw4bSZ5UwwwDr787/bqCj
	 fSpRX49d87JfweIX7ls1a1GyLtgRb8uPS21ZSJNHwPxm5psvn+NlcaX/1ik/FzAr0uU7F
	 4r0qTYLs9h4wsvQ/1PeM+yte92kOAlU+i9Q72NzRTC8T05lvlIVhp/tYbJDaI3jtfYJeo
	 JO3graFaCaivnmepCGNfy3IXeimBCibkFFWlO4r9NDD4mEQcdAPAiw9lMqLyM7NaC+rDe
	 gA+TlcqrkCWKruxxTaFIQcFxbyr6/1TkbVX/NOW/uDxg3eEDbUA0u/Vxd+uUaEjruvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1E7MVsgbhrqQpsoQWJSFaV7lCyh/kTwfOYeK+LYifLw=;
	b=m6X6Zw1vnx9I1dyFns4EbHtc9dfj/Ok+91hXTKOmT2JXU6IwY21Inr1OOWLWKdkZ6fQI
	 +jxnsj+nJB/Fw8zKiPL9UKjrKaJGVm/LkZHW+s+TCGiV/GaTzzeKIgm+JhuSiA37VYG48
	 PVSWsB2/ri9+GWU1iRmWdtbjSSn+R10ZULSEOVhokwwXU68D0b9IKx/yPtQvsBM6JL+Gz
	 UpUZufMNFAKHxCGeCCs0O3HFfVMn3ozvq1cDtrnJ0lBY2NREf0lcuAKbKyrg8R1atyCyV
	 btbtnLgh7mdGFk8dBY9NSCRTGFVy4Peu2N2jGuY6WCAt8WE6mt7bq1L6n783/marx+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbeabhBJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9565F606A686;
	Thu, 31 Dec 2026 17:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbeabhBJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737103;
	b=14m3NtqqDdmiWDrNc/cYSzH/Syguu8DHZWg2KYxZTLtI8+vMHAR1X/Wt69elFWxs50Ue
	 otZzrnonLAvb+onuGn3uwj1ADmlQcEOmS64YHixkSwNdAeHbnJT3Ey01yY2OsYoZVhcFx
	 hkVK7996JpUKMp8fyqyf1LpsC6fQbIPq83QNs8T9dkrVEKZZs0fos5rEcZO89qMGQr990
	 MQlR0Xb/IfrlGL7vmC7tu/tTwlsIY80sMLVcQvLWD3zAli+QhwnUtZtK/0A50sAtj2XCq
	 Bs0oZlaW9cDCrWyl+fEwLBbJ6qi6gxeNOLhUA9fxjObJFC0fbgNbt8PiqCgSNdziH+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737103;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1E7MVsgbhrqQpsoQWJSFaV7lCyh/kTwfOYeK+LYifLw=;
	b=CWpMgfoiCNs7AKxsTKqdTRdVAkv1GHmG3hXVyxTUJVx8cELfZpLpMiHhsxBIS2j0/EoN
	 SBn25DyDDr6QCEBWbaZ/MdwhLjax8HAWe/OIy1yAWM+5kiAh21rXkLnTwwXB5xpGNL6MC
	 mLJX0WQMnhipCsNqXrRL6qVw90AUHvJcfeffPol4us2ilEGuRcBGmUJsbmn6Gk/fu/uIq
	 3qhh/9W00RLa9JrujHqgVtM7JHo0EJ0rVpTTXxQxBljmQ9/h+mfU4EPBqhnv58D9MlZjT
	 yMcOKmzuWCyoWyNT1alu9KF54XtNAxNd9fFd/m7uyBcEMNqm5alQWf2OVPUWmzbBW8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6CD61F000D4;
	Thu, 31 Dec 2026 17:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737103;
	bh=1E7MVsgbhrqQpsoQWJSFaV7lCyh/kTwfOYeK+LYifLw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DbeabhBJPZQLq32aalsTmgUkxLnfjC4zu4RVWqm/MeDc7PY/dfy1AvkJNyuAMKBn0
	 enJPKsfKtB9l28T0bOqnK5jsHKl07zhCzMm86vJhQh8WfpuP+G4UY5+abKoH+hL+HP
	 KWPDo5DlnyjdXZHAM/LLsBSA2ewJCjr9h4kikaYTvKWZllSePa7muGH6Uq5N27vQBE
	 EcPuRdttcd3NPi0TdJIOyM3sJIjJ98i4WT38sUb+Bas3g6itfUljql8o4pBhJNlJ83
	 Hyl/w0o0dZrG783UQEkQfrNEogjE7RycnS6j/k4EoTHp+Mvi5DDWz9css37nrLw4Ya
	 ovwPebctJDU3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 741B054E1E;
	Thu, 31 Dec 2026 17:11:40 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:40 +0100
Subject: [PATCH v9 08/16] ntfs: hold mrec_lock while a compressed write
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-8-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3887;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=JoIt6ZB4uxKIa0Bt5v61REpcspMXeMQY2AwrrJOEMcA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznmPaW/7+8pXlfy/psKHY/XzenB6GOZo9J88HpTs/u
 mvbfkmgo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABN5f5rhr4Rw24WmiZmxO46/
 cH/kzu3juzUtZ8Jns/JnSY4XKi6fu8LI0Cy3LPDosopf7XdVVBc9u9lrmXp1l011hrt2jO+nnD2
 MPAA=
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
2.98.0


