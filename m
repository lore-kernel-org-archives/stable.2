Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011557;
	b=aNoMSHElNt8e4LWabrhvJiGzmGGjCvkhl99jI7ni43lr3hB13AqPnAnnVDdpcrQmV7M1
	 q2+uQFf5iecxRsc1yNcm5X/7Oc9ksVvGCBvYtlHOL0iFb4Od5tGvl1o6cVmSGsg2s2s6E
	 ot5d9NpXfreTIU+nB+5W/CSatmNKmiJj2gHnhmkcSpHcpxK3BnQqzKQ/b1egoqWOxTdWF
	 WXgH8pV/YnPllEJ1Wf4nhCb8TsCGUrth3KXtDw4iH/c2puIVJM4Z1+ZQWBtSaTFa0RSQG
	 ah/qFBlNzbsMZ9+/U2IhFU+XJBvV3pNmGso0FN4sAU8CvmW5OL9SNVCc3V941hXSdCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=24JOtLxC0Yjmyrl3XZ6BZW+Nx9KsfV37vw+ME1AecQ4=;
	b=EX6zv2Q2D1XoL8pMJMnpRv3eeiulsFKU7MZ+afmQZDRakqHRsMqvDqJ7hPXLns2uPoxD
	 kqIPk4RLiu6Rvp/+TGBClrjkT6LlJUipGiMFWzPaAuuZGBveFGOxdVMChYDEogWIhG8RH
	 HOp24scDSsLEFr2iI7HfLp2nKmjf8vtCTf9f58S/aEPo7Udi2BahNLIEcB4xW7+vzjxm1
	 kKur3eeUE9lL+3qNrF1FvvB9VNfvdEBtLUAiv2LVvf3MvI/5m47NYIvWGZY9ickPzHZqH
	 ocQJ9TxciuBT4fzGlUTy3THAJRVnMq6SujM2J2bR6WiZVGQxu9a9PR/MsZwsvhjwQxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3adM8+D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5BB606A6AD;
	Fri, 11 Dec 2026 17:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3adM8+D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797011556;
	b=nfqBXOuzKOQeiGP2ST7Tiz9MD7zSlbB1mFMBtW83BflqBSGqKPqPBLozDvSetSfxwCtf
	 dnuAAbybJrKjsxLUe8l5LE+VtD908TQLgUMWyYdgyADN0kvpHXP1oN3hXhp8Kg7VsXp9N
	 t9S4U22D+c6KspSiSxV2zgfNsROoaXOoSsS/j2h2PXe/kpL9qf+J3XyHxyAfIiXJNE5Iq
	 L6VDQB2YWTUBT7vksMkuScRkJXo+XAQyJfLwWr5JNYyhZ2eKaWHnZjcpwI9qqGB+e/FDl
	 mtUZg5jWDQ8SjdQjrfhq3pp1IxASgnLb/74nosDiKhP+RBd7iRjqsUdwabiDIY8cU2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=24JOtLxC0Yjmyrl3XZ6BZW+Nx9KsfV37vw+ME1AecQ4=;
	b=lZqO4axxvxhYQss6GXFafopoPGsj//ZJ47n/jpnsYB7IBRBQzcyLCbYIBUJlF+F28C9m
	 ElOAKuOT79QQKjJkxLCvz5zkhWI89h4w1Oj5XKSDWV0SpY6gTtnRsjiICCnVsFvYmqb4v
	 acH27DoPFcnavxtVXg/63nMwftozJV0FG9rolzCFe3C7ovBQd1iPrKaB9DXQKT+PpRZlv
	 Wvs3oY1V3fyRxpAZh6pnnmgeh6YrhknH3TAgYanmcXJvz2dkwOp46XHb1XvB8vNZcGyXg
	 j+KjzvXpRCtDajMwiqAAxVyM5cF2WC+jM5uTyTacSGZnzgNvL6IQQSAqpovN2MyU3+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E0691F01565;
	Fri, 11 Dec 2026 17:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011556;
	bh=24JOtLxC0Yjmyrl3XZ6BZW+Nx9KsfV37vw+ME1AecQ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n3adM8+DRxKNDWo5lar0qQj9LYY6yfixJWSW4e9XpoJtM2CbB7fwT04MR3ojVKPnY
	 RLOntrvLrz16YbLlaVV7zAvXgxIkgPikJ7uM19l5viBrp/jTCFnpFzBL7GybR8sUIH
	 gNkfRqB1Dj03KV6t7fNZplu/VSmOA8bL8d6KZJHWB4+dH0y53U6/4mZEK/Fym2QI8r
	 fkO8FEokKJDDYazOLhrePnIyKY71dKLbKKdDjl/VyIcJBc8Dfrcm2+TVOdXuoih8YA
	 59cmim6iVR0yOxkOKC8qPvB/9VzhY4VQug9+ngAxlQ96aV8aFZyJNzdxCBIprI/lSq
	 mikKNfDK5MeJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 282EB5296E;
	Fri, 11 Dec 2026 17:52:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 18:52:34 +0100
