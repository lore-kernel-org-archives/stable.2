Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388057;
	b=rBbr4x/XZff227PvvcFR6A+DGfdQorKYh6JHCjhrh7SMS5VFctCcIvKlhgySPua1YyMN
	 iMhMtpxtQ54gGaErzE+uggUs6C7LFc4kanu9mxMlJufmgO6vz5JgpORReKFulLb9bp2O7
	 MyY6lMnXI56ffuobGTpq6KzFECTuZDzQaCPqykJH76Br5cqpUl5OnWZY0sJk9Ubyt1aKO
	 nr7N9NZrZfYGz8fcYN8Xx664EH9L4/oGqA51E41b0YZGcux4DBWD3ltLEAcEtAV074Ha5
	 CUQ7s5ds4BTCRqs5g2xOzLO2+CqU/czaPw5GzIfl4biF7+eaxjrh605VqNf28JGx0hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Bvou6t1FJgHAs7URC2iNI1n6OB9ldTYHWRTGNl/wp+M=;
	b=SChmSdPtTnBrcieX9rYx9eCkECrZu0pSMssQc3ZnoVP//5xsxzNd8zIVkm+t/VhA3jYU
	 twr7wz1AnjOPyeyvfoS4fO5c57ZBJDrABB61xobMqQ0gLMKtlVYb14/kcJOTUxjTIkiFe
	 IQasUtUSfw7+H/8er22WGkFt1WtkTor/RZJUHWj1JLV7llKhDv0oOPlIAaJsiU3242frY
	 iEwOyxlxHKRDyFrK9IloPCsYMJOSMpN8nfgrJAEERafAmRQaoFovvxHwrUHpR3JBuNX8K
	 Te9TjutToYXux0V0jm6d5r9OOEIP1+KgNdxBY1UpOriPetx57wzxZmeIBXMAdJ3b5/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFgjgoyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60BB606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFgjgoyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3A91F01562;
	Wed, 16 Dec 2026 02:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388057;
	bh=Bvou6t1FJgHAs7URC2iNI1n6OB9ldTYHWRTGNl/wp+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bFgjgoyTQ50O+gx7Qlmt0lSEbS27HBqhHxKKkBxTKdDG2Bju5ujXMaF5dnX9aYQzU
	 hLNhFe25fWA3an6UlTzkTT28zrIdrfFK7ZNRhAX/HunCKwSGN9Bbqotb9Ep8uXvZJS
	 fqWFCmTRqeteOC839+BIbxLo0J5UIqERVeknmtoY6iY4WLYvNSeO4F3yw+w2/cMy/N
	 hhUYLJ1m4rQrSs69Woi+CNHHk+K6odp8u8CeOpNnzK4OqVOlw7Pm0tDf9ZeXmxWIgl
	 pbLx34EQxb5xhZAeesNMJhK2ZvLl9/F1wGBAcXln2bnUsVUr18TrermLsOA/kPvlpG
	 Mh0bkvWv6doUA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] fuse: fix readdir cache size overflow on 32-bit
Date: Tue, 15 Dec 2026 21:27:35 -0500
Message-ID: <20261216022727.1557144-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216022727.1557144-1-sashal@kernel.org>
References: <2026121545-citizen-flogging-96f3@gregkh>
 <20261216022727.1557144-1-sashal@kernel.org>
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
index fe9623e5fc97a..5780d62d1e9c5 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -35,7 +35,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	size_t reclen = FUSE_DIRENT_SIZE(dirent);
 	pgoff_t index;
 	struct folio *folio;
-	loff_t size;
+	loff_t size, cache_pos;
 	u64 version;
 	unsigned int offset;
 	size_t folio_offset;
@@ -56,12 +56,14 @@ static void fuse_add_dirent_to_cache(struct file *file,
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
@@ -77,7 +79,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	    WARN_ON(fi->rdc.pos != pos))
 		goto unlock;
 
-	folio_offset = offset_in_folio(folio, (index << PAGE_SHIFT) + offset);
+	folio_offset = offset_in_folio(folio, cache_pos);
 	if (!offset) {
 		folio_fill_tail(folio, folio_offset, (const char *)dirent,
 				reclen);
@@ -86,7 +88,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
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

