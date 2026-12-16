Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387737;
	b=5LL3l1wU5Cv9+lMi2kYINyuuiz0HyQT26VmUxfQskWJJmGKPGONAmRe4b9+Q461qrKAL
	 qdIlFg95UQgAiK37dvRL0b1ozQ5xSr+A9OHTns0u4HUQgzR9slhdYTtB5Q1dky2jix5oX
	 1mnuS1uGr09vX4QtxflC6PJUT2IPJJrIIoSf1GWsfqWolJqcvft+DaS1Lxgy0UrrHAhDc
	 BAb+hGQz6heMIrn6YqhkvBi2Q/k7+NYNEt27+/bX6a4lcGZ7Ap1Z242XzSAN0pFgwHLXE
	 wdyYYPRJEE6aqXroDrxnx/js05Guov/mdCj/NPHMQqBqwN6VCrpbtUplbkHqhAtwgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uEmwVFENhrtCEBNwp+H9gO0BAcGd3/EG4VoZBntX1PE=;
	b=3haDKFQ4BLKKd5v/WIzZxSdYPCFDMRhjkXhPOUjfc5/u3qk1k4olQArxAfYfbIuauFhb
	 PZYtBUQS5Vt0/3BuMDxNgmqk2MhuZUlzLM8nHHeb+FQVyN8kH7l18b49N53hpSRmeUFNT
	 Vx4mcZthygWwcl/qtEzdMxBKg+M/z/fi08vuBmuzXRi8fB0oi9ac0A7YneNWB6Q7bT/x/
	 EZxbt26QIBjT/wgCbTBL32SyNrLwPPt5/KhhL8cIM1/RTOYCVZab+NcGjab3cSOSiw+vd
	 9fDkuFvKR8pvEJhDB/sT7PzZD7mf+DBrE6kF6MJlW25vgroWUnRz0uXG0l1Apy6+LWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqKXDfZm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E84606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqKXDfZm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E131F00936;
	Wed, 16 Dec 2026 02:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387737;
	bh=uEmwVFENhrtCEBNwp+H9gO0BAcGd3/EG4VoZBntX1PE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gqKXDfZm5LgtaJFJWc3nOKaTz0AH7DAy/c8E0O2Wr+0HbHVupRWxP0Ra0h0QLipws
	 KFQ98vNVPQOpTq+GUYIrgBIrmwej4aqRJwjH/mIbIrzImMd5zMSGGtbigf1BHJESNM
	 mwihAM+ItjGaPXi/qFZBUcf3kevCoKNcw4Hrxrl93yL4Q1gb5+0YMWdt+0NypXq1Ab
	 nhaDk7Z9SPnVB7mHqVMo26nLsxPF0l6k8rYudgV+Wji83pofUiJ8yKLV7Icj/bb+fE
	 HI6/2Y8Mhqrz5QKZjw0YxdnJXWvCNKDW0pKc1vYZBaIAjtzupVviLU8Pn/1DvLaPXj
	 jtgYUHYySQgyA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Bernd Schubert <bernd@bsbernd.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] fuse: make readdir requests big enough for the largest dirent
Date: Tue, 15 Dec 2026 21:22:15 -0500
Message-ID: <20261216022139.1551887-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121534-fox-designed-2e8b@gregkh>
References: <2026121534-fox-designed-2e8b@gregkh>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit 3c8dc614fb628cdc5e1ed142f4ef21d0897981f8 ]

Since commit 27992ef80770 ("fuse: Increase FUSE_NAME_MAX to PATH_MAX")
a dirent can be larger than a page. But the readdir request can still be
a single page, for a small getdents() buffer or when alloc_pages_bulk()
didn't give us more. The server can't fit the dirent and sends an empty
reply which we take as end of directory. So the long name and all
entries after it silently disappear.

Make the request big enough for the largest dirent the server may send.

Fixes: 27992ef80770 ("fuse: Increase FUSE_NAME_MAX to PATH_MAX")
Fixes: 4dd6f6d3085a ("fuse: back uncached readdir buffers with pages")
Cc: stable@vger.kernel.org # v6.15+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Reviewed-by: Bernd Schubert <bernd@bsbernd.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: Retained kcalloc() instead of upstream's kzalloc_objs() in fuse_readdir_alloc_buf(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/readdir.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index 8981bbcf2500a..7c589cb3992ba 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -345,17 +345,23 @@ static int parse_dirplusfile(char *buf, size_t nbytes, struct file *file,
 	return 0;
 }
 
-static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize)
+static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize,
+					    size_t minsize)
 {
 	unsigned int i, nr_alloc, nr_pages = DIV_ROUND_UP(*bufsize, PAGE_SIZE);
+	unsigned int nr_min = DIV_ROUND_UP(minsize, PAGE_SIZE);
 	struct page **pages = kcalloc(nr_pages, sizeof(*pages), GFP_KERNEL);
 
 	if (!pages)
 		return NULL;
 
 	nr_alloc = alloc_pages_bulk(GFP_KERNEL, nr_pages, pages);
-	if (!nr_alloc)
-		goto free_array;
+	/* The bulk allocator may stop early, but the largest entry must fit. */
+	for (; nr_alloc < nr_min; nr_alloc++) {
+		pages[nr_alloc] = alloc_page(GFP_KERNEL);
+		if (!pages[nr_alloc])
+			goto release_pages;
+	}
 
 	if (nr_alloc < nr_pages) {
 		nr_pages = nr_alloc;
@@ -376,8 +382,7 @@ static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *
 	return pages;
 
 release_pages:
-	release_pages(pages, nr_pages);
-free_array:
+	release_pages(pages, nr_alloc);
 	kfree(pages);
 	return NULL;
 }
@@ -392,10 +397,13 @@ static int fuse_readdir_uncached(struct file *file, struct dir_context *ctx)
 	struct fuse_io_args ia = {};
 	struct fuse_args_pages *ap = &ia.ap;
 	void *buf;
-	size_t bufsize = clamp((unsigned int) ctx->count, PAGE_SIZE, fc->max_pages << PAGE_SHIFT);
+	/* Room for the largest entry the server may send, a direntplus. */
+	size_t minsize = max(PAGE_SIZE,
+			     FUSE_DIRENT_ALIGN(FUSE_NAME_OFFSET_DIRENTPLUS + fc->name_max));
+	size_t bufsize = clamp((unsigned int) ctx->count, minsize, fc->max_pages << PAGE_SHIFT);
 	u64 attr_version = 0, evict_ctr = 0;
 	bool locked;
-	struct page **pages = fuse_readdir_alloc_buf(ap, &bufsize);
+	struct page **pages = fuse_readdir_alloc_buf(ap, &bufsize, minsize);
 
 	if (!pages)
 		return -ENOMEM;
-- 
2.53.0

