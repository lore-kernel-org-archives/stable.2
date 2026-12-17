Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=hyhCGJ6/L/vuPVQJ4kNqC23A/MXJyQ142Mo0cyh4SQqgT9+4Z0NxqAsUY6izTRMh08lA
	 MUaBLbljLA8EDemQZmczlAg8PiPyYyf1IhOo3SyHegWUG6zfEO5+7KvdBnd/LaX1GXUnW
	 EmiespcAdTimJEEkyQxjpaRyIrRbYEEalE+bg2tGlie+TJ1tj8j1FihGBNLS/C9YAPLPD
	 CO4UOW9cDwt+e+3jzrpiv5tdDilG4ib3BIrvSYjUOrVToa0kRJi4vgmd2Tb3H1WoufALA
	 6mZo0kzzGXWy5sZij47rV06GLPl+30670IZwwKrHqEk+xbYjmM902qT2wBbXREIrOBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4VT6zAXSJYQy2lkWjhOHT2Vf2mzlqIyAhkeV2EBZ1h0=;
	b=bxf6e6d/7fQpolkd2YU96SGVftsmXa4MdyoXR3Z8gjUrWd/cefq3ciAdStd46EzYC1aX
	 ryP+Xx5ipZPalu61POtyaODcfKmmA3PQMHd7BA7WUWF29uSdhxHcnoW2zGCRwx4JGo0fT
	 kjsNuUAVyYi0YDNNSkE6aZMRuNSdJE+9+Y1gsSF/soKsFBQALCgXlMjZ3mTgTfkJKX3eA
	 tkxCbzxYMX5YPVRAa8CMQu7Yu5hnJYTAJyeYw6+Xd60J8qmoLBoOMoDcmpXcDivLhOTFv
	 QYUnj0CfjBR+teRGV2qG4R40j/aD3CBuRvU5wRNX+If9HUZz8og/C1UdDCv2AxL7zmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+HEkRLS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923E6606A682
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+HEkRLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD9A51F0283F;
	Thu, 17 Dec 2026 16:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523452;
	bh=4VT6zAXSJYQy2lkWjhOHT2Vf2mzlqIyAhkeV2EBZ1h0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y+HEkRLSxlzXlbt8PxNrT3j5N6I1shaITb+mP6nvsxu1arwknepRYwtAqbGnjajd1
	 QzvZ2Zb1f7FutDaIbdloGgtlY7QbHAWNwUExdwKpIs+MC2xl3jgtJeBkDCuYAJ7OwK
	 vH0rxOCOS7K5YbwRcxji9oJ5l83e3kftSVooixAHSApYKqFZRNeBrYddbZZl1EGXJu
	 RULcMqUuJ2TGaYi5zmFawcMBxuCC4bD3z6omwctzvgCyYr6gEa1X1eKhgpyqzkjth6
	 86eGlxSChrz0jg9yV66fgjxEYGNbUrOq3QeYt5xiq1uwecjy8kcyDV8mHNFoX25cLG
	 pUOvnfVFnYcog==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] virtiofs: fix DAX range leak on unmount
Date: Thu, 17 Dec 2026 11:04:10 -0500
Message-ID: <20261217160342.3269825-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121651-stays-outlet-1272@gregkh>
References: <2026121651-stays-outlet-1272@gregkh>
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
index 08a47565cdad7..029d9e831eee5 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -155,11 +155,16 @@ static void fuse_evict_inode(struct inode *inode)
 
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

