Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388969;
	b=vtdXYsLwHNrvdZART2spkBB2FnoQs/hsKUSIu92fKYQB2z+/WRQlCiV+0PDrXdmAYR6V
	 J5WC37xejaLUZa8G/mPCj2I6toY1RasHgMQ8Fu9yR8pmHe+oCdL7Vk36SxU8G0TylNT2r
	 P0bOb17cCqM2S4SSgRW1HyzsvMJs5YmPGpsxfUPs3Q53dO6thuDkAcxRCnxNdbQ0EsyIs
	 hZ7ibKK1kl5gwHTjw133zqmcyU2IKWx2mqjxm3pDgCkirUhxIGChhXetiipPkec6H3oIM
	 GxrmgtMjQInpX0xkuAX4By/U++J9Q0Oe3m42RAdIwZYgipdwr9dkXamsO1WoSC3WNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lQoCkbrSuAtwgEsnzcQIdXK7rVGSEtHP1zPKW1fPyu0=;
	b=GLYT+gTwJ/KEAQlqcV8PBuf7VuSkT9xJhOvMpzRiE6oESS3XOcJByFeskTC3LZDs90tw
	 kWBdYcJpkBu5AdLxNLyv8PlS/v2icFDgnx4Sk5Pnzt+k98YqVSjJSxmxnzWIfRA+P6aAt
	 /Oo7emse/fENJ8yCIJ3qr5WuRVOwJdBd881Hk7xrRrzCCxuegQgO0jgBT1AFLpGyZAls6
	 FH3qlD4cjPwZUOZ+ctS9nUoZD+m912Z9XikMhJmqkE5wpp25Dc6vDb2G9orKTl6wATVtg
	 yrufATFWwiB64qhCbtsDSzTo5CIjGVGSBp0dgogGW08NwSwJIAb2e8APLhV6TKuLLwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyghWjff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D901606A33B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyghWjff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E281F00936;
	Wed, 16 Dec 2026 02:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388968;
	bh=lQoCkbrSuAtwgEsnzcQIdXK7rVGSEtHP1zPKW1fPyu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fyghWjffimH2DstZVMBY6QO8iLeXkZqXXP++kFpz8xtyToRj7CnA0v9yvLoUq1V48
	 KYIob5w2bEBwk39cUHXiQlYPAu4d8IHAbEINwsEpeokQ3ltpAPA9hq/bNCUiNIEkzY
	 KDHoRayXWZTgymUb5YV8COursoh4ZvyzbbBX9dYXQ7cdoL2e3yTHKsMBbW4ReUzCr/
	 xcmDoQPjxQJzQOAqdcovfuZhF503Lr0Mm0FITAvcDXu1aww3JYqZ0A0dR+S782lgNm
	 zZcRKP/ixsu3dyoWsQFq/JISbNZy+GFI0sWdhWRePMVh6u8w7/78HRbr4ggI8bITUk
	 hRlB1RwNj8NEA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] fuse: fix readdir cache size overflow on 32-bit
Date: Tue, 15 Dec 2026 21:42:47 -0500
Message-ID: <20261216024222.1634063-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121547-guidable-prodigal-0859@gregkh>
References: <2026121547-guidable-prodigal-0859@gregkh>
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
[ sashal: Omitted the offset_in_folio() change because the code uses pages instead of folios. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/readdir.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index 3dc7c6db67f9c..658f445f9ebb6 100644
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

