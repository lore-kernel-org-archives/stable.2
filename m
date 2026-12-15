Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339745;
	b=RfdzCkBuhHoKoOo8nfJUwKEDIz7Xk1yO4PkkBKrcRzxNNwHdXJZQjiiz3MpyoaFKT126
	 JEfIkV64BQVKtMS58GjnCrv1SqZgyyu/CxbME+/niQ9jEmmE6RTpThjmVbdvJuO46Mow5
	 Kx0add1me4IqW+G/nnC+iD1dKueiPrWx+3r+c4mGrtYkDkz5o/wDXuhgxQhCZsXG9GPAT
	 ZYyiLNpA2ealFNP5/reanTGfFP1loGcXeMGRs4UcWQBWUmSwmYpdv/xnI+WkA6pd7hwm5
	 y/zKCtQtQBedkxQuHj4WbJs3zMyQ9w2oeIbMfyQlr0FOfA6lvj+YuThbT2ApGkzTkxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339745;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gMTptGvNBv6qwYmZNVNquxdlKvL/pPdm6ykw06nUocw=;
	b=dxs/lzSC5BoEoUcQg1u8lf9EZVeUrpbughc3pUtvKjYH6rbuyq+M5IVx8r4mlforoWMd
	 zaNoaB5+mLBnzSPhjVutj9HUgP96IwFhhYfoOkg/fym3Hz3RfvePkR3+4di1pgHFi3Si1
	 9wZfNtFTv1b+pH07DiuFqZASzLjsViCFrSCz3VfI7CwSrdSjq5zRRYC6uoXw6JElBKhRm
	 QVoWd3DVVbyZAoK5SrV3HV5R/lSt7lAFj8AsetlR9klQ3mdsNs+SYSfOeMv2BDKUneidd
	 MfnUlAcARIqvWvfEHiyoxSkU1Sqh8No5wR4VnUpa8b/k9U0Q4t+K+dm5uPUnalnynMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EwY5toGQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D26606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EwY5toGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692F41F00936;
	Tue, 15 Dec 2026 13:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339745;
	bh=gMTptGvNBv6qwYmZNVNquxdlKvL/pPdm6ykw06nUocw=;
	h=Subject:To:Cc:From:Date;
	b=EwY5toGQNd5NFmQBJrOyFRQmeF8yfBCoi6OxfyRLhafhuSJ/TWN/lGf5AGpVBOaPe
	 It3QkvH8GLxn4b4dQYHPhxXvV+26OvPbNey4bN5noFiKv9vXCIjBApNgeKg7yt+Wez
	 dbA3hxDxlxCAMBxGi96/8c7+3ljC5Om9q7AinnXY=
Subject: FAILED: patch "[PATCH] ext4: return -EINVAL on hole in" failed to apply to 6.18-stable tree
To: ojaswin@linux.ibm.com,jack@suse.cz,tytso@mit.edu,yi.zhang@huawei.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:48:13 +0100
Message-ID: <2026121513-banshee-crux-7cc6@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 43fd15ef7deb3fb6dbf749112c80046e3c1926fc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121513-banshee-crux-7cc6@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 43fd15ef7deb3fb6dbf749112c80046e3c1926fc Mon Sep 17 00:00:00 2001
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Fri, 23 Oct 2026 15:53:45 +0530
Subject: [PATCH] ext4: return -EINVAL on hole in
 ext4_convert_unwritten_extents_atomic()

We should ideally never encounter a hole during the endio conversion as
that indicates something is wrong with our extent handling. Still if we do
find a hole at atomic write endio, ext4_map_blocks() returns 0 which would
be returned back to callers by ext4_convert_unwritten_extents_atomic().
This can be wrongly interpreted as a success. Fix this by bailing out with
-EINVAL instead.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261023-ext4-atomic-endio-fix-b4-v1-1-f91feb0b9613@linux.ibm.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 0c0bdd9b8826..155331ee3f7a 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -5132,6 +5132,14 @@ int ext4_convert_unwritten_extents_atomic(handle_t *handle, struct inode *inode,
 		map.m_lblk += ret;
 		map.m_len = (max_blocks -= ret);
 		ret = ext4_map_blocks(handle, inode, &map, flags);
+		if (ret == 0) {
+			ext4_msg(inode->i_sb, KERN_ERR,
+				 "inode #%llu: block %u: len %u: "
+				 "hole found while converting extents for atomic write",
+				 inode->i_ino, map.m_lblk, map.m_len);
+			ret = -EINVAL;
+			break;
+		}
 		if (ret != max_blocks)
 			ext4_msg(inode->i_sb, KERN_INFO,
 				     "inode #%llu: block %u: len %u: "

