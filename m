Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349226;
	b=1+z8jmai4pkewJuMhjjqADviqsVGNNa4Mmwz8n7ymTcfs2nm59/IhUIHksEIhk8ibV7v
	 TraVIkCQMfbF/oFRKPG7DtCU7VSKb0FiEEYngesrHwk569Jo8Lz/xkf7w3vvkmdRUgq/W
	 qw2Gue6zod2X1212Znnb+Cs9W6N3M+ra5TQELLFOEWoJMDFpPLAoNUPR7ytni8Hvirvpb
	 598wPL2tG4i/8AO/3sV6i1ut1ET484UcB4ADrd3L4ZKz3nPR67jl6lsdtfrcLlDW6z3Jq
	 zsmWMTQ55I2BEweew/8YBCudZx5OWb4Qh4H/LG3VUA0khutFZGqyyHnfnO3IzEewRaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QmulWdJB62+9qDYTSS5d3uhL+/r6nZSV/V/dfQbVMwY=;
	b=X9RKVPX4dUlEa5syrfz1K8pjQj7sC5OAsnZ+cYtFy3K94JtmMlOS5xMP1RRV1pDSIwfO
	 18e3AoaNTafXyD4SoWRohbMxxLNJji7kUTH+/a0sfDVjPyRGzxuczWoYCxr33KElOea2Y
	 DD7Rkh9x+LdzOgTwzAkACC3C+T/qTtVwQHfN2TQYlOhNMR/9iVQiju/X7dv0RJKjSr+8e
	 v8m4hmJgOhisCYY5YYMXw9w9UZY+h9KWDVJ42fxNU09OTdrfAH6/XOtGLgaGh+n7arfPm
	 qMfwEWmmCbLzuMC+aWCu84QHhSJ2xktfgDlvDKWDxtYHRxTu4VrZThXYVku+94HvElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcaaqaUl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5D4606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcaaqaUl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18BFB1F00936;
	Tue, 15 Dec 2026 15:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349226;
	bh=QmulWdJB62+9qDYTSS5d3uhL+/r6nZSV/V/dfQbVMwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RcaaqaUlL/vD9FDjM5j6A6FhGn8oTHG1VpIYuiHwdzYdYTR2GQpwjRrjIpWDjx9Vz
	 kWGYHiIfLKEvECQz9r3i9hEtS0IzxRGhq5BU6m/Dpqjo3xG2qeWVyJoFdFDo+qYZSg
	 J1I59XTv1yaYeMW2DSSgN2A7hw/6hNDZI+8ndFtI7F7e+L9Cobl22wf0y7jY1DLNsE
	 cHy+DbdXjd2bVktRzAvmStcCvnT8xZtkdzRxf9HU0fhc8OEHiweiXUEk+/hxIKGuS/
	 F42K7ZxEj4MUkTxHzk3hv9DTfgldwHrc4sjOBza1iBtkdNkk39b8zZWoxiFVCgZMoV
	 LxbRVayvMguAA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ext4: drop extra ea_inode ref in cached-block reuse path
Date: Tue, 15 Dec 2026 10:40:24 -0500
Message-ID: <20261215153947.3924765-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121538-stick-fraction-60e4@gregkh>
References: <2026121538-stick-fraction-60e4@gregkh>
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

From: Matthias Goergens <matthias.goergens@gmail.com>

[ Upstream commit 180354ab292fae2d0448df3ea61ba9ebf1e9f3bc ]

ext4_xattr_block_set() takes a reference on the ea_inode via
ext4_xattr_inode_lookup_create() before it builds the new xattr block.
The new-block path drops that reference once
ext4_xattr_inode_inc_ref_all() has counted every entry in the block.
When a separately built block is discarded in favour of an identical
cached block, the cached block already counts its entries and the
lookup reference is left unbalanced.

Each affected reuse leaks one on-disk reference, and the ea_inode and
its data blocks stay allocated after the last xattr referring to them
is gone.  Setting the same xattr on two files is enough when the value
needs an EA inode and the entry does not fit in the inode body: the
second set reuses the first file's block and leaves the ea_inode at
refcount 2, and removing the xattr from both files leaves it at 1.

Drop the reference when the entry was not written into the old block in
place.  new_bh != bs->bh is not the right test: the in-place path can
reach 'inserted' and match a different cached block, and there the
reference belongs to the old block and ext4_xattr_release_block() drops
it, so dropping it here too would under-count.  Conversely, new_bh ==
bs->bh with a cloned s->base (re-setting an unchanged external value on
a shared block) leaks the reference as well, so the check follows both
branches.

If the decrement fails the filesystem is already broken: report the
error and return it without rolling back, putting and clearing ea_inode
first so that cleanup does not retry the decrement.  The reused block
keeps its incremented refcount and its block quota charge; e2fsck
corrects the refcount.

Found by the Sashiko AI review bot while reviewing commit 54b6bd40898d
("ext4: stop retrying saturated xattr cache entries"):
https://sashiko.dev/#/patchset/20260802065941.1726052-1-matthias.goergens@gmail.com?part=1

Fixes: 0a46ef234756 ("ext4: do not create EA inode under buffer lock")
Cc: stable@vger.kernel.org
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260916071046.2182813-1-matthias.goergens@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
[ sashal: Replaced the unavailable ext4_put_ea_inode() helper with iput(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/xattr.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index c09d8bb6168c6..19a6cee3b2afe 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -2121,6 +2121,24 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 			mb_cache_entry_touch(ea_block_cache, ce);
 			mb_cache_entry_put(ea_block_cache, ce);
 			ce = NULL;
+			if (ea_inode && !(bs->bh && s->base == bs->bh->b_data)) {
+				/*
+				 * The cached block already owns its EA inode
+				 * references.  For an in-place update the lookup
+				 * reference belongs to the old block and is
+				 * dropped when that block is released.
+				 */
+				error = ext4_xattr_inode_dec_ref(handle,
+								 ea_inode);
+				if (error) {
+					EXT4_ERROR_INODE(inode,
+							 "dec ref error=%d",
+							 error);
+					iput(ea_inode);
+					ea_inode = NULL;
+					goto cleanup;
+				}
+			}
 		} else if (bs->bh && s->base == bs->bh->b_data) {
 			/* We were modifying this block in-place. */
 			ea_bdebug(bs->bh, "keeping this block");
-- 
2.53.0

