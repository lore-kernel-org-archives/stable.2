Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388817;
	b=2VV1m9bBv1F3TxHVB0uyrbVvWHyM6kooItlmHTGNRBfjZMzx/iibt5IV8ZgUSNhGFEiE
	 UrMD9Skq2gsmhSmnp/j2f26gvu8StpyCM2MOlTO6WZuY1r0jB8SKKCMXMu5HYlQGyvSWc
	 Akz50/AzB5sdjunzuYg6jkQYpgjlBkRon6EY+argsyLnQZme1D4FR5IKW9TsBwoAMUCRZ
	 w+1HlbTkKy4JqaptOoGsgbH1l+/DHQ0uPmpAcPGp/vkTVUbNPMp2oQdwUqq1EFDMY+oOC
	 ZcbNzhOO7iXqlsTJ9AVaqZEgdWGSgs298YPnw0mE3DXGtnz2lhpLAxdj+y8zec6VkLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sji6ZOqSpr2mHegFngRlmubteA2JaDwKVXqT3RYJqVc=;
	b=4LJJ4QqLDLEa3lxRmDU/8JN/z5GUsORrIqmZj8abJrHg2x/mtGdeUp3x3XP3HVefFj72
	 zpeqEduH8TLkDKqKECd3L57q+k65kf90D5oda/kE6I9lNf5C77ugCtKVvG450gu+u2GHm
	 T0vvsDAi+XohlHya/SVEx+QGqSlnCQNq29glHHPsTurhMsl6hTl9sM2r7ktwmkOmfX2YR
	 0BldaFuyaz6frEoWc/aVjZBPSwbV81CVfnK6SuA50Ux/O/i+ZS+L5Go1vDYeUODnBRdtA
	 2eiGwNJBAxkwGfjhr86I+qECxegFsVaiwaV5LqJPoXhMWYNPSQAuho95c6hnW6OIj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X99uvGQa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACD1606A33B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X99uvGQa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67981F00936;
	Wed, 16 Dec 2026 02:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388817;
	bh=sji6ZOqSpr2mHegFngRlmubteA2JaDwKVXqT3RYJqVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X99uvGQacyDAgliuays0npNYga88j6WoeuQbS4pSlNc0ew0vVHPp0qyaS4AQGzKeC
	 sys+C0EyOBCZUCM6V6vDkv/+ZONWaLD0Oc6/sTrny7g9rlJlk7G9Wvv03x0QOsSYSW
	 x00uBYneVGlKMlIOMzke8slonhOymRrGETgvXu7dzIEjx4P9jbGswI95wUISaEDQd+
	 AH5GluCqj0HVf+2NQMWCUbngQMjJwWBT+4itE4NjlZlOUr/1cVVYfHoM98DEi7WHeQ
	 vlmJ9pXcpi3Vz8lZdF8WXh3I6WXHXtIf+KHCiopiokgp/QdoeveIAp4PnZUQbewq71
	 Gq1vGt7752x7g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] fuse: fix readdir cache size overflow on 32-bit
Date: Tue, 15 Dec 2026 21:40:15 -0500
Message-ID: <20261216023949.1617642-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121546-narrow-oil-c7b0@gregkh>
References: <2026121546-narrow-oil-c7b0@gregkh>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit 0c3202996b79d2c9fa55e95cc821cee1b37df3df ]

fuse_add_dirent_to_cache() computed the new size of the readdir cache as

	fi->rdc.size = (index << PAGE_SHIFT) + offset + reclen;

where index is a pgoff_t.  On 32-bit architectures the shift is
evaluated in 32-bit arithmetic, so it wraps once the cache grows beyond
4GiB (page index 1048576), and the truncated result is then stored into
the 64-bit fi->rdc.size.

Instead of fixing up the shift, keep the position of the new entry in a
loff_t from the start and derive the page index from that.  The same
value is used both for the offset within the folio and for the new cache
size, so no 32-bit intermediate remains.

Fixes: 69e34551152a ("fuse: allow caching readdir")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4b4222e6-7496-43b6-a0cd-fbd47bdeddb0
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: Adapted the folio-based readdir cache changes to use pages instead. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/readdir.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index 4f280c9a43dec..4484e823f43af 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -36,7 +36,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	size_t reclen = FUSE_DIRENT_SIZE(dirent);
 	pgoff_t index;
 	struct page *page;
-	loff_t size;
+	loff_t size, cache_pos;
 	u64 version;
 	unsigned int offset;
 	void *addr;
@@ -57,12 +57,14 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	version = fi->rdc.version;
 	size = fi->rdc.size;
 	offset = size & ~PAGE_MASK;
-	index = size >> PAGE_SHIFT;
 	/* Dirent doesn't fit in current page?  Jump to next page. */
 	if (offset + reclen > PAGE_SIZE) {
-		index++;
+		cache_pos = PAGE_ALIGN(size);
 		offset = 0;
+	} else {
+		cache_pos = size;
 	}
+	index = cache_pos >> PAGE_SHIFT;
 	spin_unlock(&fi->rdc.lock);
 
 	if (offset) {
@@ -87,7 +89,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	}
 	memcpy(addr + offset, dirent, reclen);
 	kunmap_local(addr);
-	fi->rdc.size = (index << PAGE_SHIFT) + offset + reclen;
+	fi->rdc.size = cache_pos + reclen;
 	fi->rdc.pos = dirent->off;
 unlock:
 	spin_unlock(&fi->rdc.lock);
-- 
2.53.0

