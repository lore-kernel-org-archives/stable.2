Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221574;
	b=Mfh2tfqI4UlPg/vo2MC/8d1O0FS4vGpBFyJUwQCgbdnnX/m+V9u351UnQ3jBFhQWR5+S
	 mGraRh3QtpoQuTp0NjEtTg+CvDZ7jXLtZe6BlGGyRa89V8Desn6HxXbm83VPD0k03+xUa
	 tftlF7Eme6w5CGal1H5RVkem3cP1CVMPSypaos1gYxsH2aFWtJTN5jAgFp2UhK8BJL9HX
	 py4Pe4iZyB1giW4aBAbTD5KjBXcxrGmfjEu9VvBtXOREtKZVSEJcIptmOAH22GgdDEX0D
	 CTxge7x3h1Qh72u2XJli7MEJJ/HAKgvsL2PbHLDiCpwyksdCChri+VBRRNNzl+JDe2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221574;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eNVFGC+q+DN5OhKEqrRVMYgRsvYfAUniVhFi03yR8as=;
	b=jzBF1kuO2sJRbCqLC6YjfvGTmAjppnKzyRfAT68WU5vzkbsQup8LnTYkitXzDAr6Ls5m
	 ctRVODbzuzUUagGfzl6ZPi2IAO6leGO+QA8QZdBZTkNWArER2hhKn6dTg2Vzp6eyyDgXN
	 2fwhUfghbyQttWmT+DiHlRAY+O7XpSMXGAF1V0wuXP932n82uVny3UeR3kkl12oS78K2I
	 EN3cZK9kaorGtjHwHFpOGkJ5ThQ/enk5ssuWkP3i1MkZVkxttkXcc28T4gavDoV1uZJpY
	 i1BvB0nicwfdZwVvCIabeacKoj/OZaTyDhZDj5Z1AS3+2rANRgQhX35NEhdLb3OtoBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nPZL77On;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D74E606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nPZL77On
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6BE61F00924;
	Wed,  2 Dec 2026 14:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221574;
	bh=eNVFGC+q+DN5OhKEqrRVMYgRsvYfAUniVhFi03yR8as=;
	h=Subject:To:Cc:From:Date;
	b=nPZL77OnUFHysYw7qUuA+cB51RksZpyrpQeedYg1tZRxSept8CVpFKxXRARe9oVw2
	 pr0+3OmYAITTRyTO79SmIrdG+vzk7MqFfMtE0UMPg9UbQEK9I2TRJeFUWQRkp3Mq0o
	 TkSeMKff5NhmKvwVzP74Pkar/kg/zjAxd89zad+4=
Subject: FAILED: patch "[PATCH] smb: client: fix busy dentry on unmount from persistent" failed to apply to 6.1-stable tree
To: sidchintamaneni@gmail.com,adamkim@microsoft.com,pc@manguebit.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:56:01 +0100
Message-ID: <2026120201-tattling-kung-1c6a@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 340ca61e9d31c31403013dc9190550d615844828
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120201-tattling-kung-1c6a@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 340ca61e9d31c31403013dc9190550d615844828 Mon Sep 17 00:00:00 2001
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Date: Tue, 17 Nov 2026 00:17:33 +0000
Subject: [PATCH] smb: client: fix busy dentry on unmount from persistent
 handle reopen

During unmount, cifs_kill_sb() waits on cifs_sb->outstanding_rreq for
in-flight netfs I/O requests and oplock breaks to complete before
flushing serverclose_wq and fileinfo_put_wq.

While cifs_kill_sb() is waiting on outstanding_rreq, any cifsFileInfo
referenced by an in-flight request (req->cfile) remains on
tcon->openFileList. On a mount using persistent handles, if a reconnect
runs on cifsiod_wq during this window, smb2_reconnect_server() calls
cifs_reopen_persistent_handles(), which walks tcon->openFileList and
takes a new reference on open_file via cifsFileInfo_get() to reopen the
handle over the network:

  Thread 1 (umount)      Thread 2 (cifsiod_wq)    Thread 3 (workers)
  -----------------      ---------------------    ------------------
  cifs_kill_sb()
  wait(outstanding_rreq)
    [blocks: rreq == 1]
                         smb2_reconnect_server()
                         cifs_reopen_persistent_handles()
                           finds open_file on list
                           cifsFileInfo_get(open_file)
                           [cfile->count: 1 -> 2]
                           cifs_reopen_file()
                                                  cifs_free_request()
                                                    cifsFileInfo_put()
                                                    [cfile->count: 2 -> 1]
                                                    dec(outstanding_rreq)
    [wakes: rreq == 0]
  flush(serverclose_wq)
  flush(fileinfo_put_wq)
  kill_anon_super(sb)
    -> generic_shutdown_super()
       BUG: Dentry still in use (1)
       VFS: Busy inodes after unmount!

Fix this by incrementing cifs_sb->outstanding_rreq when
cifs_reopen_persistent_handles() takes a reference on open_file and
decrementing it after cifsFileInfo_put(open_file), so wait_var_event()
in cifs_kill_sb() waits for any in-progress persistent handle reopen to
finish and queue its final put before draining fileinfo_put_wq.

Fixes: 340cea84f691 ("cifs: open files should not hold ref on superblock")
Cc: stable@vger.kernel.org
Reported-by: Adam Kim <adamkim@microsoft.com>
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 146ff2adfa24..d272320436b3 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2044,6 +2044,7 @@ bool
 cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 {
 	struct cifsFileInfo *open_file, *tmp;
+	struct cifs_sb_info *cifs_sb;
 	LIST_HEAD(tmp_list);
 	bool retry = false;
 	int rc;
@@ -2060,12 +2061,15 @@ cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 	list_for_each_entry(open_file, &tcon->openFileList, tlist) {
 		if (!open_file->invalidHandle)
 			continue;
+		cifs_sb = CIFS_SB(open_file->dentry);
 		cifsFileInfo_get(open_file);
+		atomic_inc(&cifs_sb->outstanding_rreq);
 		list_add_tail(&open_file->rlist, &tmp_list);
 	}
 	spin_unlock(&tcon->open_file_lock);
 
 	list_for_each_entry_safe(open_file, tmp, &tmp_list, rlist) {
+		cifs_sb = CIFS_SB(open_file->dentry);
 		/* do not flush */
 		rc = cifs_reopen_file(open_file, false,
 				      CIFS_REOPEN_BOUND | CIFS_REOPEN_NOWAIT);
@@ -2075,6 +2079,8 @@ cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 		}
 		list_del_init(&open_file->rlist);
 		cifsFileInfo_put(open_file);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
 	}
 	return retry;
 }

