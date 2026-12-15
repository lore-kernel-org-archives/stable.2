Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350571;
	b=kLBXjfuxlJXjqpUzij/XESOy/naEgmVI9Qm4awOdJc5Id1hX+EUg8UkZNnJy4YsbAJ9j
	 95BFLJoSYepVEHVlDlpSoQQPCC502tEfdPT1s/f0uWDJU7QbQf3iP8WL4Lu1Rlxsrht5D
	 bUKarbO/jS2eK1JyxMy/3UNc/Ay2OKRfIh+1xudR1bT2fxKZuESRYqis/j7WsvqsDZ/+c
	 AMqFLKJNE1Gy8sP6XjSd4obrqqkNzV2hwF2p8pqAkt37EQ6PXyAN3a49Ov9rlditocPRk
	 RrxUv/t577wL5NWu0G82WKYOzcolDfCWl4BCsmXtHqM+Rhg27x3/pYLkQ2PR9BePBzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350571;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3+gH0R9wQH0wd9qZT4r0sHFTJiqU2K0jZB8oaT0GQPg=;
	b=JWciaSAB7jc4HCmJCbHVnPFT5OmAa4x195c/kypbulgKS/n8A+Nl0xT9YmBlhst1jlRb
	 wr5ToERdIJNPIY8YOqNA22a18o7h86AWD6KfZNw1XqIXGuMbvRJt+bPXvyzgEWvASOdKR
	 KItSuaq4qooAtuCjJBoThRvXXlKPYzjz9HrTeWk/p/9w3r5aaroEQZ070w7h+1Hf6o4tE
	 WHg16WdUjFhGaq+KI12CPOqj4A0G6/ANMtmMrAOVF9O8Z/jYoaOZgP6dFpH+7ZYsqpNSL
	 Y1Sk5ji82yQ819YdYG91W5hnZyHjIBS9ZyAyRcw8GwKC8oyl7piXUGejbl1nnwe44bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c1RkvOU2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2039E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c1RkvOU2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EEB81F00936;
	Tue, 15 Dec 2026 16:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350571;
	bh=3+gH0R9wQH0wd9qZT4r0sHFTJiqU2K0jZB8oaT0GQPg=;
	h=Subject:To:Cc:From:Date;
	b=c1RkvOU27GHNTBpGijrcKi8asW480dRA812nHsGe0d/8cAVAjX50m622l0z8pSjgB
	 kSAzx5DMLlaeXLAhwp/B+LzBfl9EYud07c+vCVjGYtWrNC3H/oe14WADcykqEifu1G
	 XcMpgyAXqEIA0T/vkLQanBB+3lN7jYwrjsyR+1ug=
Subject: FAILED: patch "[PATCH] fuse: fix readdir cache size overflow on 32-bit" failed to apply to 6.1-stable tree
To: mszeredi@redhat.com,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:49:47 +0100
Message-ID: <2026121547-guidable-prodigal-0859@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 0c3202996b79d2c9fa55e95cc821cee1b37df3df
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121547-guidable-prodigal-0859@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0c3202996b79d2c9fa55e95cc821cee1b37df3df Mon Sep 17 00:00:00 2001
From: Miklos Szeredi <mszeredi@redhat.com>
Date: Tue, 24 Nov 2026 15:21:50 +0100
Subject: [PATCH] fuse: fix readdir cache size overflow on 32-bit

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

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index c1e2a8fd834e..750e88fbfb4e 100644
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

