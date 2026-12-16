Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388354;
	b=qVOWqZSGBVw0AH2Yb9/88HdTrBTml+szopGOcUoyw6hkd1mcF7mvH5/2Zj7ZLVTqFAV/
	 kAMKbisIHZOUHUxzkg+gc1aW5PYf+ok88Pb0ycsZkuiRMBL2q/q2CBstEapFD2n0C6+Xs
	 Yvi8sOEbauvu2AasL6Sp2d7bd+G1GCzSUyLKiaHRtDEZaBJ/MsFpYLo4RYCUteR/CGBXF
	 JTn0BnG1U1D9JU3hnP7+sdsiScNMP95cX2z34/H5SmwuzPPo9+pOiFDpQBIXZfhyXF3lp
	 Id497WXIB9L7RwzHYSM+BjS0FBbmvyj0xP/VYF5bNBXFZv2PfGzVloJh/VIOR/w8/Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FuLhJ2edxTAOY1Jz7cq9JcqdYugPa2tRo5/LP2yqw7Y=;
	b=PMIs9/xC3cCLP6znDGXcHfcWkg2UOorfkGyuh7FHHkRK6h/D/XJs2IznBHFQab6QCADN
	 lb61o7/C4nORsINk2Gg2xGTvwxiQDVlsTPM1Rl5vWuVbha4AvHja7lucYh/Zy4gNV4k3u
	 wPcMEUe+S5nQbMq2llOMy3YRPYuHy4iQpFCXECwkrs3bl855gIswMncvOE/JSOvZO/5qf
	 m1vSAkI9KU3htLZ1shEt7IjShEelOL8M4WLI6hdyRdoh9oiwm/yEWgVbwRM4xMLg2mmTx
	 mf8A1ttp3UAZe/kpxKSOcypUtqC1Pw2Hh4Pm0guRMcMxC5UH2Mj0qKLHUMmWwbIXjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wv9wbgqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4C5606A33F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wv9wbgqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378501F01562;
	Wed, 16 Dec 2026 02:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388354;
	bh=FuLhJ2edxTAOY1Jz7cq9JcqdYugPa2tRo5/LP2yqw7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wv9wbgqU92DrarxdkXSw/+gj00DfguT9iH44XcdKiTSbWTf7GwEUonUv+EPW1sUIr
	 vVr0GQma52MZUVg9ivwgDQ9WA/r3613oP0bjSTSJ+48S8FOWBjlOfPkOAYsQAXgdqL
	 Zy57Ds1PfINg8Brp11EJKF2wCcLlXW3MmWR7nKBij5bjmWTeXUhQ4wH5W0NdZ7EtQP
	 XIEhgDcUDrkDLVjRICUB0dYN7DhqonU1lzfay8KDVR5azbAg77OjlvzQforz+n2iM/
	 nnpQjTP3cZrrMA7EO2XhA39ucwO5YU4Uobu+/vIwcQNihb/w+CHHsdKp1aiDTxuKU7
	 6uNKbWrxMIrsw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tal Zussman <tz2294@columbia.edu>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/3] fuse: convert fuse_add_dirent_to_cache() to use folios
Date: Tue, 15 Dec 2026 21:32:31 -0500
Message-ID: <20261216023219.1563453-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216023219.1563453-1-sashal@kernel.org>
References: <2026121546-nutshell-bagginess-f09f@gregkh>
 <20261216023219.1563453-1-sashal@kernel.org>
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

From: Tal Zussman <tz2294@columbia.edu>

[ Upstream commit b8ada80b9d6909c2fdb43f05cdd0ac3133ea776d ]

Replace find_lock_page() and find_or_create_page() with
filemap_lock_folio() and filemap_grab_folio(), and switch the remaining
page helpers to their folio equivalents.

Each index of the readdir cache holds one page of dirents. fuse does not
enable large folios, so these folios are always a single page.

Also write the dirent with folio_fill_tail() and memcpy_to_folio()
instead of open-coding it.

This removes two hidden calls to compound_head() and one of the last
callers of find_lock_page().

Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Stable-dep-of: 0c3202996b79 ("fuse: fix readdir cache size overflow on 32-bit")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/readdir.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index 3629f288a1f42..bf456378d11bc 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -36,11 +36,11 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	struct fuse_inode *fi = get_fuse_inode(file_inode(file));
 	size_t reclen = FUSE_DIRENT_SIZE(dirent);
 	pgoff_t index;
-	struct page *page;
+	struct folio *folio;
 	loff_t size;
 	u64 version;
 	unsigned int offset;
-	void *addr;
+	size_t folio_offset;
 
 	/* Dirent doesn't fit in readdir cache page?  Skip caching. */
 	if (reclen > PAGE_SIZE)
@@ -66,13 +66,11 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	}
 	spin_unlock(&fi->rdc.lock);
 
-	if (offset) {
-		page = find_lock_page(file->f_mapping, index);
-	} else {
-		page = find_or_create_page(file->f_mapping, index,
-					   mapping_gfp_mask(file->f_mapping));
-	}
-	if (!page)
+	if (offset)
+		folio = filemap_lock_folio(file->f_mapping, index);
+	else
+		folio = filemap_grab_folio(file->f_mapping, index);
+	if (IS_ERR(folio))
 		return;
 
 	spin_lock(&fi->rdc.lock);
@@ -81,19 +79,21 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	    WARN_ON(fi->rdc.pos != pos))
 		goto unlock;
 
-	addr = kmap_local_page(page);
+	folio_offset = offset_in_folio(folio, (index << PAGE_SHIFT) + offset);
 	if (!offset) {
-		clear_page(addr);
-		SetPageUptodate(page);
+		folio_fill_tail(folio, folio_offset, (const char *)dirent,
+				reclen);
+		folio_mark_uptodate(folio);
+	} else {
+		memcpy_to_folio(folio, folio_offset, (const char *)dirent,
+				reclen);
 	}
-	memcpy(addr + offset, dirent, reclen);
-	kunmap_local(addr);
 	fi->rdc.size = (index << PAGE_SHIFT) + offset + reclen;
 	fi->rdc.pos = dirent->off;
 unlock:
 	spin_unlock(&fi->rdc.lock);
-	unlock_page(page);
-	put_page(page);
+	folio_unlock(folio);
+	folio_put(folio);
 }
 
 static void fuse_readdir_cache_end(struct file *file, loff_t pos)
-- 
2.53.0

