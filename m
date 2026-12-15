Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346999;
	b=Uq5l1TORZaPShXRvgQndrEGdtmysQ4Prz76af9FLF27mL6S9TdoEAbph4U7c4yXG2irE
	 J6P0YxyOmONfu09RAfwUWH0U5MHaw+kAU+tgYeDj4DA2LI3q2AbbjSxBQLAnljZn1OBkl
	 TQRpDjoGVh9uphkXBg7mgXlbID4lfkUCcz+HNcaHMFt2XlSPtkDzB5ztW7cqrCDnznYcK
	 nSqIlOp/1rYWTy8wQBHPKP7APFLCiA0WD6anWvJSJ01E0HygqnbgJn55HuXmfgZmD6jZv
	 imk5PgSDrInFoW+rPTxeHq06AJgkBhgaXOLJjCDOJPMgK4vQDpRVBirka0JsBioltug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HNFk3JcW6LYCLP27S9ff32nxEO6d9WxbGi7DcsMCULw=;
	b=mm4E8154606K2eUlWSrUcFsGLQyyZIA76nVr06eZyjeBFbP1ykLQ3K/etOODtJIKZC3l
	 PZislx/gXepitM/DFDTKg7knOh+NwLhBOkYj61UjJ/qiRLGAHChxrTtDDrrRoSZY0MyPx
	 B7z7RXBdFwUb11vjEVjYuY0XYgIs2BInKaRngUHtSFUdAZLfUjrvFSZ9fMB39Z7AVXxp2
	 ZMRkk1wlG2W0qntkQL7nNbhSANQEyzhNqXYEacYPWmlkbH4sdk3XyAC7uUP+mE6DTHran
	 KBlOJ1Rs0bYiJ97HEyZUJQ0vnapZi7bktp5enjw2k0i1GqX8c+aAw/TTrU/dgkmHpVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDnLi9vp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B493606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDnLi9vp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4670E1F01566;
	Tue, 15 Dec 2026 15:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346999;
	bh=HNFk3JcW6LYCLP27S9ff32nxEO6d9WxbGi7DcsMCULw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hDnLi9vpBcW0BpSjaq1FZKa8LNNkETO4pAfJYMoJp/c+/g02zG1mbElzVdyyyrAG3
	 zC8INzplm1RgMFaIMDdzkaqT3NUYxCkyyrgvDuljLn5weGDpPatRLRleK8lA9VWxdE
	 nOmWRFVIxrjZO28XxMx5cRoliGzm8fh8I6mFCtiiJo4BwqAI/Qw6vx/2odn+9PyZzQ
	 lSYzFOarEdA5YzMSLmX6ImbEze7PC3kI0muV9ThJHO6Bb7Tmz7oIoj0S2HkSh9oyts
	 9xVoXXe+DtEANYDG4vznumqBOpdacH2VrkkPaS1rUqBPXE91r5Ns/C9FjhEvuDJZ8x
	 0zFc65IbfC+qQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhang Yi <yi.zhang@huawei.com>,
	syzbot ci <syzbot+ci46f64f7b6a2a188e@syzkaller.appspotmail.com>,
	Jan Kara <jack@suse.cz>,
	syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: fix extent status cache clearing when truncating inline data
Date: Tue, 15 Dec 2026 10:03:17 -0500
Message-ID: <20261215150236.3426510-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121529-uncouple-wife-1cd7@gregkh>
References: <2026121529-uncouple-wife-1cd7@gregkh>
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

From: Zhang Yi <yi.zhang@huawei.com>

[ Upstream commit d5fd7d0564d800d42302c6750b74b78f655fe81d ]

ext4_inline_data_truncate() clears the whole extent status tree of the
inode when it truncates the inline data, with

	ext4_es_remove_extent(inode, 0, EXT_MAX_BLOCKS);

It does that when the inode still carries inline data while the
EXT4_STATE_MAY_INLINE_DATA state bit is already cleared.  This is the
case once an inline-to-extent conversion has been initiated, which is
triggered by a delalloc buffered write larger than the inline space in
ext4_da_convert_inline_data_to_extent().

The clear is meant to drop stale extent status entries of such an inode
to prevent stale extents and stale reserved space after the conversion,
but the range is too wide.  It also drops the entries of the blocks
below the new end of file, that is the blocks that stay in the file.

When writeback of these blocks starts later, the lookup of such a block
misses the extent status tree, falls back to the extent tree and caches
a hole entry for it.  Those blocks then have dirty, mapped and delayed
buffers together with a hole extent status entry.  This is an
unexpected inconsistency.

This problem has been hidden so far because we allocate blocks and new
extents for them during writeback.  But once '244392197bb9 ("ext4: skip
block allocation for holes in the data submission path")' is merged
during the iomap conversion, the writeback behavior will be normalized,
and it will no longer allocate blocks for holes, thus exposing this
problem.

Therefore, restrict the range to the blocks that are actually truncated
away, and pass EXT_MAX_BLOCKS minus lblk as the length.

Reported-by: syzbot ci <syzbot+ci46f64f7b6a2a188e@syzkaller.appspotmail.com>
Closes: https://lore.kernel.org/linux-ext4/6ac92a4c.70ed5d86.2ac85.0072.GAE@google.com/
Fixes: 0add491df4e5 ("ext4: remove extent cache entries when truncating inline data")
Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reported-by: syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com
Tested-by: syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com
Link: https://lore.kernel.org/linux-ext4/20261009103033.2920530-9-yi.zhang@huaweicloud.com/
Link: https://lore.kernel.org/linux-ext4/6ac92a4c.70ed5d86.2ac85.0072.GAE@google.com/
Link: https://patch.msgid.link/20261030021338.1768292-3-yi.zhang@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
[ sashal: Inlined the missing EXT4_B_TO_LBLK() calculation within the existing ext4_es_remove_extent() retry and error-handling logic. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/inline.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 26b22235c44c9..8ce9387802527 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -2038,8 +2038,12 @@ int ext4_inline_data_truncate(struct inode *inode, int *has_inline)
 		 * behind stale delayed allocated extent entries
 		 */
 		if (!ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA)) {
+			ext4_lblk_t lblk = round_up(i_size, i_blocksize(inode))
+					   >> inode->i_blkbits;
+
 retry:
-			err = ext4_es_remove_extent(inode, 0, EXT_MAX_BLOCKS);
+			err = ext4_es_remove_extent(inode, lblk,
+						    EXT_MAX_BLOCKS - lblk);
 			if (err == -ENOMEM) {
 				memalloc_retry_wait(GFP_ATOMIC);
 				goto retry;
-- 
2.53.0

