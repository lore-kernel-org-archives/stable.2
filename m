Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523041;
	b=DdTiR/0OihqsYw2dsN6F0eEWcRfDqxftJVvP3Qk+cSiiiBP6lkz77qbRi8rQ3Hsw8lYT
	 tbC3Re7t6bRtfjlHfwudjYd6AgZAX0hefDBTnK8HibzHZ0zatQmkGtbRnCCINyAtS0kTF
	 JiIYUiYdXVNXmghQKcE+QnT7GL3+AMbLg+WJ82uqmxwyBaCg42Y9pmkxS1dTACB9eNPQ0
	 CQ0/qayG7lrRoEIDBgktVgEHNMMIMqgFHeT4uhLMpuPRmAwQtuXaDHjEdQqubyOQtm4G1
	 l/9BMSSSO6PsJ1BcSAYFX/7BVAe3G9NBfd1DJVauhd3dv6D0VH3GOWH219XUB+eHv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0G0iQqYd4jla1WCC3V7V5iUPizaFTMOQnijEBYauIEg=;
	b=VoZnWS1QUk/yGU77vH2cx82APqqnC068VK2DHQhXtKTjjvwsZ5XR/SUB5JGsMtBtl1wH
	 bXip+jBlKN/vUrNqgbP+v3hbtm62lrNV7pIGDo7suEK2AYaZREVgQnMPivATYhviS1Sch
	 pjg6gNd8r8mE0k4u/bHon4/AAluhZInw35EFZkzi7GTR/TbQvrQ6LP3pZI46QhHhdmXiy
	 T/7Y4DTuC8HorYKpAzPWPbSteOn38FfCm4CcxMercFPGkdZHq8cfbmpRyuJioNDT+CuNF
	 5fXnztcGrVh+3j8zA5zVYqcR/sJ4QDn7RaSZ7szaoys1rvn3nam/h59d3WeE02oR1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYNpOqIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9FC606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYNpOqIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF481F000DB;
	Thu, 17 Dec 2026 15:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523040;
	bh=0G0iQqYd4jla1WCC3V7V5iUPizaFTMOQnijEBYauIEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mYNpOqIt+CQ5zLZarzlfrYtEvwSn38jpi8tp2yFYC9rTGlWYNtPH8+C+8+VPM8WoQ
	 A4F5wEkitjz1pydLO62Anhl958DcYEhLgiB3pYyGVqOCz68io+Zo/erJ9lFdvfaXrI
	 or9Ee19IraGrc4XKQPgHhGLtgm5ryzfMW671uokg5yWiSRnhWOuEcNK93jPf8mZm27
	 gR2MboSYp8IX2c6H8TdeGGmQPQiclMOpdeBI/N7iuznDvLt7VjENLJjFH4rGkrFWhr
	 Jt4muRsqPXbID5Klxf9YUr1CfRISn7M2n3g8ckxvzV19LmVQPE7GRnE9eS2eHKPW12
	 +a/BA2sSMving==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] virtiofs: fix DAX range leak on unmount
Date: Thu, 17 Dec 2026 10:57:18 -0500
Message-ID: <20261217155705.3224586-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217155705.3224586-1-sashal@kernel.org>
References: <2026121649-onyx-negligee-0ab9@gregkh>
 <20261217155705.3224586-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 3cb5f5a25b964..33f93b2431140 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -153,11 +153,16 @@ static void fuse_evict_inode(struct inode *inode)
 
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
-- 
2.53.0

