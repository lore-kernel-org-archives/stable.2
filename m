Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420556;
	b=T33hPF28NT5/PbUIQrzmIFjQUF3RYhkvSYRzWcvHK2js2Yx1oNwlIv/u8NbklqcSOYQL
	 k8416HEupkRmy2IKhVF97eZmwXgxBMIp7kR/FkhzDHjQkGOcCTQrSVTSVuOQngpeZQb1+
	 OmrkWSW9n/pp1Tmr67k1Uw1OQBov1F1EMhvZAoCfRN6XCdQZUanZULpUwU8RaYon/PM/T
	 lHQUivW+PNBwurxjgL9JgMKdqddEuNI9b8Qjy2uFBrBNbTjACqVFoo18TejJok3ZOkNi8
	 hXL6D/Yerv+4UE9meEylskH3SqpLoCxoa+rMr1pZ3ppTCVWArlRLEDGh1GkMP5Y9v4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420556;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DPoepRva601n5a1ob9c1qQJt/lzK4miyeIlhLgYfRFk=;
	b=TQS6JHPMIBxQuypTSUz14gGVm12ES4Xk9SSzHbbOqO1RSxhPi7Pf0l4O8jnjohxHMqCP
	 j3B3IEmZ3T1EsyZ7OGduH+j0bJO38OI3O3X2mAyao2kI3x7EGQYUGekgBG1WWo1EqH8f5
	 4B/F4PFJ5n9Clf4leWlbHeiJOUKXpW3AgICM+B9L74kPwMcAZ63oBMHB0Us7C89BeOFPR
	 d1EH6Bi8+8WNP0qv5VfIS8xbla3V50lQGqI/M38SEdyXTKFx/J5BgZMGrwhSG2Er20LHk
	 1If0rbDk3kdu47b76rbmfvSanl13AJ4qlRWf1btFkYgWLEQeZcqjVS3U3gmUR+f8lmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wn1IMmH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064E6606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wn1IMmH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F3C1F00936;
	Wed, 16 Dec 2026 11:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420555;
	bh=DPoepRva601n5a1ob9c1qQJt/lzK4miyeIlhLgYfRFk=;
	h=Subject:To:Cc:From:Date;
	b=Wn1IMmH+n8xXl6m+nYKONmR3IeczdhlFqeZugMUZ4y1T2yEFy3/eZwez3M7fK5GaA
	 pwdDgDk0BSW2j74Jm8E9DWBYMtAx2Sa3Qq3et2irKTI4yDBQr1s8piY0kH6wRwOmRU
	 05omkaQfXjWasVjmcS+cdPLVKp5aiqNVkxlkBOwM=
Subject: FAILED: patch "[PATCH] virtiofs: fix DAX range leak on unmount" failed to apply to 7.3-stable tree
To: mszeredi@redhat.com,gmaglione@redhat.com,liwang@kylinos.cn,sashiko-bot@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:46:49 +0100
Message-ID: <2026121649-onyx-negligee-0ab9@gregkh>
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
git cherry-pick -x af26326fe13156b7352d6fb31300322703f7d276
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121649-onyx-negligee-0ab9@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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

