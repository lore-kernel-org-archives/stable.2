Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221075;
	b=fo8xvPk2AjCh0yiJWk3wzm6qOBuFOP58KA+2LuhEcztdMjeCduqPnBLNo/7o9aJnR5mY
	 kktQ19FILojRySq/FY9fT9K3jnpGzzWnFnvaWPBo4+QlClQ9MPQABRLNQYxi893JDhZgP
	 pP2CxGl/f0YZlqqAyebCViTRnBmbCbMmOf8m4JK8zZ6IZ42hwt7ZNc3ezpAF7BIP6zEuM
	 1aUGJgf4G6lq6rGMOGHKvQJI3uHMTODeMx+bMxTNQMsUL4NSQWUYiMVE0jxZ5RBOqLPEX
	 wL6kQ5K5CWMjb/VYK4ZTdsY4uBvs8pe/v4MyUPHDm3Tcrbh3O/vGala/wF3I4vfZJdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221075;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YAqBNJ4XC2bDSjy5FNhBjQi+0BYxd6k/eU8k4taR4dI=;
	b=giQOHE/hNgNhKzp2hpzImQi21Mpmu8pZO34zgnuYtY61r3KxtfcTbXdC74MGQlblkj7w
	 /iO/mlBf1l+tmY9NgKJuCpAvfPz2fOLbuZBSAKJTka/XlERV4pYVCjtyHfD7F7Tn2CvDl
	 gqqM4J6nB7iuz6s/dyysSbpqFkIIT9xMlxd6iYRKRoyEPQqjRmGcEm/fSRK9YZHEGPLVd
	 CQO5Gm8O+7rE/xcfoVW34kki9urN2EUGGLjC+8QjlSWBVWGxfUB+uU3gge7O7NxNHFog/
	 xaMbHjUe7TijtCgXBN3dD34uBekB+8KO1CB1mVloqm5WLHh46VNAhbio/JQYhAjp1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y9bH+tym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29874606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y9bH+tym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7AC21F000C1;
	Wed,  2 Dec 2026 14:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221074;
	bh=YAqBNJ4XC2bDSjy5FNhBjQi+0BYxd6k/eU8k4taR4dI=;
	h=Subject:To:Cc:From:Date;
	b=Y9bH+tymxN5f4Nw9fSj3tkmp5MCNLbzSUu4yqpNjLRqjsMboaItbyvuq9m8i6Dd4p
	 yTSD/cWA+d/PmQ7C91p7AhbXusaUq8GqmlMv13WbU2qNnYGZDz5h/odfzdx/sQ7PwU
	 2K9qCL9rJC2Hhxhm7zArkqcYse7OPDm/y+gQKfqM=
Subject: FAILED: patch "[PATCH] fuse: clear the old EOF tail before writeback-cache writes" failed to apply to 6.6-stable tree
To: dennylin0707@gmail.com,mszeredi@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:03:07 +0100
Message-ID: <2026120207-occupant-screen-0076@gregkh>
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
git cherry-pick -x d9013d15b9379b323f1bcdfff7e7d96df537268a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120207-occupant-screen-0076@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d9013d15b9379b323f1bcdfff7e7d96df537268a Mon Sep 17 00:00:00 2001
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Tue, 3 Nov 2026 08:34:25 +0000
Subject: [PATCH] fuse: clear the old EOF tail before writeback-cache writes

Buffered writeback-cache writes go through iomap_file_buffered_write(),
but do not clear cached data between the old EOF and the write position.
If a shared mapping dirtied the tail of the old EOF page, an extending
write can expose those bytes as file contents instead of zeros. A later
writeback can also send them to the server.

Clear the gap under the existing inode lock before the buffered write.
Use the same page-cache cleanup as fuse_perform_write() does for
write-through writes, leaving the write range itself untouched.

Fixes: 4d99ff8f12eb ("fuse: Turn writeback cache on")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index dcf333aaec17..9e64fe040277 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1580,6 +1580,11 @@ static ssize_t fuse_cache_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		written = direct_write_fallback(iocb, from, written,
 				fuse_perform_write(iocb, from));
 	} else if (writeback) {
+		loff_t old_size = i_size_read(inode);
+
+		if (iocb->ki_pos > old_size)
+			truncate_pagecache_range(inode, old_size, iocb->ki_pos - 1);
+
 		/*
 		 * Use iomap so that we can do granular uptodate reads
 		 * and granular dirty tracking for large folios.

