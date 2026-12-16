Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388355;
	b=jylFG2PFCoF28MzrVXP9h1yq58BZvckb5RVtvXVJbi14pAtSOCQCjtC+UZOq5gqrxIQ3
	 Xf7wY20j0kjnigEA3p5iWFTrzCgUXB5PoAQbfXXYLqv1MJyTnmzxEk+ol5frssxIPfShI
	 MG3GyOxrwBqYEjNonxJ4REhvcstQhOkQlNeHPO0NBQJGOtbo0aL7BenUR7bpldnkbvXRj
	 HhxUV+IB4naGjXWTRfPkiK6w32naK1GOEKH7h/i8XoVJ36jDQz3JyuMxIQrWgc6lBeSHf
	 NzVV2kGuSRESZJy+ZdPzrpknwmc0OqkIAk2r16MuIxQNcY4BcjFx8wAXGGIdnMriXAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0S1dFcmW0z/FVBkgtUhrLj2g97nIiEjHHDjok+8s+Bc=;
	b=k+J+engAbnCfNkovtjf1cdlLcn8eNvmC22Dz4JKAihhEkbgCfSu7EcJmVzR626baiPEo
	 sGqOD4PXN+ma94tDO1SR4lyYaUf9zF2UQD2cyGNTNmP2w3uuyJ9CW2qspE4hUnd0oSOK2
	 CEkuSBKSs9bzHgWD/GxEwLfz7Ir1J6vFsY8avv0EfIlfBwv0edSKW4Smtsd2ZlAZKsx6G
	 TIhe+a6kD4UrY/C7iaN9nLwXMPZzPE+rieaL1OBzW710y2ETYgqs316khwOEDnFgmCtER
	 Cv0W47uio0K3TgcDOF5pvyQO2y8V4j+6UleqplUhT9M4DUnW5Uh6DpULBsLsXVdkeyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuWpdNN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91215606A685
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuWpdNN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECF6D1F00936;
	Wed, 16 Dec 2026 02:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388355;
	bh=0S1dFcmW0z/FVBkgtUhrLj2g97nIiEjHHDjok+8s+Bc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EuWpdNN+EggzOaoWM3bnk23TJQg0JmUIxBDk6rj1d6NfZ8pxXqroCzki+jV2CqAc0
	 wp6hVhyjS0wuH0okVs9M3iwNIIZhEPPmXxWlP1VnTuzguU7VO0Be4FnPeBpEgOFRNz
	 HxXygz/wywKgJWMDrOaqnqVfWphvTklD7KbbDNwI1qcJ/jkDnQNaICVJ+ymfKRGVUo
	 CyA7fguo8XOMezYHLnFQdYoGoipkLeEisr1sL5etk/dYgNDsjXmnt4hVfUGD+ZOUqP
	 oYg6zbimC28vRTLK0XmNG/g7YxI5L/nBjnS7xGrnxI7Q2DjANUzejmyshPEjO149KM
	 JCH2UWYds49aw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/3] fuse: fix readdir cache size overflow on 32-bit
Date: Tue, 15 Dec 2026 21:32:32 -0500
Message-ID: <20261216023219.1563453-3-sashal@kernel.org>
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
index bf456378d11bc..0068ec05df2d1 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -37,7 +37,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	size_t reclen = FUSE_DIRENT_SIZE(dirent);
 	pgoff_t index;
 	struct folio *folio;
-	loff_t size;
+	loff_t size, cache_pos;
 	u64 version;
 	unsigned int offset;
 	size_t folio_offset;
@@ -58,12 +58,14 @@ static void fuse_add_dirent_to_cache(struct file *file,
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
@@ -79,7 +81,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	    WARN_ON(fi->rdc.pos != pos))
 		goto unlock;
 
-	folio_offset = offset_in_folio(folio, (index << PAGE_SHIFT) + offset);
+	folio_offset = offset_in_folio(folio, cache_pos);
 	if (!offset) {
 		folio_fill_tail(folio, folio_offset, (const char *)dirent,
 				reclen);
@@ -88,7 +90,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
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

