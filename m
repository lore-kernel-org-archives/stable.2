Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936324;
	b=1L3zXJx5zbZilgHlyUW/N0SIa2B73zsgUjR3inoBpxEkbeJut26TmfmobxyxORVQgHiD
	 7Td37pL1Fwlg/wBuT5aNiX5OFGW5DiVeI61/flF4s+JoY/ysjbOnUpi9K4DGVfe6b0YCM
	 C04DlFMKmv25ML+tI5mHx8TgIoDYhSHdcn8OlAFDqCP9jv6LGGlbM1ix8oARFqzEaAz+I
	 CrDRaRPlUPZ3Ss1bcvQQ0g/s3t0pjvcChnjGMv1WkIVgDzX4FYwQgAJyI2jZRfKkz4fgG
	 SjGKliy1r96trulYynuS1Nu2R5/gqJ/on/v/QqEpyhvTYxr8qUA65nYjWDXLGiaA4zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936324;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OHMhec3o4M+r+djjwCaMfRB88pjyT7mj0tttPZIo2tA=;
	b=F+VcXxN/xjwnb22Dc6/U632TWw2YwBI5BAXDLLVfzsCtoIZUPPgu6rcB+DQHikTWWZNC
	 J9rbTmJ2MwpZtH3Z8rTDsgJA3yJUUudRp9ZckmWL9wAE/vaKEZYI5FV62cOxrly1ljBc3
	 Ix45/aVVGIdSGJgJCPQTSkWrErqaoKtbD3Mk9S8eXQM4GwQToiADKOFYQo07chxZ2da/8
	 DX6tAopk6dp0CZMxaP+CMs4b3NBGNgw39y0AXdzCGVuh59h53C8JfTsndngW8Z4p91884
	 2gYNv5VFZbzStE2nL9anYdYRZ0OnER2qOG3Wbr+SgfJpgQ3Ex6XhAm0WlTTgldeWWDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdBqNUwu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215DF606A331;
	Thu, 10 Dec 2026 20:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdBqNUwu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936324;
	b=JYIAZ3NqHj7KgHSPQja2Qs0Ks4Pc/GfOz2afMLYxIZ+3OaF0/9TPkWhyHqeBJfbna7Mu
	 abYA7JIcVRbk4YAvK4066kOreo7ZayLhulC7YcwuqX+I0xocoioeFSTQ2MCduxL41SLmJ
	 ENdGpwJVtKN7iXjexMr9Bk+KBzJpjf6+m73uK2OCTw9waSHzfjKRQ+6ax6XHP+rjDtLlj
	 loXbkYe8VDIMSe3RKDeisbW4lHxeO5AU9t5OSSxcDtAJWLjLebPy/rT8mYkcJmrLS08sn
	 0SSJmATKGKztz5opHcw+Qw64/8ol/LpFzFq9Y8K123MrlS27w+0C+jdRHBMl/uUVluQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936324;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OHMhec3o4M+r+djjwCaMfRB88pjyT7mj0tttPZIo2tA=;
	b=n8Udk2z15qWFfAHcjjx7fVVMPUlQu7P0rePoJ02djO1ZN9l0Q1ZuN5um/GpSwvnTqc4k
	 miEfZ9p1z+yfDwiUQzdioT9u83OdfuBPt08u0fBudx5qNEhvU35fNXPAeZDhPa9NkYo12
	 TcxJ1ttywl1jk3khglEFKdvfUsbEh20mlsTMpZJTZvtJxesT6SGxya09zRQ38DAtst0J7
	 doeBfl7D2zysebQ78PcNIqg9ULGK0jDjQpTzIQqE4GWvwhWEBYu0MsMUPO3BAWNSfQceD
	 cf/8tOdTvguTQ3JARDHRAKvjPZciPvVdDCvjrNo8rC/HfVw+Zel8Avs8o/y52FE5fTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 692681F00A06;
	Thu, 10 Dec 2026 20:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936323;
	bh=OHMhec3o4M+r+djjwCaMfRB88pjyT7mj0tttPZIo2tA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WdBqNUwuch0+3fwVyJhKp8laBwbbv5hGPuXpgqH6mDWKiOw9FkaWlGNScJLG0TVEj
	 V1qBmZfyYw/Hp87RqHooToTS+m2RUD4hQ3EfIlDrGMIw9JOCsWz9HTlsOa7kVYKKiY
	 99/iONycJ8oah3lneGmFF+NBovPJYsL4sKg4E4rdwTEQ7wxM8y5Eoe5w7dcOYL4gpI
	 gg93cWqMjCHteyR3pIHYLE+ym0DxvRSVT0eYilWE9dfebKi0V31rcdeJe7oP1pPUoD
	 g8mlNfWxKwZslVo7OdaSJdMS29Uj+FO9iNPouHZIWhwdXfYWpyLjpyhwuiy1OelN/U
	 sjR3ob5qZhJ3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6AEC522F9;
	Thu, 10 Dec 2026 20:58:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 21:58:41 +0100
Subject: [PATCH 3/5] ntfs: read pages past the initialized size of a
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
Message-Id: <20261210-b4-ntfs-compress-fix-v1-3-e47c6b90a93d@proton.me>
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3916;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=UQWZAn52CDFWa7sa2uNrTzElHM3yJpgblx/8b9eYBCo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxpoXrxjLkvlV4lnrM4dDx0jd4jVqXHuSbTfJ8J/NidY
 vO3S3FbRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbiKcrwP0Kk5fO0uDKRymkO
 oRknN1gHpEyr2W+/YYKVh83+4p2TVzL8U8g5d0s8u6Vq2sKu+lvyN75vO36ie8WV/yxyHq5pdg4
 feAE=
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
 fs/ntfs/compress.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 15c5bb66240..485c202565a 100644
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
@@ -552,10 +552,16 @@ int ntfs_read_compressed_block(struct folio *folio)
 	i_size = i_size_read(VFS_I(ni));
 	initialized_size = ni->initialized_size;
 	read_unlock_irqrestore(&ni->size_lock, flags);
-	max_page = ((i_size + PAGE_SIZE - 1) >> PAGE_SHIFT) -
-			offset;
-	/* Is the page fully outside i_size? (truncate in progress) */
-	if (xpage >= max_page) {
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
 		kfree(pages);
 		kfree(completed_pages);
 		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);
@@ -564,8 +570,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 		unlock_page(page);
 		return 0;
 	}
-	if (nr_pages < max_page)
-		max_page = nr_pages;
+	max_page = min_t(s64, data_pages - offset, nr_pages);
 
 	for (i = 0; i < max_page; i++, offset++) {
 		if (i != xpage)
@@ -612,10 +617,11 @@ int ntfs_read_compressed_block(struct folio *folio)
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


