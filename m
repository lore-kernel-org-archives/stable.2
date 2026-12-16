Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420567;
	b=r8xY5jsC+cn50rPSa+5Z0M1b9i1pUfW2dUEgLehMtZstppKFhwRjUX7Ob+kIpjIIAq/K
	 QOigUR6IssHF8gGrEzlSuNJp2Uhvf62SeKAaIaKm2ovUHmXFSZBsHRxwXRerg+B4GJk+a
	 GB4Kq/Y3wbHMT7ysq+zyYa6VIcmL7CbFYVXKNaVDK3u+tR3Nb2ZaAOu7nf7kkHUJ6Esuz
	 XfakhcTJy9NnMLNW/ReVD0jh+zgi5y/JcHk/6+ULtCBs0J5XqT9u7nrjYKEBHz14sIXhK
	 TfAipkgHGoBzByQ0SOQAiiiWWIBy2pgh+7HxqyinzrK8zhl10zJTBkvg7ZqSgLs+rpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420567;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=alyLRsMOoOMvT/c+vt7zd7X0GAbaiOgQ4dgoV6GoDZE=;
	b=UM61YXr0wl9CI9G2RGyZ+1jSUPRUEg+sdIUUWUtbYAQ5D06Tw6jcTL8p89GTqiFFCih1
	 PxxwGcbn5Eo/gyDi7anhOtwk5gHCO3GH3VXUmNJZi2C8io49z1ha0jqnveGWMOL8jmQkM
	 9Ap7NUGxX9A0zxlpAKCdSZ9nPXZVWwxp8+JwMU+bD2hOh81g9aXjnAy0fy+r7j+xszMwL
	 doHqLKUEiQA5Blc3BtTfUR15lrKb8rUUBMyDpq6UzbD6GehukLH3ZtQ83L0QhHLOs6NS0
	 lABqw/gfVKxZI5ZWhKtGy5QZ6OfaHO1Zgbe0S2E2L3Mth9vFJR+6oh+Qs2j1oUFTGrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YEDm93gL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F08B606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YEDm93gL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 744CA1F00936;
	Wed, 16 Dec 2026 11:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420567;
	bh=alyLRsMOoOMvT/c+vt7zd7X0GAbaiOgQ4dgoV6GoDZE=;
	h=Subject:To:Cc:From:Date;
	b=YEDm93gLao03TxI7RcKyGcfeSM2caj0HODMACjmi2pKH+fEOl4aor9VEYGcFuPCGL
	 UPZC1Ep8/hhoZtampeN+sf+DhxQfsdYAGSQH4zMmMsZgbRdb8ZF9A64QYytzU6XAYG
	 B9aBx3/IP1UVM9SG+4mjMIWjXEE64w3a02yAHm0g=
Subject: FAILED: patch "[PATCH] virtiofs: fix DAX range leak on unmount" failed to apply to 6.1-stable tree
To: mszeredi@redhat.com,gmaglione@redhat.com,liwang@kylinos.cn,sashiko-bot@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:46:52 +0100
Message-ID: <2026121652-unrelated-curtly-c9dd@gregkh>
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
git cherry-pick -x af26326fe13156b7352d6fb31300322703f7d276
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121652-unrelated-curtly-c9dd@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From af26326fe13156b7352d6fb31300322703f7d276 Mon Sep 17 00:00:00 2001
From: Miklos Szeredi <mszeredi@redhat.com>
Date: Tue, 24 Nov 2026 17:03:31 +0100
Subject: [PATCH] virtiofs: fix DAX range leak on unmount

generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
so at unmount time fuse_evict_inode() skipped fuse_vdax_inode_cleanup()
for every remaining inode.  The DAX ranges owned by those inodes stay on
fc->vdax->busy_ranges instead of being returned to the free pool, and
fuse_vdax_conn_free() only frees free_ranges before kfree()ing the
connection, so the busy fuse_dax_mapping objects are leaked.  Nothing
warns about it: fuse_free_inode() kfree()s fi->vdax without checking
that the interval tree is empty.

Call fuse_vdax_inode_cleanup() regardless of SB_ACTIVE.  That is what
virtio_fs_conn_destroy() has always assumed ("Soon evict_inodes() will
be called which will free all memory ranges belonging to all inodes").
Unlike the FORGET in the same block, which is pointless once DESTROY has
been sent, the DAX cleanup is the only thing there that owns memory.

On a full unmount virtio_fs_conn_destroy() has already run by the time
evict_inodes() is called, so the FUSE_REMOVEMAPPING requests sent by
fuse_vdax_inode_cleanup() fail with -ENOTCONN, which
inode_reclaim_dmap_range() ignores.  On a submount unmount the
connection is still alive and those requests are both valid and needed.

Fixes: c2d0ad00d948 ("virtiofs: implement dax read/write operations")
Cc: <stable@vger.kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3b38f8c0-5e4a-4c21-87a6-4f96cc3cf147
Reviewed-by: Li Wang <liwang@kylinos.cn>
Reviewed-by: German Maglione <gmaglione@redhat.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 20fbc99f3590..344fcb55a64b 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -150,11 +150,16 @@ static void fuse_evict_inode(struct inode *inode)
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
+	/*
+	 * Must be done unconditionally: the DAX ranges owned by this inode
+	 * are freed nowhere else, so skipping this on an inactive
+	 * superblock would leak them.
+	 */
+	if (FUSE_IS_VDAX(inode))
+		fuse_vdax_inode_cleanup(inode);
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_VDAX(inode))
-			fuse_vdax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
 					       fi->nlookup);

