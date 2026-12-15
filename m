Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340006;
	b=V7k2U0lNL0gT7K9WGuMduFnuSWd6wcdPBEBegMsXnb1j2LEJaonroJc3jRcNQ7UuhFDx
	 dgqj7lI+f3B9jQjd1EBG+sAbOrld7FjmPi6kGdUxw/6TTJ0pCFtn/g3ihgl2r4gve8rsv
	 /FuWmGgEJY1kYB/c9j3VnRd3QY3DsPCLOCi4i4KGS9i7k3pM9OFss0ULcDDYBTOb2enjg
	 x6vDi0/ByixbNQjwVZXQXrsj7rnktXmpmqil1+AA3CFeGyctEphqjmIFncRLMGx/VLRt4
	 XAeC16CRdHrZoGR62mynnB1JZIEhQmcqyoCBOGhRXWnAofbXVvqhYwOcG3qJUEP9dRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340006;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0Yp1B/HFaW6uv+fJhjP3Q+lpigrlxK/rimW9PotNU4c=;
	b=TLD7i99w09QBuYwY3xD5fNtlK9SAJSj+geSifqOZZn4KT5xNpJHoP/DFw1oS/GMtmSml
	 X+fTUBRRazsLAqFgo1ZrHAJxxs0XFiM41RQJcQWjJWG0Uio/HSkBEyG7Wu8ao11rW5Jgd
	 5BlylmPJAH8TKO+yH3DO59GhyxdcNyGIfSLX/GVLqRfO9hHzhtVfMaEyuMqY+KEtsdFZh
	 tbCu6ccirmqaUPhYuVDLFMS7jULhR8zStFv7q3rkZ7WhN2hyH1pA1zzvONgjjD4qAMsZy
	 m+VrzczT/ITVQOLGWDxrSbNCu1Rm7TLHJ9/Lk82HcqzrQ5V7KNZdcZLFKwiIofNTbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cOmV+v2R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89E7606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cOmV+v2R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F253B1F01568;
	Tue, 15 Dec 2026 13:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340006;
	bh=0Yp1B/HFaW6uv+fJhjP3Q+lpigrlxK/rimW9PotNU4c=;
	h=Subject:To:Cc:From:Date;
	b=cOmV+v2ReHLXt7sp4/DXZXWV/zwobbtZcZ2scS0to/gbm5/bokHtVYkWv1fU9nghi
	 aPfrLI5xMAD60dNlOF4lHZb10SAW6UF+8F8xSN20l/KhHXOWwvTpIworQeH0uRV0Pu
	 +4MOa1d71AUzhOvr3UT5ycY54POugqUGIiEdYn+c=
Subject: FAILED: patch "[PATCH] ext4: fix extent status cache clearing when truncating inline" failed to apply to 6.6-stable tree
To: yi.zhang@huawei.com,jack@suse.cz,syzbot+ci46f64f7b6a2a188e@syzkaller.appspotmail.com,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:52:35 +0100
Message-ID: <2026121535-unstirred-putdown-7da8@gregkh>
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
git cherry-pick -x d5fd7d0564d800d42302c6750b74b78f655fe81d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121535-unstirred-putdown-7da8@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d5fd7d0564d800d42302c6750b74b78f655fe81d Mon Sep 17 00:00:00 2001
From: Zhang Yi <yi.zhang@huawei.com>
Date: Fri, 30 Oct 2026 10:13:36 +0800
Subject: [PATCH] ext4: fix extent status cache clearing when truncating inline
 data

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

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index be76ffc1f98a..2e14ee9b4241 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -1921,8 +1921,12 @@ int ext4_inline_data_truncate(struct inode *inode, int *has_inline)
 		 * the extent status cache must be cleared to avoid leaving
 		 * behind stale delayed allocated extent entries
 		 */
-		if (!ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA))
-			ext4_es_remove_extent(inode, 0, EXT_MAX_BLOCKS);
+		if (!ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA)) {
+			ext4_lblk_t lblk = EXT4_B_TO_LBLK(inode, i_size);
+
+			ext4_es_remove_extent(inode, lblk,
+					      EXT_MAX_BLOCKS - lblk);
+		}
 
 		/* Clear the content in the xattr space. */
 		if (inline_size > EXT4_MIN_INLINE_DATA_SIZE) {

