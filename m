Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899135;
	b=VlFBsPbzUB0pIj6ROeu0ZG5vPNHbwRYw3vvBHJZtnKmeROX7u++RExbhNa+wrzbjj7Mh
	 dy4d2XT0whPO3scRNYHoao6C1PWImZNCYzKkYLYXtmyoeRuSLhqZ37Uhv5uFOcca9k89t
	 EGM+rD8t9EeRbSr+bS8ZmSHVJlz1rfMVIP4+4Z2iasHXRxwof6zRS/eES2VjmGXI/Zv+j
	 lO+o2jiUPPmvQrJLXbpg+5kOkeqbBAwRtdWCJ4qdx2cG1Z+Bb+Fjx8jINKDwc5Ik3YrIh
	 CqlhBzdOtBgwSjgvbdb7uCtEQug18zS+JSOszH9cgNPXtrPrvoPR5SBeHDT1hoI8phw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899135;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2T8Nz/J3UHacOZPd21+4AcPB6q6lPUifRo+LvjQssxM=;
	b=R6xTs7mVc9VzMEz5cpEki2kW2f3L5AsTxJVEt8asKqDsQKqZrKTVu2PBMWObQKxn36Fv
	 Y5cci+tcdKBRByToosd6BPiqrzYe4RSzLWYRbXwbUBB4inyh7W2UkMnEM+XjSBCbUZnbY
	 JbsSlvS1DXy/W2X+OKwMs07LHWuugq69vPlTQTF86YNUuD1goybjCG2xEY0KrdhGntJ2d
	 8jUHFeRAN5rqWHkzp6ikwO7eZXCI4H4CQLUsj6GdPtZbKLE0NcTYduhggNgdStFWB2thN
	 g22vjnbFPcBTXu8hz4XraxhyT4fhnMDc8mlTaTk/4+LBWG/0VXjees3vyZ7hWp77U6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThsWjzhu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902A6606A337;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThsWjzhu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899135;
	b=O3M18JPA+8xI/2YkjadzRALeCSm3sKCPBYxC6KJcKiD6NQZ/5ggdrFx0uakT0oPvjtmk
	 75g3xw27240KEQjd7LVvtzSs6JdB+PTRz1IEDfwflj9xJwuvU2c/jIjqSup5UYJy7K3xv
	 ldeohwjfN7Gp5ly7PkliExS245YSToO66qrCuCf4fa3pjuiCszVUYS2E6SMXfik8a/z29
	 pMKyNy4VMwrb0vKgPhOpnfXEemKA0hS8t0PUI/6OlJBxfEiskEGjo8i80bYF1ifRrO05N
	 9JB8/W9Wmm+L2uQDPUfhMsjTabMGgrojBP8oZdzVrusQbwz3+10OYiKeM2gNsIPvVKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899135;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2T8Nz/J3UHacOZPd21+4AcPB6q6lPUifRo+LvjQssxM=;
	b=cGcxSiH2kg2bQ9roxbaoWnKfZn4iMm6+OPWidRvXnC86dfwXNyQ3BJwI2OjLCHsg9izf
	 3n1YLPSYZEHzALZy109VuEDl+fm04lKHhkufbmYZmNxenaOAVyY5SiUb4IzyUHdda0rVz
	 mZl1gnkOdDrObOp2acRenhdqs0HvRLXJbzi+GKd6br3gbdHeIyUlsss0qdLG1ikq04TET
	 GXzVOSRc3g6lms6ZwEtLnLIqLlTkAvMa17nT1N4fda2T7LmTUrUrwkiqz9tItziqS3qJj
	 os4kWygXEuN530WyToWvL4MMtEzd0WmlXe1bfQeIBOG0gYoT8aKP/QW84r0EwspOqww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B1D71F000DC;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899135;
	bh=2T8Nz/J3UHacOZPd21+4AcPB6q6lPUifRo+LvjQssxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ThsWjzhuE4SK5usV6nvwsKte5JwEQwTm+NmLQ0yoNva7JjdZGEAEZIaSM+VYPVJVp
	 FZsl2XyL0bwabo5qkYidlSEvvP3Wu1yiA66RssL468AlpfetTc8SwpmI2AyqFOK8nq
	 Gx3iIZGBYR/rR8S10drs0KmVDMk5dqeiKT4E0dUp0q0dRf4UntG3iZS2zLMMTcXQI8
	 ApdzNVBCY9nde4DkAs1Tpby0LmuHSXqALyFaIBGgdMORUVsChV9L3LokO1IRKiBKji
	 dEHTYyPkv8rZYmr/b/LLY5BPfzo99V4slDERgjA6TEO9ueWbIpeYBTc4NJWhtXNzGN
	 zBeo/t9NPC2ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD93F56529;
	Tue, 22 Dec 2026 00:25:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:32 +0100
Subject: [PATCH v6 03/11] ntfs: read pages past the initialized size of a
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-3-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4831;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=uMw4VNM0Htm6XBHuP3oi2pcuwRj1LLzVx01sH6jRilk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw1Wz1Wy/bFjRpv1ET4bxvWlB68/CuJNJDx58dJ4vl
 rj9O0dRRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACayciMjw+QJC7Yr84RyGWpp
 folp+uwUsuJAheDJ6aZxH3cyarmZzmf4HyT+YeW7i5rCC2MyDOQ29E64uKH/QNhCLo6U+XPtXyU
 rMQAA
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
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 49 +++++++++++++++++++++++++++----------------------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 3de81d92b53..080bfd5e111 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -476,7 +476,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 {
 	struct page *page = &folio->page;
 	loff_t i_size;
-	s64 initialized_size;
+	s64 initialized_size, data_size, data_pages;
 	struct address_space *mapping = folio->mapping;
 	struct ntfs_inode *ni = NTFS_I(mapping->host);
 	struct ntfs_volume *vol = ni->vol;
@@ -527,6 +527,27 @@ int ntfs_read_compressed_block(struct folio *folio)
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
 
@@ -549,24 +570,7 @@ int ntfs_read_compressed_block(struct folio *folio)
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
@@ -613,10 +617,11 @@ int ntfs_read_compressed_block(struct folio *folio)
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


