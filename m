Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339565;
	b=1WtE4qnBquUGV5bduDxqkTXv/VN8hofNQkuye8GOK63I/w/w2cO5Pnyzl7ce8zSRxSl2
	 rTok1Gor7/2Y7Q+m0IkZ836nDaw1tKLxaUEJ4JUxgvyoj72WKcKrxohyOmvjU7hd/0Vib
	 EAilsY4HyeEJp5Y8ARADbPtXVQyL7c66BZtJ5ixZ/v/gdn7ZHTHIM8Mt+Bw44Ap2YO7Ei
	 S/x8CPL5hPypzpkc6me+LcjexbNUzA6OJFpUSjhUoIi03vA7ug86dXdoptz3pOYGCECtd
	 rNgGNyx72cIQB4veN8WpmWUe1PxuvK5IAL0AgPlrfi0ZrNLjPetCfdm271sDFbpk6XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339565;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QjnS5QaDY9k74MTGWbi5Og2nHHU7KuvfHd9yWp8rj2E=;
	b=SgYhRKg5jDJD0XAJgwR2k4eNez9nJUPLQ6JIKXws0gpfpHM7jcbumrZKRGM9FXTt2aJ8
	 Nu51AwPgU1Kqk3mM/RrYBPq43GruNz5iXpcTXZG/qNC5EWOc90caRiHriktAsoE0rgX1M
	 MMx7nZn/O4ge3BRjN03yHPKDYPMpy9r4n01E5CI/SQH3dHS3Qb+70ieea/dmuKP/Pgnun
	 IsR30AIa90A+5V4pooYyxYbXis2rjc999LwhXNhrbMScATLW7pgEAJlNoXb7KOjVwYrh3
	 h+82aXzeywJP5byPEhm2Aw8kRo7fSAHfy3msJMZTYGA/GT1TlS/vvHRaeFxG2eHHQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DZFp9LRl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0F3606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DZFp9LRl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B561F00936;
	Tue, 15 Dec 2026 12:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339564;
	bh=QjnS5QaDY9k74MTGWbi5Og2nHHU7KuvfHd9yWp8rj2E=;
	h=Subject:To:Cc:From:Date;
	b=DZFp9LRlbcHmJVPoEJdgX6UDj717kplbj0z+J+SwaGz31OC9i6plOUb8nMtFFrhQ0
	 Szzh+Sqk1nYiq77txrx4Bzx7zWb9DbEualmVgF0EUlRrjkIUo05/aWnRsC+YH/Lwx5
	 0qIFy3qMn2oMCPTIbhLQpIC13zBpNLhQ20k3WsoM=
Subject: FAILED: patch "[PATCH] ext4: fix WARNING in ext4_journalled_invalidate_folio" failed to apply to 6.6-stable tree
To: 1289151713@qq.com,farhad.alemi@berkeley.edu,jack@suse.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:44:45 +0100
Message-ID: <2026121545-falcon-pampered-8037@gregkh>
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
git cherry-pick -x 263f338d312a7a57ce50591142e743e5782c628f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121545-falcon-pampered-8037@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 263f338d312a7a57ce50591142e743e5782c628f Mon Sep 17 00:00:00 2001
From: shuo chen <1289151713@qq.com>
Date: Tue, 15 Sep 2026 00:41:44 +0800
Subject: [PATCH] ext4: fix WARNING in ext4_journalled_invalidate_folio

Call the ext4_wait_for_tail_page_commit() helper before
ext4_truncate_failed_write() from ext4_journalled_write_end(),
which avoids invalidating the folio while it is being committed.

Closes: https://lore.kernel.org/linux-ext4/CA+0ovCgxFN3TLpdS_O_Z48sARuQ-WR-JLDCqQWEmd9ELtkzddA@mail.gmail.com/T/
Suggested-by: Jan Kara <jack@suse.cz>
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Signed-off-by: shuo chen <1289151713@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_87F5A404ED65B0B1349C60E830C485716705@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Theodore Ts'o <tytso@mit.edu>

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index f3c3e6d03f52..6cfd22874b1f 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -57,6 +57,7 @@ static void ext4_journalled_zero_new_buffers(handle_t *handle,
 					    struct inode *inode,
 					    struct folio *folio,
 					    unsigned from, unsigned to);
+static void ext4_wait_for_tail_page_commit(struct inode *inode);
 
 static __u32 ext4_inode_csum(struct inode *inode, struct ext4_inode *raw,
 			      struct ext4_inode_info *ei)
@@ -1723,6 +1724,7 @@ static int ext4_journalled_write_end(const struct kiocb *iocb,
 	if (!ret)
 		ret = ret2;
 	if (pos + len > inode->i_size && !verity) {
+		ext4_wait_for_tail_page_commit(inode);
 		ext4_truncate_failed_write(inode);
 		/*
 		 * If truncate failed early the inode might still be

