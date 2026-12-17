Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531576;
	b=FnvoEKOvaSYs0YKOhbVh94jrStz4gqdiVOFcSuiAtDnp7/ioKnP1sZ7yu1TLFiwwVm+s
	 kmLPlzpSzHQExkokr7LAzUWoYYPZ4/eyNbpPJFVAqzQJskHo+uaR1bWJ2/RYw9UeUjIIq
	 gxU/xNjK6eqQOVxnAH04Iwq3E8jfXtLU031QIoMi+TRztNWqqvatDqiBBlT1xKdqyxhxc
	 w7tOhinqPHypKfwTp8VZK1ru5vNrXE7T0Z6UfBkpQPk34MkfSS3qkcEpwoqYzt1MAYb7z
	 vzGah/D69RWhDRINpjb1Nfj15+Huf7F4IbMKffkyq8qG8NDNqNZo893BzjH8wqO2AMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531576;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+lJH9CqOguu/V373qdz0DGl5Z+qdG3oIElkvCGD250I=;
	b=alFpPTGOEPn2B6hICeog7pTQdYr1AfT0wPm2K//XsQU/5g6vIgz12IE4jDh2X09LVt2k
	 LZs/ZWcUZD7c5+hlut9gSRfo+hT3EOhpqcVf6lhnLXVcNBkInC32n1bDj494VuHhL14Ef
	 QdJF/ty0DegtNcKcER70M4vFci+jE0gbizDgJwwk8S/AWFU8QG6yXzt1IfK++as4IN3s9
	 wv4MSEaQc5SCiINuCyeUy6OTiBkw/HPV+8u0yHGSIozvSAQvH++UIc6N8TU731Fj4cdTC
	 wkNIuplgwf6uSWHETAnnIkO2XyCVWXnLglGbQMQAVt7jdZpbfepNgVdyy8eWw2l7F+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5JzPySg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D02C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5JzPySg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E651F00AEA;
	Thu, 17 Dec 2026 18:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531575;
	bh=+lJH9CqOguu/V373qdz0DGl5Z+qdG3oIElkvCGD250I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j5JzPySgzRwEAv597GJhEPE6cwd2Fx1aw7e8UwiqB3oQSb8HemLNcDKofQO0I++aF
	 +CkeBz5glzpXqLD1LhlzbvrGSIY1Woelc5J+SHr3gEr4aAqvBE4jigFzIYzCfGY7J9
	 9c0ZLtzBwlorHaeNp6PbexmzyUrz5bS6XO25QnHoZVhFcJR2nWCJt+Dm4uxS3lqC8e
	 o+4KhoIE2xNoXzB77BmMsj0kLFS1bvTZ5/CymcszfJaB7gxxGyxGtaGkVurRk9iQ7W
	 DlVgqmI6/H4NQkPPyqWz9CM7iY6zI/DymjK5ttIp24Dg/NyaXsopRwOsWjAbN0V8cZ
	 nNw+riZeRmm7g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] virtiofs: fix forget leak on submount unmount
Date: Thu, 17 Dec 2026 13:19:33 -0500
Message-ID: <20261217180150.3273006-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217180150.3273006-1-sashal@kernel.org>
References: <2026121657-giddiness-swivel-baf1@gregkh>
 <20261217180150.3273006-1-sashal@kernel.org>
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

[ Upstream commit 19b83abcff62ebe2e32d8c1ff512ceabf7fafbe7 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/inode.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index ddb98f036b814..59d06d78bb11c 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -144,6 +144,7 @@ static void fuse_cleanup_submount_lookup(struct fuse_conn *fc,
 static void fuse_evict_inode(struct inode *inode)
 {
 	struct fuse_inode *fi = get_fuse_inode(inode);
+	struct fuse_conn *fc = get_fuse_conn(inode);
 
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
@@ -160,19 +161,30 @@ static void fuse_evict_inode(struct inode *inode)
 	 */
 	if (FUSE_IS_VDAX(inode))
 		fuse_vdax_inode_cleanup(inode);
-	if (inode->i_sb->s_flags & SB_ACTIVE) {
-		struct fuse_conn *fc = get_fuse_conn(inode);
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
 
-		if (fi->nlookup) {
-			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
-					       fi->nlookup);
-			fi->forget = NULL;
-		}
+	if (fi->submount_lookup) {
+		fuse_cleanup_submount_lookup(fc, fi->submount_lookup);
+		fi->submount_lookup = NULL;
+	}
 
-		if (fi->submount_lookup) {
-			fuse_cleanup_submount_lookup(fc, fi->submount_lookup);
-			fi->submount_lookup = NULL;
-		}
+	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		/*
 		 * Evict of non-deleted inode may race with outstanding
 		 * LOOKUP/READDIRPLUS requests and result in inconsistency when
-- 
2.53.0

