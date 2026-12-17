Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523837;
	b=ut0V838q1zGbkHo0u+WSX6k4OiK8M6r1Mv4P1Tn49ARzjRWnSA9mTYN8fCnODxWNnweb
	 uzi7FKJq9g+k9dgXipSW6Uo+0k0Vf1BYX1Wd836QWbJ+q22VyMM1ev81LGgzjBFqvig+E
	 sd5nVsHihobAEbFqtxf+B1ylOEF8SAGTtJ8bb4QpSLH6rnsToCzOT8O/OLnEOshwAbSgg
	 NjHQXNnR40a+4XcDDo5GXOM+aou1ti8WmyPwBvcHtzBli81iSo2fSse8MrMN4hQ+XSOdf
	 l11iMS6DgK2bteenxhGq/NgN8ZSj1nqvvoRbkNv9zAkC5GHH8tTQTBWscpUCg+sVFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4yqZNEzkE0vHM5y2tCmx6H6IiGV0GR2ls+xdYwHVoRQ=;
	b=loFh7nOaI5vBCgu6C6iwR8slrKIiyYaIDkP5PcRwaLVkHauwCi6885VWndpykq56qw1d
	 XKHjaAw0+19QXuAx5IfZr01KMYVHWW5oLertgN1Ud50FEUb7ur3+76hb73Vu9+I8Xqr7/
	 jdXZ0cA2K9syC1iP13irfP2icJobhFGsPKCI8zRFMETLb28EZfW2Rb5gPGZkDGKS3q6zO
	 3ie8LFRo/im3fxtfx2VZh/fDbo0i6fmarxKc2SvqMPKWK1kuQlgoX3yT9+KdRIoOMvI30
	 0PKxVBY9Eqz141ud+2uf6eaNY4qy7jnwNtdSGRdTPkZlDtNxJY4LcRf6c+iGk6x4XVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMJTD6NV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD163606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMJTD6NV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01D21F1F3D3;
	Thu, 17 Dec 2026 16:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523837;
	bh=4yqZNEzkE0vHM5y2tCmx6H6IiGV0GR2ls+xdYwHVoRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EMJTD6NVGHH5V48H8f9CZz0MKZkyvyAYmeHaXaG2mrpRiGJe1pMwVgXVBNS5ScKvw
	 NggcDsZHHroM/UBIvwe7W1BEU6aUOpIBjvnjMnPC/lb3/ubtFWoW+8XG54XgMuAmEQ
	 QtVCo0kq39pOYV0WUPsZQ4IK/ckxgFcWTQ6t/J7Y0qg/h/ZNl8kF05JAdkrIqLUM1f
	 xnow/0iwThZtJN4XlUzaFvYWJ6go5iYcl3ojb0UV1tM7z95njOCaTJJanzByCaLhwJ
	 N6A3fFznIfmpT/px2tFi8glxdojO6V8WUGBUsN6/R/9K58VJT6fHXsLjqX8IedyjrT
	 pix37jj4FOP5g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] virtiofs: fix DAX range leak on unmount
Date: Thu, 17 Dec 2026 11:10:35 -0500
Message-ID: <20261217161013.3276351-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121652-unrelated-curtly-c9dd@gregkh>
References: <2026121652-unrelated-curtly-c9dd@gregkh>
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
index 269699abdbfc7..f0e953815504d 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -152,11 +152,16 @@ static void fuse_evict_inode(struct inode *inode)
 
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

