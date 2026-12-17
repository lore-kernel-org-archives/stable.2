Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=TxkkMX9pVwfR+Sgakp4o0IHURaxSflB3EdCxaQNzNMhxvZd0RS1cyI7EDZ14exK+8AVT
	 BWa2glmAaIxXq+Y1uqyK7RojYuP4xs2jT8nLxdvlj0RBtil6VdKCR19rPmemm/KFBlQJ8
	 sO5j+WsuTtRc0Y4c57zBI+t3VGyEVXs2h492axLJToGi6zMkLAqTv7fgzrM7jcXEOp/oG
	 3vIdsP5D7IXdO6DP8R4cxgZ7srnjTa1ZXrug/g1tmzhhxqdSwqFYEiu1gMUlK2+DEZ6Ry
	 DzRQ1Hl4+0+nc8Y+LrslbVtR0i+5ReAks6xdG9CpcNaujxYyU1ErBmoxzZcmt7wwZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z/YJdyP8O1zl+aPuJ3cNMfgVC9Gb5uCw3AexFs5ZkZg=;
	b=s77z7md6LnWClrJDTIGmZXhxvTOb6tjm1lhQLH9v0Mrb8SDKTNWCBoDICuG+Eb8tYrcY
	 1IkdFt5OSQgwV6Dn6/ZSgEPkSh+0uWIwGOyP7/jp5kadvPqJa7fY3Gb2W3uR4SHPiLUTc
	 Hd1GPDrV20QR+Uze2vqbKL26pkCWuK7jjr1iAU33/NIuU26wbzrLqP869Edau6tq4dZyJ
	 qW7wk5hBhnoV8uYu0s9azQIkygXKY0ZRk4saZEnR5f1XC66ZF9pPCyOYASM8kF+vkqAY6
	 wZawza35+EXhB3yqDM00tKjnTQMm2qLX4bSmPwqqfeK79ZFrGfseK1ql1u8BKGzwNWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaKxZL4R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A75606A686
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaKxZL4R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595431F00AEA;
	Thu, 17 Dec 2026 16:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523273;
	bh=Z/YJdyP8O1zl+aPuJ3cNMfgVC9Gb5uCw3AexFs5ZkZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IaKxZL4RM9KAu5NwopcpNLTMp06TixuAHwKGalEeWbmu3xMXiPZ2uEKNyUgfgxJLZ
	 lTiJMVtvSsepUREIllfqyqbltftIcpWxPD2oVKPpkb21H1wQlFoQQEqBPyUGpxjbOp
	 x/pWHyTuHuQzNa91hsP9KKSFbtupx4U+uUXUcAIfDtY+x5wTz/VYQtueKgrRCNoML8
	 kcQ5k92udIbHhprie/EVbLMmPkbYihzpDOSjRMJJ8BBircETXsjBY/kPdApPu3wbR7
	 R/jTjoud4ivIlW/I7L0XkXK66wDuBNFZiUSgMBnKWrDjAtgCh4HUXw80bhvH6msPRF
	 8tT4IBA5IuHDA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] virtiofs: fix DAX range leak on unmount
Date: Thu, 17 Dec 2026 11:01:11 -0500
Message-ID: <20261217160052.3255448-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121650-saddling-evident-48ba@gregkh>
References: <2026121650-saddling-evident-48ba@gregkh>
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

[ Upstream commit af26326fe13156b7352d6fb31300322703f7d276 ]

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
[ sashal: Replaced FUSE_IS_VDAX() and fuse_vdax_inode_cleanup() with FUSE_IS_DAX() and fuse_dax_inode_cleanup(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 091a375c32a8d..c25a2e41674f4 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -167,11 +167,16 @@ static void fuse_evict_inode(struct inode *inode)
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
+	/*
+	 * Must be done unconditionally: the DAX ranges owned by this inode
+	 * are freed nowhere else, so skipping this on an inactive
+	 * superblock would leak them.
+	 */
+	if (FUSE_IS_DAX(inode))
+		fuse_dax_inode_cleanup(inode);
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_DAX(inode))
-			fuse_dax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_queue_forget(fc, fi->forget, fi->nodeid,
 					  fi->nlookup);
-- 
2.53.0

