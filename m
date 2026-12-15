Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349645;
	b=iv++qp+/HXrOC1by2EVnW7tkN46blrNlocB7L/k3yVXl6pS4NuwsxLHqC0TcOHxrhSMA
	 Vv97ly5ArPj9fTmq1M2le0Jp1piq4lN/WG4IayjEtnYyXC6EZnMRTskQ4dzX++oseK4S+
	 MHXXWcXRy7bXiih3RAzy1IyzeEErFD72A7K2LJX9wM2I3zH2hQa1KnIOdUtanDGKHTpkC
	 Yyk9atbhsAI/J25O8DkCmuA93dUvinb/dIMO15XQ4At125UbHK5iOZAU7h0SXfglohLfs
	 dX38YYNEISbj64mYDj3IqIid2P0ZKMr4sWxPQWCaXax8xar7nKQIjBN/Fro6GLVW+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tKSK+8f6LJRA7tQPU8T5KTE8X4cdEiwK6n+AErsPqVI=;
	b=QFOWfrcuI0wOjgVO6HopQQUswCd0P+j6v3R7VY9MQRap8uevxL/1xd2CpQF0o+5mJB1a
	 0x2IbvNjwj/fN+RhUp18YDZOxvI9wZbhta/7kkYl9xp9CpzfNctds2QbmzA70rkJLOsaD
	 igF+FW0EnC9peR7VXD4d7JRiePKo599hxu2oTS3aZZvUdHzRoYJEDHJYAkZlCwJWEmhM5
	 y3dtWIFjQwpYn0YO/tW5GYe9MnBrmG+9jqIoi3VfC3d6T+OcJ8vZEv/SNTOGkBgjQII8v
	 TFgY5gvdtyYxa/XuXgWVvjoxTZgrP+TooNmoXpTUHn/J0XVsYTr+r5X98RlPefh6YtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDArZjQp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F89606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDArZjQp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA371F00936;
	Tue, 15 Dec 2026 15:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349644;
	bh=tKSK+8f6LJRA7tQPU8T5KTE8X4cdEiwK6n+AErsPqVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iDArZjQphHSrAsTBWy8RjP7rAIHB5jQp6SulsAnATrCIOuskIE2zRpRQDGxDj3DpI
	 iQn6aBpwYWfYi/9FqOsEA+bECY8f9fOl5lDdqrKqRfek5s8BbYFW0Gu/sLBAEvgG4N
	 Q1MjYemNVv/vnV8/JGNZxiAHbAF7oz/0EG+NZgLkznzbOPWVBis4grrUOaamjaNdXT
	 rSzyc1Aeck4adUerZqm4kDIxI+qPHWnrMOazA4FIaDz8ZeG8VAla4sEtQXe7bCHyDB
	 LN6/aB3IRmdeGy12ImNIdzTC/6Rk2R/17Y0UFcSq1/pfj1QZ8MKXrgmoCdecBocv3z
	 yI0tu2xL9KIQQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ext4: drop extra ea_inode ref in cached-block reuse path
Date: Tue, 15 Dec 2026 10:47:23 -0500
Message-ID: <20261215154649.4102814-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121539-lining-disbelief-4112@gregkh>
References: <2026121539-lining-disbelief-4112@gregkh>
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
[ sashal: Replaced the unavailable ext4_put_ea_inode() with iput(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/xattr.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index a62fc5051ff4b..424b92eed39e1 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -2116,6 +2116,24 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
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

