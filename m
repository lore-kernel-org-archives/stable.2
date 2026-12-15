Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350565;
	b=nPq3LkcKFxtYnouVxYwqvcjF9zafT+Epkdz/J8dBFTr882o0o9Hh3pQDYr7olGhJTjys
	 Vvj8yu+z/WFnTPuf5ct4vqZKnstm3D9+cso2YR651XbKFCvbv8JIK8aq92FcoBnEy/TU8
	 YkjISS30+zpLYc/l1z+5BfSm9m4EICZyZINDMl6Uihv4M7Q1bpmwuwLgS83dUKDZD7bXl
	 tNF6liQTN9gowvFIXFvc7juPb4XlZGfBkI4bpxPD8zQFMedsmzAZAyDsk9+yE8vQqHRqg
	 woNx7Fo5Blsh9K5kFASUtdQgBCZtnMSHdofchh1vvB2wqOul2W+b9mcDqqjU5fG7ouQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350565;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qXjuHNaQU0h+cOtv0Eo+i/a1TuY+VNAFsOtHY91O/qo=;
	b=rMRmBTEA5BIcQQtInLrG9JdW5qCfX6MrNDDHB61CCWvX1NOwvadhO8sJO2u41fLiX8zb
	 +5ySL/ki9jVXcw+myxuBIFqfmiJ4E/L20Z//oDyyvI1iHf5dIt0YkcT0Yde7hOLiaa+9j
	 Ju4yVdS8BJe8AEUt4XM2Q7/nNb+jb5S2+WTvCloujVScbPGpQ0/J0XkmMbY2z8+UK335E
	 SVFX5Ha6f+WhhUyc0/O/8NUBbyYwMTpORUM1+wIzicaywRquU9U9EQiCzLsF+pIC6Vfq3
	 VvR9NtkSiOltf0/Uqgj/bKUeAKFbnVPKcFHmV1e+CSuvFRBuOole3sypS5bfrDrRp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E0mfz9l5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81337606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E0mfz9l5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5BD91F01565;
	Tue, 15 Dec 2026 16:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350565;
	bh=qXjuHNaQU0h+cOtv0Eo+i/a1TuY+VNAFsOtHY91O/qo=;
	h=Subject:To:Cc:From:Date;
	b=E0mfz9l5D/zcHzSM93LRiKHfMwqeCch62wmZSaNARUfejIBym5a1f5hWXAne8Vt5t
	 IxRg6Y0t7nngaBnrf+yB21AAMrhNIhT+a/GQX59xW/81Q/cKQKUL0TuWarsRi+ojtv
	 6elU59IpTW7em6I+EZ3mAk81irsIHHhXjoBpkuRw=
Subject: FAILED: patch "[PATCH] fuse: fix readdir cache size overflow on 32-bit" failed to apply to 6.6-stable tree
To: mszeredi@redhat.com,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:49:46 +0100
Message-ID: <2026121546-narrow-oil-c7b0@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 0c3202996b79d2c9fa55e95cc821cee1b37df3df
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121546-narrow-oil-c7b0@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

