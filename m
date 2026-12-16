Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388590;
	b=3LXM8IoPBFIHQsX/8T7VRj/0kSS4iqxTaGzcm2yZ5w8z7tBEZTcSfO86WvLBdkAAjweV
	 BD1+4H7orKBYNiyc62Ep9I64hz3Nc/t1Sj6IgOYxlovFYyujoApIvNUOFJ6ZopCKJmrhQ
	 reOsiH+HvWSyrrpEpjvs2F+2Nk98dCzAgyjkjnO/yFJRFWv+kQ8crx1Mj2JosG0DePW8D
	 1AEXAcOMgKvdVQ2/Z1JIr5nkP6g6+BgazsQoVqYOwt5FZWY+Pkgr177LjN4U9jrRdZbjO
	 tRAE/K0h3d0p7ZdSX8DkciVd54jPXhkCjLxcF5G6IK5cFgVDNVIAB/z+7QZM6pbukCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lhHlLBKFHqvM7rVUioKsxsL0/PC9O8gwarVtLrvw6bg=;
	b=SSEJBTrXNsFLurqRJlifXyZcCgjDFdsTz9eYuk0mWxFDWmp3ZUoXjlEGFygJBqhBQk50
	 +cYwgrKyOMNhsde2Jm6bXgBLmDjGD7MqKbGu8ynorfJ96O8UL9Xa5f7g67Jv6ELxDE4Nh
	 Xntmu9tKFDGLNR9bkwwA+lbjH6KRFZCD/+bMx81nckOkLZgyV95wreXeOYfSmHLOCj0/t
	 dk7QvPBl0waHVpS+lBCq3pGkVPE/QZ0intNwJkH6MI3n3Su0C7ZaT1/7v1MNyZVYH9zlx
	 dqS2JMjJH7n0jkE7Cd0XQYVoKgbzA3g/DahGXvXCWuH0qlAupsJKmheUv0xqmP9GBFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P93ZpVt5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEA9606A327
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P93ZpVt5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F441F01562;
	Wed, 16 Dec 2026 02:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388590;
	bh=lhHlLBKFHqvM7rVUioKsxsL0/PC9O8gwarVtLrvw6bg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P93ZpVt5K5apGPL7m/uGAegnLIasDwNrIR4GKS9ViLOSPjvO3LuEm8mX4Q8nORdW/
	 kRg4PlaA2giuRy6H0a4bNUuZMkFTjG+iJd/hhrQetn8rJD1ARSz57SEPzbPhP6QFty
	 wIarV3eRdRlH3VsCRGCPwkWMC3HpZAz+Fu9LOYdcLS5krieL0SEXy1UUcPnmI3DgiM
	 q93bgICToeM85xC1sfyYE8icDTr3CLrSRJ1LmeXx9WSCtyLSQhFZd6XuHD7ObTs7/d
	 0/3JHWMzu47tHGzBE5n9+2XsAYLOXyQm8bdyBWOTNs/X5+gWpdS1eFR7SOU3NAeRc6
	 avIHErJJnCvtw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tal Zussman <tz2294@columbia.edu>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/3] fuse: convert fuse_add_dirent_to_cache() to use folios
Date: Tue, 15 Dec 2026 21:36:26 -0500
Message-ID: <20261216023620.1599904-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216023620.1599904-1-sashal@kernel.org>
References: <2026121546-submerge-astound-52b4@gregkh>
 <20261216023620.1599904-1-sashal@kernel.org>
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
index 902f8fd97e8f3..c29ce914866f9 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -35,11 +35,11 @@ static void fuse_add_dirent_to_cache(struct file *file,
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
@@ -65,13 +65,11 @@ static void fuse_add_dirent_to_cache(struct file *file,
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
@@ -80,19 +78,21 @@ static void fuse_add_dirent_to_cache(struct file *file,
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

