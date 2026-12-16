Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425590;
	b=zM4OLJmuhWml7gl/KT7Gl30sdEgklyBDCVYjIYi0S+Py5ULzyWUK6TB/uGyJpPHJqwCw
	 blbtJZumCHraza/uZBKAQr3ZRnqUvJiwkwYFmm2+Qwi+lJajI/AIKJFRS/1QAZXPlMHcX
	 AD4ys2mK13XWIdHHJ8GBh/lRvMcrlUON5xuOKs+Zwns7+TY9J1oqBuUD8BgSXVtQ8/WYA
	 pP1ENJKfKkF2viSZa2qoImOq/9PqrUmGNvoS+/Y56WFuj057IxiiwBgX33FuALbAr1jwr
	 9hlQpkswgHmyI0RwjcpFgSH5IxHD3nSyVId35PYtlyVLHK32SqDW2qq5Fu3dms5klcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425590;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HFDNZW5e0SgezNXnLWNW3cLgKkIipjTyY8nw2rmraWs=;
	b=vYgL4YGObil0TJiZAzyls1KnSe5b8/DzAJORs67rbYu999wGLy4HBUe11s9rvYHWV9op
	 V7jMvnLJgqIIfixHonxjJcxx9ReN2NG+TicRWe/pSGuZFFg/H5TiGSI1LShc3SPk2jamr
	 ry1YxeVRiNbZBsBCBbhCmKGWzYIrmYHP7ku/v9Du0z90IyqhSjUzfSKU7WH+A5i5UsfS9
	 7jTp4S2C2vIM3WgzhbhynXxfj2/XKnACnKsd1UDCDJu8I7M9pFqqDKJ2N1ENN+GzuYbs0
	 fnna+O4YoAa+FsXBjgSqQ0lcXIl/lcEWvCQL3X/tPOOvBpuu/XWN72ZmZ+2FGMG/exw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KUWy1Xd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38274606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KUWy1Xd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA561F00936;
	Wed, 16 Dec 2026 12:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425590;
	bh=HFDNZW5e0SgezNXnLWNW3cLgKkIipjTyY8nw2rmraWs=;
	h=Subject:To:Cc:From:Date;
	b=KUWy1Xd0kVHkJrzqUZJO3xHRby3CiLSv28AGA2kgc/RNj6i2KnWKnt8spfbtMA6ct
	 6o7jrUloaYeT7Nr26XMdUVMYRpIImuv46IXm7w2H+awY9w9dbkUmCeTzDKIn2rF8kp
	 Rp2JXbcL/xhdhEYl3buXgXET5X0k8uYYKdoWD+xQ=
Subject: FAILED: patch "[PATCH] ksmbd: ignore the allocation size create context on a" failed to apply to 6.6-stable tree
To: icb@fastmail.org,linkinjeon@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:07:04 +0100
Message-ID: <2026121604-spinner-vaseline-126e@gregkh>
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
git cherry-pick -x fecd3599f21255553989b4a4303de77ec05ac556
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121604-spinner-vaseline-126e@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fecd3599f21255553989b4a4303de77ec05ac556 Mon Sep 17 00:00:00 2001
From: Ian Bridges <icb@fastmail.org>
Date: Thu, 12 Nov 2026 12:36:07 -0600
Subject: [PATCH] ksmbd: ignore the allocation size create context on a
 read-only share

On a read-only share, ksmbd refuses writes over SMB, even from a user
whose account could write the files in the underlying filesystem. Such
a user can still open an existing file for write on the share, but the
WRITE requests that follow are refused.

If the open carries an SMB2_CREATE_ALLOCATION_SIZE create context,
smb2_open() still calls vfs_fallocate() on the file, and the filesystem
allows it because of the user's write permission. The user can thereby
reserve any amount of disk space through the read-only share, up to
filling the filesystem. The file's size and data do not change.

Ignore the context on read-only shares. It requests space for a file
being created or overwritten, and such a share permits neither.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 2a87975fb208..a5601d170d23 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5277,7 +5277,8 @@ int smb2_open(struct ksmbd_work *work)
 		if (IS_ERR(az_req)) {
 			rc = PTR_ERR(az_req);
 			goto err_out1;
-		} else if (az_req) {
+		} else if (az_req &&
+			   test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
 			int err;
 
 			if (le16_to_cpu(az_req->ccontext.DataOffset) +

