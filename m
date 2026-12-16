Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388057;
	b=QDHa040wePj1MkptgpZ+UFqispBqWnmW3thFX62z/twyxUNvPPEskwUNI4ALlHJQJAV4
	 T4hiL5lErBjnrEuUbgSz8CxbAWwVhM3Nd+kH23R3KZGS67a1M+Y+35bFXe/LHnFSWl/oK
	 mavEah/OSE5XJ4dd0mA4vJtTQx8gCyb80W/7HejMrGts5+fITZ0UoEJPmilY6MIxQ8GJL
	 YLEsuj+gaNgZhNy/mnVdH2zmDFU4C15FXy3hFA0SMzb8NHnUu0uVqF4PU6ZreEj9FXbmR
	 ScuzvwNfXyV2IqUt5L2GkcSWIDsrIZa34BZNdEHXzlirFFSejwx4h+YWRB7K8X9HCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KAdW0qNga/L/ZAuk/9YfCq2URIoAVhoTCqK2sMOVDro=;
	b=gEpykRykP9Rqy6jUbxNM2qCkGpBXrz3LKIXB200MZUIIIk0KaHY+IHKen18dNDM+ERiS
	 qkvEoTOZzBaFR8OsneFFWsGV6K0hoX+f0ctlGsQC+dUpagLZMGu+Tpy2mYnIqaY4uDuW8
	 H7YPMtTbr50l2G+bgeKFkUXvuYn8anXj0hjpPyb5NTJV8bg91ycD0sfiC/X8BTfSpPFnK
	 91fh8NVHDhwYtE8QYkKiJvsp4i6X4C9fqpOBBvuE1Vg+ndOqtXOTCc2ABa4332V7nZ33i
	 gYs+neCCTJP4hpOAaF95AqwEJf5mBI/iB2wrcuTv7NuWbBb7tOUmnR7mUTsqL6qrYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/Nt3Akc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BAF606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/Nt3Akc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E721F00936;
	Wed, 16 Dec 2026 02:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388056;
	bh=KAdW0qNga/L/ZAuk/9YfCq2URIoAVhoTCqK2sMOVDro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d/Nt3Akc1lQxgaW7YTDgCQqKvxeCDHZhcSfKAvLhONCaumIl9iZ0Jht6bez9Pu1Cr
	 D5EqWHfeJdfEqlJ9qIuSzJisj87aTnQkfIvIly6+ZCYht4NwZbUHPl20k9lUbJmAoj
	 SJfbJqurRmOMH2zHjnwRwckL7URz/NDoujr1NhsckLCxh++PSBrrjpdu81Hh7IT7hF
	 DVtIlTZPPcsp9K2+H1bdQoeB+WDCFaJ1bGNemvKa9tKR6nMghKdraSHQLVn5lprVf0
	 GymeRCkG/SkI6W03QYt2UPttKX3MZeHL+feQgIwkC+/JtffAMcPIn6Fj9USpU/zX5Q
	 HEeSOLhDNC27w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tal Zussman <tz2294@columbia.edu>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] fuse: convert fuse_add_dirent_to_cache() to use folios
Date: Tue, 15 Dec 2026 21:27:34 -0500
Message-ID: <20261216022727.1557144-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121545-citizen-flogging-96f3@gregkh>
References: <2026121545-citizen-flogging-96f3@gregkh>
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
index 21e77783a97c9..fe9623e5fc97a 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -34,11 +34,11 @@ static void fuse_add_dirent_to_cache(struct file *file,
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
@@ -64,13 +64,11 @@ static void fuse_add_dirent_to_cache(struct file *file,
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
@@ -79,19 +77,21 @@ static void fuse_add_dirent_to_cache(struct file *file,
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

