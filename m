Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297160;
	b=HeprvkD7VDeFdrIAhoH1sxjRBh1TQSEv9O/z08f8xYUs+6Bu2gAEMhsD20uaO8R6Wmcf
	 yfqQstQm/+zSszjVYUm+V42rLDxFwZvpHjbPrh7Ju2PpjQqMX+robfcV1kwV8ytQ6OVwi
	 1A1HKX6FhVEHKp7AVZ6j+IcohoizZfJvmxiU7SMfaKqePzUxW0YDGSOuUTZNwu/MOwoLZ
	 +JxJyNn7eubcCz+jPlSQaBn3AfqxcTEkjHaI1E3zSvx1iz/YcGcK0tOMJqg+qdMR41Yra
	 GEbjdvF4mfSg7QRDm8WMW7TEXiDqfvowXByIqSl5LF+gHrbqeh6wlI6MVETUceZHfnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297160;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2T8Nz/J3UHacOZPd21+4AcPB6q6lPUifRo+LvjQssxM=;
	b=Q9sgj2EYdquwgXhT06oC2pfGJ9cjwiNG8qOgvNFn42Jsfx0axPfz93jyuhhhQEAzbVNP
	 y83Q016paiL1yFrrkZoTIPEkULWnHx7Ih80888aBuW8vupe2gx/kkyYhSIGWmXIgUVw+9
	 Ls5aNjhbJ8StR5/cWKG+OASRB9u7DhWqKlNQ1sICGtNKqOiuVUB9jc+y2XpSLbOLfwZBQ
	 GBhPaLRg+ofndAJtLaYjB9IjL9vpYlW5VGWYlGeHOCD2/9K1ZpTqhZA8R4tIcT4egqY63
	 XenFdpKwR4V8LAtnWJQ2xsgIx8798SItWaJCM5nWjFRQHAhgOoLQs6JPsHIs1wO7vng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6fh1FiG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA48D606A329;
	Tue, 15 Dec 2026 01:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6fh1FiG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297160;
	b=KZ3fiN34XHHV5JAU8aTMIWpZigeIDigJpIO5aPtNWUMw+Bz0/0vu16CsU0D40NWAIdZu
	 OdM/tRV5XDc7ewaq+aHnfPq3r2ZHzLsFQ0csVDNajHd18q33BK2OcIWa1hBoYTUsb5LXi
	 5RbpHHs7aMEDRTWKDZlsBAgxSJLocJ1gIQ8rI+VDO3yda68NKwhEvl1fUqP7nHT2DnrfF
	 fJyyHRBSJOSPbFeDKFflmdf8Q5tCGm2Eh1uluhX8tNuzi0wjQILDuMNwBn0WH64Y+alpX
	 jNaybPu1ZcYBv3eni7Va+MQhauGtCd+X9CAmhyGHNRTx569JlJNs2waQ5j8gothjqJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2T8Nz/J3UHacOZPd21+4AcPB6q6lPUifRo+LvjQssxM=;
	b=2XB0BLZBxaKEo1HRhcIgaahnh+2eclxp0QKfxtF0w9neVkHyQWabEUvfd8GlJzJMsiKP
	 EGa0P6MCaJWADDKTgrdxu+CDR9JgEKa97ejTD/Xtl9FSXjOKt+f5h/T/1j3cMtgQWDE+o
	 ctj5xuvOkB2FIGOKP8wOcqaoS2R0j0iPDdqb1uX2zOP9KyxI5cwscFt0HN4L9h5lIEReu
	 ki5nFl4uAAsl2MD7sOBYA3eNXBDjVzUdxveWF2S6A1wfTvBjTt9SyzaFUZoU/QFxXzl6/
	 kT7IJb3Mu9GqNK5Qa6qzX2Q38wLpvTQcU0NwOt82WKCfhAS8Ja7o+JJxCNBRBe6CSNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECCC71F01568;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297160;
	bh=2T8Nz/J3UHacOZPd21+4AcPB6q6lPUifRo+LvjQssxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h6fh1FiGbD0iMCbvMXFs2J4+edocey6ROiHvfLMcMI1LcBZFVeeFPcSjjbBUPgTAR
	 NZdkd8n7pXELApVhU5qFfDqULm3qEmKO5scFGkt6r/IaOZ09r+v7nF69ezVFr5/uhS
	 FYSb9u7I+IaHpfG9DIggtTd1FEom80F0e7uAUavf7kwhvgIR6v5PPgCyU0n39/6AoM
	 mb7zswPyfQN2Q/p0LM9+pqUTGHyCeD9V52s37JJ4d3BT2gFGSEFRYtSqhCqQth5llM
	 Bk/zl6DPu6iDhplyce9Ql7ptbhGp5krqbZamtYO5H8AceqQmGSSpcX5dLobEtliht/
	 ONKB1qwKoXvWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A22953E7B;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:12:37 +0100
Subject: [PATCH v4 3/8] ntfs: read pages past the initialized size of a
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
Message-Id: <20261215-b4-ntfs-compress-fix-v4-3-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4831;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=uMw4VNM0Htm6XBHuP3oi2pcuwRj1LLzVx01sH6jRilk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSzO6jOfHjzK4BTncJ/t5cLyzAPc+d1n2OQ8eacbt
 62a0CTZUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIn0qzH8lX5UnnNKp/xVKOd2
 saxfk1efVdyfmqH89uSWec9FYtOKvRj+iqc/6mD//M7k54cfi59+XN0o+dtqjvD9NuO6eVLs0Rp
 /WQE=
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