Subject: [PATCH v2 3/6] ntfs: read pages past the initialized size of a
 compressed file as zeroes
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
Message-Id: <20261211-b4-ntfs-compress-fix-v2-3-58a968045aa7@proton.me>
References: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4737;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=K48h6Z3ko6vMwArQqNwQDRcjRAqehTZCWq2VVN9czdA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmwZi4RlC/z9nlod2Xt46myzpa4cV57Olltwd8eRo1HZq
 w5eD//E1lHKwiDGxSArpsjS8f9GiE/It0/L4rT6YOawMoEMYeDiFICJHBNi+Cs2cwKvxcEw/b5X
 jlcb9Epqaw2CnirNrNlns0Jf8ZuEkhojw5m4pOY3Ke/MrobZaEl3STgt/1ZVe56dpzSS2ev+UzM
 3BgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A write that extends a compressed file raises i_size before
the initialized size and then reads the rest of the last compression
block through read_mapping_folio(). If the old end of the file lies
inside that block, the pages after it are now inside i_size,
so ntfs_read_compressed_block() looks for them in the compressed data.
When the compressed data ends where the old data ended, the decompressor
stops there and never fills the requested page:

  ntfs_read_compressed_block(): Still have pages left! Terminating
  them with extreme prejudice.  Inode 0x43, page index 0x5.

The read returns -EIO and the write fails. It fails this way every time
when appending to a compressed file written by ntfs-3g, if the size
of the file is a multiple of the page size but not of the compression
block size. This driver compresses whole blocks, so the compressed data
of a block it wrote does not end early.

Data past the initialized size reads as zeroes and need not be on disk.
Limit the pages that are read from the compression block to the smaller
of i_size and the initialized size, zero a requested page that lies
wholly past that limit, and treat a compression block that starts
at or after it as sparse, as one past i_size already is.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 49 +++++++++++++++++++++++++++----------------------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 15c5bb66240..98c0e81930c 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -475,7 +475,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 {
 	struct page *page = &folio->page;
 	loff_t i_size;
-	s64 initialized_size;
+	s64 initialized_size, data_size, data_pages;
 	struct address_space *mapping = folio->mapping;
 	struct ntfs_inode *ni = NTFS_I(mapping->host);
 	struct ntfs_volume *vol = ni->vol;
@@ -526,6 +526,27 @@ int ntfs_read_compressed_block(struct folio *folio)
 		return -EIO;
 	}
 
+	read_lock_irqsave(&ni->size_lock, flags);
+	i_size = i_size_read(VFS_I(ni));
+	initialized_size = ni->initialized_size;
+	read_unlock_irqrestore(&ni->size_lock, flags);
+	/*
+	 * Data past the initialized size reads as zeroes and need not be on
+	 * disk.  A write that extends the file reads the rest of its last
+	 * compression block after raising i_size, so such pages must read as
+	 * zeroes rather than be looked for in the compressed data.
+	 */
+	data_size = min_t(s64, i_size, initialized_size);
+	data_pages = (data_size + PAGE_SIZE - 1) >> PAGE_SHIFT;
+	/* Is the page fully outside the data? */
+	if (index >= data_pages) {
+		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);
+		ntfs_debug("Compressed read past the initialized data.");
+		SetPageUptodate(page);
+		unlock_page(page);
+		return 0;
+	}
+
 	pages = kmalloc_objs(struct page *, nr_pages, GFP_NOFS);
 	completed_pages = kmalloc_objs(int, nr_pages + 1, GFP_NOFS);
 
@@ -548,24 +569,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 	 * The remaining pages need to be allocated and inserted into the page
 	 * cache, alignment guarantees keep all the below much simpler. (-8
 	 */
-	read_lock_irqsave(&ni->size_lock, flags);
-	i_size = i_size_read(VFS_I(ni));
-	initialized_size = ni->initialized_size;
-	read_unlock_irqrestore(&ni->size_lock, flags);
-	max_page = ((i_size + PAGE_SIZE - 1) >> PAGE_SHIFT) -
-			offset;
-	/* Is the page fully outside i_size? (truncate in progress) */
-	if (xpage >= max_page) {
-		kfree(pages);
-		kfree(completed_pages);
-		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);
-		ntfs_debug("Compressed read outside i_size - truncated?");
-		SetPageUptodate(page);
-		unlock_page(page);
-		return 0;
-	}
-	if (nr_pages < max_page)
-		max_page = nr_pages;
+	max_page = min_t(s64, data_pages - offset, nr_pages);
 
 	for (i = 0; i < max_page; i++, offset++) {
 		if (i != xpage)
@@ -612,10 +616,11 @@ int ntfs_read_compressed_block(struct folio *folio)
 	vcn = start_vcn;
 	start_vcn += cb_clusters;
 	/*
-	 * A cb starting at or after EOF may be unallocated, so treat it
-	 * as sparse rather than failing the runlist lookup below.
+	 * A cb starting at or after EOF may be unallocated, and one starting
+	 * at or after the initialized size holds no data, so treat it as
+	 * sparse rather than failing the runlist lookup below.
 	 */
-	if (ntfs_cluster_to_bytes(vol, vcn) >= i_size)
+	if (ntfs_cluster_to_bytes(vol, vcn) >= data_size)
 		goto sparse_cb;
 	for (; vcn < start_vcn; vcn++) {
 		bool is_retry = false;

-- 
2.56.1


