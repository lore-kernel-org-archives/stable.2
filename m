Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350557;
	b=degS1zsPZDkBTkHBwAm7UfDgRpZU0jufknCjITRgxi4+MYUp+gewA+M+qPYB7T/DCfsj
	 I217t4VKdL4Ce2U7lm3dPcdjyXZdEPzKbl6xAksv5WCbI2RZcTqD6c1hjPPkIo040yZER
	 gZy1OkX71AJ0GhGGcgQSu3Bf4zo5DUYTGjumG/3ErFMcZ1/XwR1OfIhio0xtwFKY8fA1/
	 MGSGdh4hXw87F807zin0ktjffOZSI1zHHbfFo2AZFHvCp1LajLMmFg3KCsmvH0nszH9d/
	 oB6zf+AdF0MGEvvSGP+OOYPLurbOrNXq9oSsU88W0yJ5xD0rLtHmw2+pZbzjuFhUNxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350557;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RMM9dRFsGSfq4D/p5V64FPUj/WcJIXShIm9D3rBjrZ4=;
	b=Hxea3hRgQBlvcgsLL/7WzP/po36fcNyvHg6zwf/BDR+9xsKsmZ0Sm2v5oXH5/ELukUin
	 umn5A9mwXRHhYaZQsi/ohsVCtiKBLgl4lSB/y1Pvoi58YdX+bcEVyk2sQfY+27sowtJgN
	 Q4CJnOOBeAPpRXEOMpqPg7d6GZapPdp94NA7WTUbVEB9jjSCDMur7SKD0LChPJs3G+sen
	 6WaQWKXND7ecL2N0UL4yLVxiSJh/fVNEx82w/ZolWjuFOMCw4m/62RVP2Ifo6efZ1SjpV
	 HqsjK2u8bGwqMkW5yhrtLCS2l+3P5/p+sZUeosFkUalcmvCk0PIQQ54KCDHhHc9Bxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ST0Ty4Fu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32291606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ST0Ty4Fu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88FF81F00936;
	Tue, 15 Dec 2026 16:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350557;
	bh=RMM9dRFsGSfq4D/p5V64FPUj/WcJIXShIm9D3rBjrZ4=;
	h=Subject:To:Cc:From:Date;
	b=ST0Ty4FuZq7rV8HOe1hOQ3KCkQ5yR+lNx3Dxj8IwGD7qih8pPN3SjnQGOgZ3euksF
	 Nl+/5lSQb8AuzRfY9Pg3vWQ2bvkrCKj41gae3zXa6SuQ7v7qPdDgHtF54aDmgIcHEA
	 2JAM8wESNwKqKw1XLrpIgNaVbepwhlxTRbEQh9QQ=
Subject: FAILED: patch "[PATCH] fuse: make readdir requests big enough for the largest dirent" failed to apply to 6.18-stable tree
To: brauner@kernel.org,bernd@bsbernd.com,mszeredi@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:49:34 +0100
Message-ID: <2026121534-fox-designed-2e8b@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 3c8dc614fb628cdc5e1ed142f4ef21d0897981f8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121534-fox-designed-2e8b@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3c8dc614fb628cdc5e1ed142f4ef21d0897981f8 Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 25 Nov 2026 11:26:52 +0100
Subject: [PATCH] fuse: make readdir requests big enough for the largest dirent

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

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index 750e88fbfb4e..c94c58114a81 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -342,17 +342,23 @@ static int parse_dirplusfile(char *buf, size_t nbytes, struct file *file,
 	return 0;
 }
 
-static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize)
+static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize,
+					    size_t minsize)
 {
 	unsigned int i, nr_alloc, nr_pages = DIV_ROUND_UP(*bufsize, PAGE_SIZE);
+	unsigned int nr_min = DIV_ROUND_UP(minsize, PAGE_SIZE);
 	struct page **pages = kzalloc_objs(*pages, nr_pages);
 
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
@@ -373,8 +379,7 @@ static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *
 	return pages;
 
 release_pages:
-	release_pages(pages, nr_pages);
-free_array:
+	release_pages(pages, nr_alloc);
 	kfree(pages);
 	return NULL;
 }
@@ -389,10 +394,13 @@ static int fuse_readdir_uncached(struct file *file, struct dir_context *ctx)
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

