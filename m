Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420564;
	b=gmTydBstGpwkdIzs8WEcRejQ7jQmgO/jeY7dPQjoi040yW4LFTAFgVDucQRBmFiWphNa
	 pFew6IEeQayqce4fjA5wKmUXt3Uz/Rl52scaIPFct02n55P0m1Jwd31G6+yENljgYeqUi
	 SbvzN9DI688wngyNPGEixgFmm+1GIKxu70VuXZujjdgYdyi+A4pCTdX6TJamoS9Ix4Rz9
	 5tQi+of5Om562fIzUPURQA/EANzOIGy9HLiGTvSdhLE+EOUzwMt2Gp0h9Lk/ug8rQJUoy
	 jMEkY6HsAIHzE2rB9ZBbM/gN7Aaye8ma5zeZftIZ2GOCs+Af32hFN5HnnidNQ5Oj2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420564;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BN0aSdzSJd04FsfdwWbb6cBydw30l9EoeFI0qnZFgSM=;
	b=W8KM3ZwRcHKL7EHpgKITG/XGqmroUlcRRD03yViq7ssHQxdYSMCFCU6BWnFQCbLm0V/l
	 8/2urgNIJTkDgyCbkwBjuFiXIaNhhnWXxJ2tGDWaaDd2cxr5tGLFfguwPt9JYvnyO9w2R
	 Al+34iEqLlkfxTKgVxiJZfQ4EHHoE6R49ufEX7ep3odBmbEYYQYwBTxtRK398LxmM61rC
	 N5p5tH8h+5Nxb36UFa5HDrjMUoE4JgoCQsUOPXJFW7GmdJvcuotI7L3XyJXEnDqoNz9k5
	 S6K/4IAV7kt2KLX8Ur29Xzwd74SfRYfIZZXVOB5LRKHiMJxBxmtUCz6gMzdNv22AMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xlWQd4GB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAD0606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xlWQd4GB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB24A1F00936;
	Wed, 16 Dec 2026 11:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420564;
	bh=BN0aSdzSJd04FsfdwWbb6cBydw30l9EoeFI0qnZFgSM=;
	h=Subject:To:Cc:From:Date;
	b=xlWQd4GBPKmB0MR/geNGZYVFjsahfBnmZhzAKs4kHe9VDUhuzokHSIMO1aCpf5bgr
	 20JErlozkANR1YAn3AACrci9pukrPqei+PXHom2l4fo2+03NV2lzpcq2qzAPH9u/4I
	 lXuN5a09Q7qzSMNWgm+NIr5X9mIo8KX1B2hsfQbw=
Subject: FAILED: patch "[PATCH] virtiofs: fix DAX range leak on unmount" failed to apply to 6.12-stable tree
To: mszeredi@redhat.com,gmaglione@redhat.com,liwang@kylinos.cn,sashiko-bot@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:46:51 +0100
Message-ID: <2026121651-stays-outlet-1272@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x af26326fe13156b7352d6fb31300322703f7d276
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121651-stays-outlet-1272@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

