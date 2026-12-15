Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350560;
	b=koW3zIpIfvji2F0f9ASW50L71xpLmbShWnel3aYRQp+dmjb43MngLBCsyqJO3gW5wA8I
	 9FkB6Rb5W7UJevLBZX+qd3y4IHs5/op5UIZAdhfYe3ugapymw5U1C2jmJZRGh7Cb0kux+
	 1xuual6OhGL/K65rUsoAAE9LuwBOKM2Mlqb/Xl9TvDesh7PMaKrH3U86pdBaR/YxR/TLc
	 Wt2MosMgEjUE5FBjZKQu3t/1Ln/bfYU8mTTbuVZhDoL9aDp0GTFAi1718brj/ffIyf6Am
	 58RZCh/K1uwImU3uPhe4XZ0eAtGjpdp+ZD7jwJBCWMn1YJO8DFvWnX2ob8QTPA3E+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350560;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QO37oPcRdkIJyB1QkBBSFu1yp5k99ZHa9nx7xKtCTgQ=;
	b=C+U/ji2Nk8x8ZqVGzUGajlWehzN/q6UUHp5sh3IK3za4OKby3kkDTUcTwkaW03XZZBgL
	 mdA/T1kPdQnraB7WoaL8ZwbdNNVrE/6d7rrXo9SWS3gQT3VBSfvAXVFiVztG+YXmLKr7t
	 a+64/B0snBHujhPhzI762oUzZ3w9joS/PPCWMSilD9TikAz6zAB80+mQT6RLOfpVdMSdo
	 SDFC4cvE7SGlmhRZgTJT7yXl1gL1TwXb66rUMfwhKY4Kja3XXvlbNTRET2jONKQ2kSxRq
	 GS5dzOsDkBWO1PMvWzrlIVJPqfQ3tvX8jFv4j2Ng+xWwB+F8iiQ0UMurNByAs7dkpGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGG5VFGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C57A606A338
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGG5VFGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8601F00936;
	Tue, 15 Dec 2026 16:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350559;
	bh=QO37oPcRdkIJyB1QkBBSFu1yp5k99ZHa9nx7xKtCTgQ=;
	h=Subject:To:Cc:From:Date;
	b=OGG5VFGiwsf44GO1ChmiD6hg/UaSMtuWyplYFGO2SIaFBrLlg1fHIM9GUh3oM8PeW
	 JVroRlC+kQ9GNDA9jlhhsVDQSAxPs1P/us3p0bqUPz8O548l4TKCNnqQyPOpeoK/ex
	 a3SNGIIoBm2CG3nVoN0d5o7x+gY/MIAVn4vUJ0BQ=
Subject: FAILED: patch "[PATCH] fuse: fix readdir cache size overflow on 32-bit" failed to apply to 7.3-stable tree
To: mszeredi@redhat.com,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:49:45 +0100
Message-ID: <2026121545-citizen-flogging-96f3@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 0c3202996b79d2c9fa55e95cc821cee1b37df3df
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121545-citizen-flogging-96f3@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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

