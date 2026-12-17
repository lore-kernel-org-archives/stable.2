Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523641;
	b=mYR3GcCcXQhCPXckNeAB7Bgkol6EJn6civhWbx9PkdIi9BBzHnWjTQUEkkLoawAIZfIX
	 B736+FLAGsftKrsIT0KSN9ADEKqFljfInJGpHp8+ei186IBYd0/5TLGubsxOn3vooIHgN
	 mRDctN7miIMA8ga75hRGrUvXiiGDBjJ6jK9blOZizJPAoR12r+4q7kdMuk0ACdlD6cbq0
	 SSUyC6l01x1FiYK2em7lsEl68k8rJiPdaRl3kgtDHcuYuDcNvp3zdt3IzOtK+4PBOOl62
	 mydJgH8Re/4qMRzmFZ9lX8k/NxGd/v+AoOQ29wKUHJGsUYe5vdHs3MtG7tX8LeEMaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d2Ur3rIyhGaLFOJmYHnQ8k9+GqGPZMbivaSzO9yBJew=;
	b=YnFckoEsv8UkVTxAYxa31SoM3Kqgnlf3OX2NSTLGmU6xEpqkoBCUdGAgNY5LAaMdMUX3
	 ERZ2CmOvrKc87lv/oqwPjBEticu9kTFUoLgAdzly7uSHmgGNTi2GiJn1I2AeYQw1LGkD1
	 bhYqB7r1c2ymAj7EBMhywYuf/CYYd2GUWpREWEa/P86yIx2IJven1Gf31/HylcZt8flZW
	 TKClnKooAfGGSOwTK2Eqg5H2MmRgBoZDgO1RhLfUmizM2irmEtAYRBuEYnddzbZCc8dJj
	 4A9yO6I/FaBAJrXB/0jW7l+a/zdJ6Z4M/YWNdOVcGvxTk4fZFWbjHbVgvh6FlDtfc6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGcnEjBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFA4606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGcnEjBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135B61F1F3F3;
	Thu, 17 Dec 2026 16:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523640;
	bh=d2Ur3rIyhGaLFOJmYHnQ8k9+GqGPZMbivaSzO9yBJew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oGcnEjBB0ybPM8nFxW83WlZ24LWrwJ2DxuW7B9VBXYMdrbrqRRCxux+uTpBWr0Q5i
	 7uy1aeRpCzyGmK16apEfG4LsxeN/Sq4ERhZFz+zHBQCwD8rGsYBCRb1jTE471ZpkZ0
	 MtCKUnXzfSzr0qwHUqV0QdXHFPrhESUotmY/yjJCX5j43Q/K5wz0MaxbUOwTZByknN
	 fV5raTTr6DGEmg6o0S0hqHgdBayjUZDN1h3J6M6BP1FSdTEkKYovpI5/5CgZf7g4IL
	 v2Yz8kbY6nBBYCbjl/PkCE9L/Nj13veZQCxbTniHuB/Gx/AkSHEEQVD1u5rPwMREF5
	 cILhvL6J7UUwg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] virtiofs: fix DAX range leak on unmount
Date: Thu, 17 Dec 2026 11:07:18 -0500
Message-ID: <20261217160652.3272649-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121651-unmoving-mayday-a97c@gregkh>
References: <2026121651-unmoving-mayday-a97c@gregkh>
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
[ sashal: Replaced the VDAX helpers with their older DAX equivalents. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 990411ada7474..dd04a5e77d264 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -149,11 +149,16 @@ static void fuse_evict_inode(struct inode *inode)
 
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

