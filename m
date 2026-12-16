Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420581;
	b=gE0CdttdpfwO/PSDdBRm+ba0ZCHYcXiMdOXqIiouGwwdkvgnsSvNf1SyuEyCGLYSlFwg
	 T06TuSk8EIhC3Vl9WoW9yC1Gi8xboUM2udMZS97js6dwl+kihEr3GaszwLmzRv/jIwCGa
	 waKoYZ+JgYLkQw1VnhKy3Hms3MgetMOwqWy4AnVDH8inMz0MLHAlFaXdYf7T2n3DzC+XU
	 g+oCPIOS5bnBE1r899eVQv6M3JBH/h91kpQeNLXD/3iwSDkyp0xywapRjmIezn5Hp3fSr
	 ZI76M0zUjN5r+HBuhVk/jd7J4o2Tgt1fEb7SqQBxoncFAWaWc7vuOtoIXpRP9qCwf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420581;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YRwUKu9ZXeIvcVHLAEvVVUhiWKmTI0KSGPbOXA2vVTM=;
	b=FMXaVxMR3BxJ9Ml/6rpymyVNd81uk7gq1Io937Rel2SYAHW7OEu5NHArxwQACfJFyWEP
	 4r5m3oCjKKr601/dwRax8xf13D64cRWGwIoP0GeeSSI6QmmoyX7c7dPg9etzhG6sDGKk7
	 EugDRKiendpW/Ek2qgj1BmtNXBEIWAzDXc1EmiuJI7unOIPTLN/lXkbPS6g1nbmdQ5lE0
	 9r/St4+bxGRt5NQ9ufPn8kKqQNrQw8bdaeZBDbC85wTFNAVUd4+6FNlJH7CA6uApq3KTy
	 Npdz/wuM6XfFbHtNEPftxwc7dAQ2xYmVrfZoT+J4ygCuTrT13H/1d9XWt72caGNCShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R4zS1tzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C44606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R4zS1tzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552801F00936;
	Wed, 16 Dec 2026 11:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420580;
	bh=YRwUKu9ZXeIvcVHLAEvVVUhiWKmTI0KSGPbOXA2vVTM=;
	h=Subject:To:Cc:From:Date;
	b=R4zS1tzsXDp1tTKWJcQy0AJMDx/iiWFqsjySMG29iPsISIwgKihcymnJ5KIUVRmQV
	 G1jkQ2s+IHEbO3JI8Zaw9sySnvgQ3c0Y2FEaG759yvLsTRxTtmoYyAE/BCwu8mOkmW
	 eNUoyNT54OJ8pq6XdZG1dVsE0C3aWQMdB9xpLmsI=
Subject: FAILED: patch "[PATCH] virtiofs: fix forget leak on submount unmount" failed to apply to 6.6-stable tree
To: mszeredi@redhat.com,gmaglione@redhat.com,liwang@kylinos.cn,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:47:00 +0100
Message-ID: <2026121659-ploy-profane-5947@gregkh>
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
git cherry-pick -x 19b83abcff62ebe2e32d8c1ff512ceabf7fafbe7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121659-ploy-profane-5947@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 19b83abcff62ebe2e32d8c1ff512ceabf7fafbe7 Mon Sep 17 00:00:00 2001
From: Miklos Szeredi <mszeredi@redhat.com>
Date: Wed, 25 Nov 2026 16:22:32 +0100
Subject: [PATCH] virtiofs: fix forget leak on submount unmount

generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
so fuse_evict_inode() skipped both the FUSE_FORGET for fi->nlookup and
fuse_cleanup_submount_lookup() for every remaining inode.

For a full unmount that is mostly fine: FUSE_DESTROY has already told the
server to drop everything.  But a submount unmount takes the same path
with the connection still alive: fuse_mount_remove() returns false, so
fuse_conn_destroy() is not called and no FUSE_DESTROY is sent.  The
server then keeps the lookup count of every inode of the submount for the
lifetime of the connection, which can be arbitrarily long if the parent
mount stays around and submounts come and go.

fuse_submount_lookup is worse, because it is freed nowhere else: the
object and its embedded forget are leaked on any unmount, including a
full one, for every inode that has one.

Queue both regardless of SB_ACTIVE.  On a full unmount, and on an aborted
connection, fuse_conn_destroy() has disconnected the input queue before
inodes are evicted, so both fuse_dev_queue_forget() and
virtio_fs_send_forget() just free the link; fc->chan stays valid until
fuse_free_conn(), well after evict_inodes().

A failed mount is different: sb->s_root is NULL, so fuse_sb_destroy()
never calls fuse_conn_destroy() and the input queue stays connected.
Anything queued on it would be leaked, as the forget list is drained
only by fuse_chan_abort().  Nothing is queued there, though: the only
inode such a mount evicts is the root, which has no submount lookup and,
since commit f40abd54ccdf ("fuse: don't take a lookup count on the root
inode"), no lookup count either.  That commit is a prerequisite for this
one.

Fixes: c4d361f66ac9 ("fuse: share lookup state between submount and its parent")
Cc: <stable@vger.kernel.org> # f40abd54ccdf: fuse: don't take a lookup count on the root inode
Cc: <stable@vger.kernel.org>
Reviewed-by: Li Wang <liwang@kylinos.cn>
Reviewed-by: German Maglione <gmaglione@redhat.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 7849cbbdcab6..a69d6a7701ac 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -141,6 +141,7 @@ static void fuse_cleanup_submount_lookup(struct fuse_conn *fc,
 static void fuse_evict_inode(struct inode *inode)
 {
 	struct fuse_inode *fi = get_fuse_inode(inode);
+	struct fuse_conn *fc = get_fuse_conn(inode);
 
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
@@ -157,19 +158,30 @@ static void fuse_evict_inode(struct inode *inode)
 	 */
 	if (FUSE_IS_VDAX(inode))
 		fuse_vdax_inode_cleanup(inode);
+	/*
+	 * Must be done unconditionally as well: on a submount unmount the
+	 * connection stays alive and no FUSE_DESTROY is sent, so without
+	 * this the server keeps the lookup counts of every inode in the
+	 * submount for the lifetime of the connection.  The
+	 * fuse_submount_lookup object is freed nowhere else, so skipping it
+	 * leaks that too.  On a full unmount or an aborted connection the
+	 * input queue is already disconnected, so fuse_chan_queue_forget()
+	 * just frees the forget.  A failed mount does not disconnect the
+	 * queue, but the only inode it evicts is the root, which carries
+	 * neither a lookup count nor a submount lookup.
+	 */
+	if (fi->nlookup) {
+		fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
+				       fi->nlookup);
+		fi->forget = NULL;
+	}
+
+	if (fi->submount_lookup) {
+		fuse_cleanup_submount_lookup(fc, fi->submount_lookup);
+		fi->submount_lookup = NULL;
+	}
+
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
-		struct fuse_conn *fc = get_fuse_conn(inode);
-
-		if (fi->nlookup) {
-			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
-					       fi->nlookup);
-			fi->forget = NULL;
-		}
-
-		if (fi->submount_lookup) {
-			fuse_cleanup_submount_lookup(fc, fi->submount_lookup);
-			fi->submount_lookup = NULL;
-		}
 		/*
 		 * Evict of non-deleted inode may race with outstanding
 		 * LOOKUP/READDIRPLUS requests and result in inconsistency when

