Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339748;
	b=f4JVmY8huWGqk+Vs5TQKT0k5Hx89NsNfV2C9NRkorKLGU41wwystMTKFfdWK4HYmLBzx
	 jzTBm0V38StPoDOlgrhwm9KbiySLpi66IJrMNs7Zu0ERR0eGErUNX0j41mqVic7fc6oBi
	 Z7/bhYh5kuGfOgrU5ICMvrlJIKLr0b5zswBSzv6Lh9nSCDL8P2XqDIca9oVMmYcswih78
	 wKpyBojIM7YOKo/aGtN80Ea/6TI+wI2aJmdzNmLvC4F7e9s5ckAXpX9aDojhBWKtMSwQ3
	 gVBwvh+vRQa4mOiqJ2yFxMSrxCuEbFzfnd3MyQIAmjNfwkwKAWABa2TxtZc/ZUrwFzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339748;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QhpbRAtUqSQnxW8ZYLbSFuIDGjXkbNff9ovVAZrwio0=;
	b=5Esen4PILgAxgAYAnceF9USxhGpzOmkjIn/WMu2BYvgShG8b4y5Dx1n7qO0vVFwZcYmS
	 qUh5uLEu1VYtB7ZoE26OWz9wi65z0LQrgHwt1czE+Ya7K5/TOSi185O4dRP/KiqsXB9j3
	 jq3UNElAlePDRL2IKxltiiMxWjKgCKGhE5XOcPaerIodpGGOh5T5GrQSNESs661OXolSG
	 LmvU6LO9Th854pCZ3BkFaTZiB1LaiUCpNfs5q9bAqO7hwY1gRl0BS/pg+cEJR5fCeYEb1
	 IQ+qUgQsoXRT2NVkFZrPpMXwxZ0clsghkpgOXufXjoIC8Nz7CcG+6OLjqTKv2TtlIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rly2QT1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7997E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rly2QT1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09691F00936;
	Tue, 15 Dec 2026 13:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339748;
	bh=QhpbRAtUqSQnxW8ZYLbSFuIDGjXkbNff9ovVAZrwio0=;
	h=Subject:To:Cc:From:Date;
	b=rly2QT1EL7JHt8nR2jM6I6B5n4d9MgAPEfaDOvwKnSf+brWg2wMii25or48BuYdZ2
	 pbndt+BPL8SV4PpEQpFyaoCXTCQPp3mthnTgM+l/L5CgBHccJ8Ks40yTXzboaIVzv9
	 DOrlqKZYPrlL+DHLBv4zgbEAXT42PUVFjVcvd0ag=
Subject: FAILED: patch "[PATCH] ext4: complete dropbehind writeback in task context" failed to apply to 6.18-stable tree
To: tz2294@columbia.edu,jack@suse.cz,libaokun@linux.alibaba.com,tytso@mit.edu,yi.zhang@huawei.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:49:41 +0100
Message-ID: <2026121541-pouring-implant-f25e@gregkh>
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
git cherry-pick -x 7d7c9c83c8227c113aa4f1bae9a8d43b8ea6c839
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121541-pouring-implant-f25e@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7d7c9c83c8227c113aa4f1bae9a8d43b8ea6c839 Mon Sep 17 00:00:00 2001
From: Tal Zussman <tz2294@columbia.edu>
Date: Mon, 12 Oct 2026 14:04:37 -0400
Subject: [PATCH] ext4: complete dropbehind writeback in task context

ext4_end_bio() ends writeback directly from bio completion, which
usually runs in interrupt context, unless the io_end has unwritten
extents to convert and is completed from ext4's workqueue.
folio_end_dropbehind() only invalidates the folios of an RWF_DONTCACHE
write when it runs in task context, and silently skips them otherwise.
So on ext4, dontcache writes that overwrite blocks that are already
written, or that allocate blocks without unwritten extents, leave their
folios in the page cache. Dropping them was best effort so far, as there
was no way to get task context from bio completion.

Use the task-context bio completion infrastructure instead: set
BIO_COMPLETE_IN_TASK on bios that carry dropbehind folios in
io_submit_add_bh(), so that bio_endio() runs their completion from a
worker. ext4's iomap buffered I/O path already gets this from iomap, so
only the buffer_head based writeback is affected. Skip the flag when the
io_end already has unwritten extents, as ext4 then defers the completion
itself. A later extent can still make the io_end unwritten after an
earlier bio was built. That bio's completion is then deferred twice,
which is not optimal, but harmless.

This changes behavior only for bios that carry dropbehind folios: their
completion now runs from a worker instead of in interrupt context.

On the unpatched kernel a dontcache overwrite of already-written blocks,
or a dontcache write into a new file on a dioread_lock mount, leaves
every folio in the page cache (16384/16384 for a 64M file). With the
patch, none remain in the page cache. A dontcache write into a new file
with unwritten extents already drops its folios on both kernels, as
expected, and a plain write keeps them.

Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Reviewed-by: Jan Kara <jack@suse.cz>
Fixes: ae21c0c0ac56 ("ext4: support uncached buffered I/O")
Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261012-ext4-dontcache-complete-in-task-v1-1-6ac801557041@columbia.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org

diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 734d856a6d47..e556598ce9e1 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -458,6 +458,16 @@ static void io_submit_add_bh(struct ext4_io_submit *io,
 		io_submit_init_bio(io, inode, folio, bh);
 	if (!bio_add_folio(io->io_bio, folio, bh->b_size, bh_offset(bh)))
 		goto submit_and_retry;
+
+	/*
+	 * Dropbehind folios can only be invalidated in task context. An
+	 * io_end with unwritten extents is completed from ext4's workqueue
+	 * anyway, so only ask the block layer to defer the others.
+	 */
+	if (folio_test_dropbehind(folio) &&
+	    !(io->io_end->flag & EXT4_IO_END_UNWRITTEN))
+		bio_set_flag(io->io_bio, BIO_COMPLETE_IN_TASK);
+
 	wbc_account_cgroup_owner(io->io_wbc, folio, bh->b_size);
 	io->io_next_block++;
 }

