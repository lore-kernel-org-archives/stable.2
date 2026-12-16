Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388591;
	b=o+A/mH6BguRKfzRKPHFYoI6hYYg5ZA0zX4cK1S0S+j1a1ql9iwTIKwuSDQHrPttyzWo3
	 +VAaRdyhT0a+MLNnnBLXW4Vk7Hf+0JVbSqJgBqJpXUBNGzFot8Ri+Tp57gic7cKnvRGha
	 nWdx6PosQ+i0imgPwZPe/oJoFCJWgjQ0kraaWjQJy+FDi91JWteH5v65yeiiBnmcUUE/r
	 6DPYgN2/GLIO8ETBUdc5l5WOkuyhQjDjOuokFHQ6kuxvn1zGDxapR8dpq02j2zqORanzI
	 sdtKikOoFXjM2n/i7Plq4oCse77ZdeIN5inZHtTw9wewvDFhbf5ZpeBzS248Ne6ErJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S71Ytt9kmfjaS0c4TkJ0aJ8vgowo1qVd7Jh87Q+8Ij4=;
	b=JB2ITyQDjmmSrJxn03QzbD5oXmu+ZHXy19YEbhQ28TmZZlCJsjf9DQN+0dk+XakhxphY
	 iQUMT1JJtP3WWalln/dAG1Gim4P8F0XICAo2SVe1eCgbW3hiNpR74KBllc/g5yCBxIHUK
	 mZRAO9/87Dwn8bWMtu2Ghn+MAxMg32DQqwYa2Pqfzb0sywdBDYxpT614LiOuZkVZx2Qyx
	 ZXNL3iL9/M6iOuT4dAYZ/B5bRyW1hT5uwHRFtfTzAaAJ8oZ6XoDiN8GDjBzxktlGFp6mW
	 VOi2kInQUF7/U7hTsHHDy5+HhzXKMfrdRHh//uTlpxRrMBMa22ynzSM8x+3rwhPLzjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRic4sg2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E68606A68C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRic4sg2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97841F00936;
	Wed, 16 Dec 2026 02:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388591;
	bh=S71Ytt9kmfjaS0c4TkJ0aJ8vgowo1qVd7Jh87Q+8Ij4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PRic4sg2gvZ19emVHoyffVQCquBVHXgHG9HJ54rDc8C630qOhQl+DIXm0uZRnsO98
	 zngdDbRjVfvBeS1vS6lzAwVEoVizEJKoNFyc7k11zmGegHcH6wonEkyF0sZ/MaflGr
	 XIeyNhoVlklF9Jvqm2BT/HXkCfF9gYoAmmA0jbXqF3RcmO14vcigQrOfKCMukvPqIY
	 MJYdJgAsEHKLW2KhoaD2P4PuhSvOPAx+Muzq1eqSM18hvsU98QZsKMhzWEBfR5MxkJ
	 2vrLx0ewDicq2uF5wxTFkzpN7ZP49zFORqhAWCC8exHvnCVsJwkr/yr4AMLP2oAoFw
	 xDoOn9VtQN3sg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/3] fuse: fix readdir cache size overflow on 32-bit
Date: Tue, 15 Dec 2026 21:36:27 -0500
Message-ID: <20261216023620.1599904-3-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/readdir.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index c29ce914866f9..f71a5ef3331b2 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -36,7 +36,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	size_t reclen = FUSE_DIRENT_SIZE(dirent);
 	pgoff_t index;
 	struct folio *folio;
-	loff_t size;
+	loff_t size, cache_pos;
 	u64 version;
 	unsigned int offset;
 	size_t folio_offset;
@@ -57,12 +57,14 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	version = fi->rdc.version;
 	size = fi->rdc.size;
 	offset = offset_in_page(size);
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
 
 	if (offset)
@@ -78,7 +80,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	    WARN_ON(fi->rdc.pos != pos))
 		goto unlock;
 
-	folio_offset = offset_in_folio(folio, (index << PAGE_SHIFT) + offset);
+	folio_offset = offset_in_folio(folio, cache_pos);
 	if (!offset) {
 		folio_fill_tail(folio, folio_offset, (const char *)dirent,
 				reclen);
@@ -87,7 +89,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 		memcpy_to_folio(folio, folio_offset, (const char *)dirent,
 				reclen);
 	}
-	fi->rdc.size = (index << PAGE_SHIFT) + offset + reclen;
+	fi->rdc.size = cache_pos + reclen;
 	fi->rdc.pos = dirent->off;
 unlock:
 	spin_unlock(&fi->rdc.lock);
-- 
2.53.0

